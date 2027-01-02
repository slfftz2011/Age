# ===== 围剿：僵尸 x5（队伍共享）=====

# 每位成员：懒记录基线并计算个人增量（进度只统计接任务之后的部分）
execute as @a[team=old_stone_age] unless score @s zombie_base matches -2147483648.. run scoreboard players operation @s zombie_base = @s zombie_suppress
execute as @a[team=old_stone_age] run scoreboard players operation @s zombie_delta = @s zombie_suppress
execute as @a[team=old_stone_age] run scoreboard players operation @s zombie_delta -= @s zombie_base

# 仅在未完成时重算队伍汇总板（各成员增量之和）
execute unless score old_stone_age zombie_all matches 5.. run scoreboard players set old_stone_age zombie_all 0
execute unless score old_stone_age zombie_all matches 5.. as @a[team=old_stone_age] run scoreboard players operation old_stone_age zombie_all += @s zombie_delta

# 更新 Bossbar 名称
bossbar set old_stone_age name ["当前时代 - ", {text:"旧石器时代",color:"#424529"}, "   当前任务 - ", {text:"[围剿] 共同击杀 僵尸 ",color:"red"}, {score:{name:"old_stone_age",objective:"zombie_all"}}, {text:"/5",color:"gray"}]

# 仅在未完成时检测是否达到目标
execute unless entity @a[team=old_stone_age,tag=task_done] if score old_stone_age zombie_all matches 5.. run function age:task/old_stone_age/random/suppress/7_c