# ===== 围剿：骷髅 x5（队伍共享）=====

# 每位成员：懒记录基线并计算个人增量（进度只统计接任务之后的部分）
execute as @a[team=old_stone_age] unless score @s skeleton_base matches -2147483648.. run scoreboard players operation @s skeleton_base = @s skeleton_suppress
execute as @a[team=old_stone_age] run scoreboard players operation @s skeleton_delta = @s skeleton_suppress
execute as @a[team=old_stone_age] run scoreboard players operation @s skeleton_delta -= @s skeleton_base

# 仅在未完成时重算队伍汇总板（各成员增量之和）
execute unless score old_stone_age skeleton_all matches 5.. run scoreboard players set old_stone_age skeleton_all 0
execute unless score old_stone_age skeleton_all matches 5.. as @a[team=old_stone_age] run scoreboard players operation old_stone_age skeleton_all += @s skeleton_delta

# 更新 Bossbar 名称
bossbar set old_stone_age name ["当前时代 - ", {text:"旧石器时代",color:"#424529"}, "   当前任务 - ", {text:"[围剿] 共同击杀 骷髅 ",color:"red"}, {score:{name:"old_stone_age",objective:"skeleton_all"}}, {text:"/5",color:"gray"}]

# 仅在未完成时检测是否达到目标
execute unless entity @a[team=old_stone_age,tag=task_done] if score old_stone_age skeleton_all matches 5.. run function age:task/old_stone_age/random/suppress/10_c