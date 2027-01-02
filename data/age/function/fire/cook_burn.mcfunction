execute at @s run kill @e[type=item,tag=oven_cooked,distance=..2]
execute at @s run loot spawn ~ ~ ~ loot age:burnt_food
execute at @s run tellraw @a[team=old_stone_age,distance=..8] ["",{"text":"🔥 ","color":"red"},{"text":"烤糊了！只剩焦糊物","color":"red"}]
kill @s
