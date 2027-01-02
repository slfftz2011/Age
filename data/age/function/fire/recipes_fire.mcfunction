# 石语者之后发放“火”相关配方（可由阶段完成或旧存档补发触发）
recipe give @s age:crafting/clay_oven
recipe give @s age:crafting/campfire
recipe give @s age:crafting/torch_unlit
recipe give @s age:crafting/clay_doll
recipe give @s minecraft:cooked_beef_from_campfire_cooking
recipe give @s minecraft:cooked_chicken_from_campfire_cooking
recipe give @s minecraft:cooked_cod_from_campfire_cooking
recipe give @s minecraft:cooked_mutton_from_campfire_cooking
recipe give @s minecraft:cooked_porkchop_from_campfire_cooking
recipe give @s minecraft:cooked_rabbit_from_campfire_cooking
recipe give @s minecraft:cooked_salmon_from_campfire_cooking
recipe give @s minecraft:baked_potato_from_campfire_cooking
recipe give @s minecraft:dried_kelp_from_campfire_cooking
tag @s add tech_recipes_fire
tellraw @s ["",{"text":"🔥 ","color":"gold"},{"text":"解锁配方：","color":"#aaddaa"},{"text":"黏土炉、篝火、未点燃火把、泥偶（泥偶与熟食在学会用火后可做）","color":"gray"}]
