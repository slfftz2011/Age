#!/usr/bin/env python3
"""
生成 Minecraft 函数文件：
- 将指定槽位强制替换为屏障（锁定）
- 将保留槽位中已有的屏障清除（解锁）
全程使用 `item replace`，不使用 `clear` 命令。
"""

import argparse
import re
from pathlib import Path

def parse_slot_list(slot_str: str) -> list:
    """解析槽位列表，支持逗号分隔，支持范围如 container.0-26"""
    slots = []
    for part in slot_str.split(','):
        part = part.strip()
        if '-' in part:
            # 处理范围，例如 container.0-26
            base, range_str = part.split('-', 1)
            # 提取数字部分
            match = re.match(r'^(.*?)(\d+)$', base)
            if not match:
                raise ValueError(f"无法解析范围: {part}")
            prefix = match.group(1)
            start = int(match.group(2))
            end = int(range_str)
            for i in range(start, end + 1):
                slots.append(f"{prefix}{i}")
        else:
            slots.append(part)
    return slots

def main():
    parser = argparse.ArgumentParser(
        description="生成锁定/解锁槽位的 mcfunction 文件"
    )
    parser.add_argument(
        "-l", "--lock-slots", required=True,
        help="要锁定的槽位（替换为屏障），支持逗号分隔，支持范围，例如 'container.9-35'"
    )
    parser.add_argument(
        "-k", "--keep-slots", default="hotbar.0-8,weapon.offhand,armor.head,armor.chest,armor.legs,armor.feet,player.cursor,player.crafting.0-3",
        help="要保留的槽位（清除屏障），默认：hotbar.0-8,weapon.offhand,armor.head,armor.chest,armor.legs,armor.feet,player.cursor,player.crafting.0-3"
    )
    parser.add_argument(
        "-o", "--output", default="lock_slots.mcfunction",
        help="输出文件名 (默认: lock_slots.mcfunction)"
    )
    args = parser.parse_args()

    # 解析槽位列表
    lock_slots = parse_slot_list(args.lock_slots)
    keep_slots = parse_slot_list(args.keep_slots)

    # 去重、保留顺序
    lock_slots = list(dict.fromkeys(lock_slots))
    keep_slots = list(dict.fromkeys(keep_slots))

    # 检查重叠（一个槽位不能既是锁定又是保留）
    overlap = set(lock_slots) & set(keep_slots)
    if overlap:
        print(f"⚠️ 警告：以下槽位同时出现在锁定和保留列表中: {overlap}")
        print("   将从保留列表中移除这些槽位")
        keep_slots = [s for s in keep_slots if s not in overlap]

    # 由输出路径推导函数 ID（如 data/age/function/bplock/old_stone_age.mcfunction → age:bplock/old_stone_age_rescue）
    out_p = Path(args.output)
    _parts = out_p.parts
    if "function" in _parts:
        _i = _parts.index("function")
        _ns = _parts[_i - 1] if _i > 0 else "age"
        _stem = "/".join(_parts[_i + 1:])[: -len(".mcfunction")]
        rescue_id = f"{_ns}:{_stem}_rescue"
    else:
        rescue_id = out_p.stem + "_rescue"

    # 生成命令
    lines = []
    lines.append("# 槽位锁定/解锁函数")
    lines.append(f"# 锁定槽位: {args.lock_slots}")
    lines.append(f"# 保留槽位: {','.join(keep_slots)}")
    lines.append("")
    name = '{text:"✖",color:"red",italic:false}'

    # 1. 清除保留槽位中的屏障（任意 barrier 一律清除，不依赖组件精确匹配）
    if keep_slots:
        lines.append("# 清除保留槽位中的屏障")
        for slot in keep_slots:
            lines.append(f"execute if items entity @s {slot} minecraft:barrier run item replace entity @s {slot} with air")

    # 2. 标记锁定槽位中的误入物品（非屏障物品），供回收函数处理
    #    后续扩展：可按槽位加允许物品白名单（如饰品），命中白名单则不标记
    lines.append("")
    lines.append("# 标记锁定槽位中的玩家物品（待回收，防吞）")
    for slot in lock_slots:
        lines.append(f"execute if items entity @s {slot} * unless items entity @s {slot} minecraft:barrier run tag @s add bplock_pending")

    # 3. 调用回收函数（仅存在误入物品时执行；回收后快捷栏满则保留待下轮重试）
    lines.append("")
    lines.append("# 回收误入锁定槽位的玩家物品：移入空快捷栏，快捷栏满则暂缓回填屏障")
    lines.append(f"execute if entity @s[tag=bplock_pending] run function {rescue_id}")

    # 4. 强制锁定指定槽位（槽内无物品才回填屏障；待回收物品所在槽位暂缓）
    lines.append("")
    lines.append("# 强制锁定指定槽位")
    for slot in lock_slots:
        lines.append(f"execute unless items entity @s {slot} * run item replace entity @s {slot} with minecraft:barrier[minecraft:custom_name={name}]")

    # 写入主函数
    output_path = Path(args.output)
    output_path.parent.mkdir(parents=True, exist_ok=True)
    with open(output_path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))

    # ===== 回收函数（独立文件，仅误入时调用）=====
    hotbar_slots = [s for s in keep_slots if s.startswith("hotbar.")]
    rlines = [
        "# 回收误入锁定槽位的玩家物品（防吞）",
        "# 当某锁定槽出现非屏障物品时，依次尝试移入空快捷栏；快捷栏全满则保留原物品、",
        "# 暂缓回填该槽屏障，并保留 bplock_pending 标记待下一轮重试。",
        "# 后续扩展：可按槽位配置允许物品白名单（如饰品），命中白名单则跳过回收。",
        "",
        "tag @s remove bplock_pending",
        "",
    ]
    for slot in lock_slots:
        tag = "rescue_" + slot.replace(".", "_")
        rlines.append(f"# {slot}")
        rlines.append(f"execute if items entity @s {slot} * unless items entity @s {slot} minecraft:barrier run tag @s add {tag}")
        for hb in hotbar_slots:
            rlines.append(f"execute if entity @s[tag={tag}] unless items entity @s {hb} * run tag @s add rescue_try")
            rlines.append(f"execute if entity @s[tag=rescue_try] run item replace entity @s {hb} from entity @s {slot}")
            rlines.append(f"execute if entity @s[tag=rescue_try] run item replace entity @s {slot} with minecraft:barrier[minecraft:custom_name={name}]")
            rlines.append(f"execute if entity @s[tag=rescue_try] run tag @s remove {tag}")
            rlines.append(f"execute if entity @s[tag=rescue_try] run tag @s remove rescue_try")
        rlines.append(f"# {slot} 未能回收（快捷栏全满）：保留物品，标记下轮重试")
        rlines.append(f"execute if entity @s[tag={tag}] run tag @s add bplock_pending")
        rlines.append(f"execute if entity @s[tag={tag}] run tag @s remove {tag}")
        rlines.append("")

    rescue_path = output_path.with_name(output_path.stem + "_rescue.mcfunction")
    with open(rescue_path, "w", encoding="utf-8") as f:
        f.write("\n".join(rlines))

    print(f"✅ 已生成函数文件: {output_path}")
    print(f"✅ 已生成回收函数: {rescue_path}")
    print(f"   锁定槽位数: {len(lock_slots)}")
    print(f"   保留槽位数: {len(keep_slots)}")

if __name__ == "__main__":
    main()