# 泥偶右键点燃的炉/篝火：烧成陶偶（不糊）
advancement revoke @s only age:fire/bake_figurine
clear @s minecraft:raw_copper[minecraft:custom_data={from:"old_stone_age",tech:"clay_doll"}] 1
loot give @s loot age:clay_figurine
tellraw @s ["",{"text":"🏺 ","color":"gold"},{"text":"炉火把泥偶烧成了陶偶","color":"#aaddaa"}]
playsound minecraft:block.furnace.fire_crackle block @s ~ ~ ~ 1 1.2
