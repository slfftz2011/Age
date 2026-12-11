"""
根据物品白名单和原版配方文件生成配方白名单。

用法示例:
    # 基础用法
    python recipe_whitelist.py -r recipes.json -f ./recipes -w items.json

    # 带额外白名单 + 黑名单 + 生成 mcfunction
    python recipe_whitelist.py \
        -r recipes.json -f ./recipes -w items.json \
        -ew extra_whitelist.json \
        -b blacklist.json \
        -g -ob take_banned_recipes.mcfunction \
        --verbose

工作流程:
    1. 加载原版配方 ID 列表、物品白名单、额外白名单、黑名单
    2. 遍历每个配方文件，提取输入/输出物品
    3. 按优先级评估：
       a. 黑名单配方         → 强制排除
       b. 额外白名单配方     → 强制包含（跳过常规检查）
       c. 染色配方           → 特殊处理
       d. 普通配方           → 输入和输出都在白名单中才加入
    4. 输出配方白名单 JSON
    5. 可选：生成黑名单函数（/recipe take 命令）
"""
import json
import argparse
from pathlib import Path
from typing import Set, List, Union, Optional


# =============================================================================
# 一、工具函数
# =============================================================================

def get_item_id(item_obj: Union[str, dict]) -> str:
    """从配方解析中提取物品 ID（或标签 ID）。"""
    if isinstance(item_obj, str):
        return item_obj
    if isinstance(item_obj, dict):
        if "id" in item_obj:
            return item_obj["id"]
        if "item" in item_obj:
            return item_obj["item"]
        if "tag" in item_obj:
            return f"#{item_obj['tag']}"
    raise ValueError(f"无法解析物品: {item_obj}")


def get_ingredients(recipe_data: dict) -> List[str]:
    """从配方数据中提取所有输入物品的 ID（包括标签）。"""
    ingredients = []
    if "key" in recipe_data:
        for value in recipe_data["key"].values():
            if isinstance(value, list):
                for item in value:
                    ingredients.append(get_item_id(item))
            else:
                ingredients.append(get_item_id(value))
    elif "ingredients" in recipe_data:
        ing_list = recipe_data["ingredients"]
        if isinstance(ing_list, list):
            for item in ing_list:
                if isinstance(item, list):
                    for sub in item:
                        ingredients.append(get_item_id(sub))
                else:
                    ingredients.append(get_item_id(item))
        else:
            ingredients.append(get_item_id(ing_list))
    elif "ingredient" in recipe_data:
        ing = recipe_data["ingredient"]
        if isinstance(ing, list):
            for item in ing:
                ingredients.append(get_item_id(item))
        else:
            ingredients.append(get_item_id(ing))
    return ingredients


def get_output_item(recipe_data: dict) -> Optional[str]:
    """提取输出物品的基础 ID（不带颜色/NBT）。"""
    result = recipe_data.get("result")
    if result is None:
        return None
    if isinstance(result, str):
        return result
    if isinstance(result, dict):
        if "id" in result:
            return result["id"]
        if "item" in result:
            return result["item"]
    return None


def get_recipe_type(recipe_data: dict) -> str:
    """获取配方类型。"""
    return recipe_data.get("type", "")


def normalize_id(item_id: str) -> str:
    """标准化物品 ID：确保有命名空间（默认为 minecraft:）。标签以 # 开头，不处理。"""
    if item_id.startswith("#"):
        return item_id
    if ":" not in item_id:
        return f"minecraft:{item_id}"
    return item_id


def load_list_file(file_path: str) -> Set[str]:
    """加载 JSON 列表或标签文件，返回标准化后的集合。"""
    with open(file_path, 'r', encoding='utf-8') as f:
        data = json.load(f)
    if isinstance(data, list):
        return {normalize_id(item) for item in data}
    elif isinstance(data, dict) and "values" in data:
        return {normalize_id(item) for item in data["values"]}
    else:
        raise ValueError(f"文件格式错误: {file_path}")


def is_dye_recipe(recipe_data: dict) -> bool:
    """判断是否为染色配方（armor_dye）。"""
    return get_recipe_type(recipe_data) == "minecraft:crafting_special_armordye"


def get_dye_result_items() -> Set[str]:
    """返回染色配方可能输出的物品列表（所有可染色的盔甲）。"""
    return {
        "minecraft:leather_helmet",
        "minecraft:leather_chestplate",
        "minecraft:leather_leggings",
        "minecraft:leather_boots",
        "minecraft:wolf_armor",
        "minecraft:shulker_box",
    }


# =============================================================================
# 二、配方评估
# =============================================================================

# 表示「应当加入白名单」的评估结果
INCLUDED_RESULTS = {"included", "extra_whitelist"}


