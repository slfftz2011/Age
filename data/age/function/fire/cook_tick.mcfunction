# 每 10 tick 推进一次炉火（0.5 秒 = 1 分）
scoreboard players add @s cook_timer 1
execute if score @s cook_timer matches 10 if entity @s[tag=!cook_ready] run function age:fire/cook_finish
execute if score @s cook_timer matches 40 unless entity @e[type=item,tag=oven_cooked,distance=..2] run kill @s
execute if score @s cook_timer matches 40 if entity @e[type=item,tag=oven_cooked,distance=..2] run function age:fire/cook_burn
