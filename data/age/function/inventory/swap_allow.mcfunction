# ============================================================
# 带物品白名单的槽位交换（宏函数）
#
# 用法：
#   execute as <玩家> at @s run function age:inventory/swap_allow {from:"hotbar.0",to:"armor.head",allow:"#age:accessory"}
#
# 参数：
#   from  : 源槽位
#   to    : 目标槽位
#   allow : 允许放入 to 的物品谓词 —— 物品 ID（minecraft:iron_sword）、
#           物品标签（#age:accessory）或 * （不限制）
#
# 行为：
#   - from 的物品命中 allow 白名单才执行交换（调用 age:inventory/swap）
#   - 未命中则不做任何事，物品留在原槽（不吞物品）
#
# 约定（后续做饰品等受限槽位时）：
#   - 为每个受限槽位建立一个物品标签（如 #age:accessory）
#   - 放入动作统一走 swap_allow，槽位规则集中在调用处或外层分发函数
# ============================================================

$execute if items entity @s $(from) $(allow) run function age:inventory/swap {from:"$(from)",to:"$(to)"}