def evaluate_recipe(
    recipe_id: str,
    recipe_data: dict,
    whitelist_items: Set[str],
    blacklist_recipes: Set[str],
    extra_whitelist: Set[str],
    dye_whitelist: Set[str],
) -> str:
    """
    评估单个配方，返回状态字符串。

    优先级（从高到低）:
        1. blacklist              → 黑名单，强制排除（安全否决权）
        2. extra_whitelist        → 额外白名单，强制包含（跳过常规检查）
        3. input_not_whitelisted  → 有输入不在白名单
        4. output_not_whitelisted → 输出不在白名单
        5. no_output              → 配方无输出
        6. included               → 通过所有检查，正常加入

    染色配方（armor_dye）特殊处理:
        - 输入（盔甲+染料）必须都在白名单中
        - 任一可染色盔甲在白名单中即可（染后的盔甲基础 ID 由游戏决定）
    """
    # 1. 黑名单优先（安全否决权）
    if recipe_id in blacklist_recipes:
        return "blacklist"

    # 2. 额外白名单强制包含
    if recipe_id in extra_whitelist:
        return "extra_whitelist"

    # 3. 染色配方特殊处理
    if is_dye_recipe(recipe_data):
        ingredients = get_ingredients(recipe_data)
        if not all(ing in whitelist_items for ing in ingredients):
            return "input_not_whitelisted"
        if not any(item in whitelist_items for item in dye_whitelist):
            return "output_not_whitelisted"
        return "included"

    # 4. 普通配方
    ingredients = get_ingredients(recipe_data)
    output = get_output_item(recipe_data)

    if output is None:
        return "no_output"

    output = normalize_id(output)
    if not all(ing in whitelist_items for ing in ingredients):
        return "input_not_whitelisted"
    if output not in whitelist_items:
        return "output_not_whitelisted"

    return "included"


# =============================================================================
# 三、主流程
# =============================================================================

