# 取火：消耗一根线，给一个火种（一次扫描只成功一次）
execute if entity @s[tag=seed_harvested] run return 0
execute unless items entity @s weapon.mainhand minecraft:string run return 0
clear @s minecraft:string 1
loot give @s loot age:fire_seed
tag @s add seed_harvested
tellraw @s ["",{"text":"🔥 ","color":"gold"},{"text":"取到火种","color":"#aaddaa"}]
playsound minecraft:item.flintandsteel.use player @s ~ ~ ~ 1 1.2
