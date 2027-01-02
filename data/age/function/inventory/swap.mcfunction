# ============================================================
# 通用槽位交换（宏函数）
#
# 用法：
#   execute as <玩家> at @s run function age:inventory/swap {from:"container.9",to:"hotbar.0"}
#
# 参数：
#   from : 源槽位（物品从此槽取出）
#   to   : 目标槽位（物品放入此槽，该槽原有物品换回 from）
#
# 行为：
#   - from 为空时不做任何事
#   - to 为空时等价于"移动"（from 清空，物品进 to）
#   - to 有物品时做真正交换（两槽物品互换）
#   - 用临时盔甲架中转，整个交换在同一 tick 内完成并清理，不丢物品
#
# 扩展：
#   - 需要限制槽位可放物品时使用 age:inventory/swap_allow
# ============================================================

# 清理上次异常中断可能残留的临时中转实体
kill @e[type=minecraft:armor_stand,tag=age_swap_tmp]

# 源槽位为空则跳过本次交换
$execute if items entity @s $(from) * run tag @s add age_swap_run

# 1) 源槽物品复制到临时实体
$execute at @s if entity @s[tag=age_swap_run] run summon minecraft:armor_stand ~ ~ ~ {Tags:["age_swap_tmp"],Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
$execute if entity @s[tag=age_swap_run] run item replace entity @e[type=minecraft:armor_stand,tag=age_swap_tmp,limit=1] armor.head from entity @s $(from)

# 2) 目标槽物品复制到源槽（覆盖原物品）
$execute if entity @s[tag=age_swap_run] run item replace entity @s $(from) from entity @s $(to)

# 3) 暂存物品放回目标槽
$execute if entity @s[tag=age_swap_run] run item replace entity @s $(to) from entity @e[type=minecraft:armor_stand,tag=age_swap_tmp,limit=1] armor.head

# 4) 清空中转实体并销毁
$execute if entity @s[tag=age_swap_run] run item replace entity @e[type=minecraft:armor_stand,tag=age_swap_tmp,limit=1] armor.head with air
$execute if entity @s[tag=age_swap_run] run kill @e[type=minecraft:armor_stand,tag=age_swap_tmp]

# 5) 移除流程标记
$execute if entity @s[tag=age_swap_run] run tag @s remove age_swap_run