def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="根据物品白名单和原版配方文件生成配方白名单",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
示例:
  python recipe_whitelist.py -r recipes.json -f ./recipes -w items.json
  python recipe_whitelist.py -r recipes.json -f ./recipes -w items.json -ew extra.json -b ban.json -g
        """,
    )
    # 必需参数
    parser.add_argument("-r", "--recipe-list", required=True,
                        help="原版配方 ID 列表文件 (JSON 数组)")
    parser.add_argument("-f", "--recipes-folder", required=True,
                        help="原版配方文件夹路径")
    parser.add_argument("-w", "--whitelist-items", required=True,
                        help="白名单物品列表文件")

    # 过滤参数
    parser.add_argument("-ew", "--extra-whitelist", default=None,
                        help="额外白名单配方列表文件（强制包含，优先于常规检查）")
    parser.add_argument("-b", "--blacklist-recipes", default=None,
                        help="黑名单配方列表文件（强制排除，优先级最高）")

    # 输出参数
    parser.add_argument("-o", "--output-whitelist", default="recipe_whitelist.json",
                        help="输出配方白名单文件（默认: recipe_whitelist.json）")
    parser.add_argument("-g", "--gen-blacklist", action="store_true",
                        help="是否生成黑名单函数")
    parser.add_argument("-ob", "--output-blacklist", default="take_banned_recipes.mcfunction",
                        help="黑名单函数输出文件（默认: take_banned_recipes.mcfunction）")

    # 调试
    parser.add_argument("--verbose", action="store_true",
                        help="显示详细排除信息")

    return parser.parse_args()


def main():
    args = parse_args()

    # ---------- 3.1 加载输入数据 ----------
    all_recipe_ids = load_list_file(args.recipe_list)
    whitelist_items = load_list_file(args.whitelist_items)

    blacklist_recipes = _safe_load_optional(args.blacklist_recipes, "黑名单")
    extra_whitelist = _safe_load_optional(args.extra_whitelist, "额外白名单")

    print(f"原版配方数: {len(all_recipe_ids)}")
    print(f"白名单物品/标签数: {len(whitelist_items)}")
    print(f"额外白名单配方数: {len(extra_whitelist)}")
    print(f"黑名单配方数: {len(blacklist_recipes)}")

    # 冲突检测：同时出现在额外白名单和黑名单中的配方
    conflicts = extra_whitelist & blacklist_recipes
    if conflicts:
        print(f"\n⚠️ 警告：{len(conflicts)} 个配方同时在额外白名单和黑名单中（黑名单优先）:")
        for r in sorted(conflicts):
            print(f"   - {r}")

    # 额外白名单中不在原版配方列表的配方（仍会强制包含）
    missing_extra = extra_whitelist - all_recipe_ids - blacklist_recipes
    if missing_extra:
        print(f"\n⚠️ 额外白名单中有 {len(missing_extra)} 个配方不在原版配方列表中，将强制包含:")
        for r in sorted(missing_extra):
            print(f"   - {r}")

    # ---------- 3.2 遍历配方并评估 ----------
    recipes_folder_path = Path(args.recipes_folder)
    if not recipes_folder_path.exists():
        print(f"错误：配方文件夹 {args.recipes_folder} 不存在")
        return

    recipe_whitelist: Set[str] = set()
    dye_whitelist = get_dye_result_items()

    # 统计计数器
    stats = {
        "extra_whitelist": [],       # 额外白名单强制包含
        "blacklist": [],
        "input_not_whitelisted": [],
        "output_not_whitelisted": [],
        "no_output": [],
        "not_found": [],
    }

    for recipe_id in all_recipe_ids:
        # 定位配方文件
        namespace, path = _split_recipe_id(recipe_id)
        recipe_file = recipes_folder_path / namespace / f"{path}.json"

        if not recipe_file.exists():
            stats["not_found"].append(recipe_id)
            continue

        try:
            with open(recipe_file, 'r', encoding='utf-8') as f:
                recipe_data = json.load(f)
        except Exception as e:
            print(f"警告：无法解析 {recipe_file}: {e}")
            continue

        result = evaluate_recipe(
            recipe_id, recipe_data, whitelist_items,
            blacklist_recipes, extra_whitelist, dye_whitelist,
        )

        if result in INCLUDED_RESULTS:
            recipe_whitelist.add(recipe_id)
            if result == "extra_whitelist":
                stats["extra_whitelist"].append(recipe_id)
        else:
            stats[result].append(recipe_id)

    # 强制添加额外白名单中不在原版列表的配方
    recipe_whitelist.update(missing_extra)

    # ---------- 3.3 输出统计 ----------
    _print_stats(recipe_whitelist, stats, args.verbose)

    # ---------- 3.4 输出结果 ----------
    _write_whitelist(args.output_whitelist, recipe_whitelist)

    if args.gen_blacklist:
        _write_blacklist(args.output_blacklist, all_recipe_ids - recipe_whitelist)


# =============================================================================
# 四、辅助函数
# =============================================================================

def _safe_load_optional(file_path: Optional[str], name: str) -> Set[str]:
    """安全加载可选文件，不存在时返回空集合。"""
    if not file_path:
        return set()
    try:
        return load_list_file(file_path)
    except FileNotFoundError:
        print(f"警告：{name}文件 {file_path} 不存在，已忽略")
        return set()


def _split_recipe_id(recipe_id: str) -> tuple:
    """拆分配方 ID 为 (命名空间, 路径)。"""
    if ":" in recipe_id:
        return recipe_id.split(":", 1)
    return "minecraft", recipe_id


def _print_stats(recipe_whitelist: Set[str], stats: dict, verbose: bool):
    """打印统计结果。"""
    print("\n📊 统计结果:")
    print(f"  ✅ 白名单配方: {len(recipe_whitelist)}")
    if stats["extra_whitelist"]:
        print(f"     （其中额外白名单强制包含: {len(stats['extra_whitelist'])}）")
    print(f"  ❌ 因输入不在白名单跳过: {len(stats['input_not_whitelisted'])}")
    print(f"  ❌ 因输出不在白名单跳过: {len(stats['output_not_whitelisted'])}")
    print(f"  ❌ 因黑名单跳过: {len(stats['blacklist'])}")
    print(f"  ⚠️ 无输出: {len(stats['no_output'])}")
    print(f"  ⚠️ 配方文件不存在: {len(stats['not_found'])}")

    if verbose:
        labels = {
            "input_not_whitelisted": "输入不在白名单的配方示例",
            "output_not_whitelisted": "输出不在白名单的配方示例",
            "blacklist": "黑名单配方示例",
            "no_output": "无输出的配方示例",
            "not_found": "配方文件不存在的示例",
        }
        for key, label in labels.items():
            if stats[key]:
                print(f"\n{label}: {stats[key][:10]}")


def _write_whitelist(output_path: str, recipe_whitelist: Set[str]):
    """写出配方白名单 JSON。"""
    with open(output_path, 'w', encoding='utf-8') as f:
        json.dump(sorted(recipe_whitelist), f, indent=2, ensure_ascii=False)
    print(f"\n✅ 配方白名单已保存至 {output_path}")


def _write_blacklist(output_path: str, banned: Set[str]):
    """生成黑名单 mcfunction。"""
    with open(output_path, 'w', encoding='utf-8') as f:
        f.write("# 黑名单配方锁定（由脚本生成）\n")
        f.write(f"# 总数: {len(banned)}\n")
        for recipe_id in sorted(banned):
            f.write(f"recipe take @s {recipe_id}\n")
    print(f"✅ 黑名单函数已生成 {output_path}")


if __name__ == "__main__":
    main()