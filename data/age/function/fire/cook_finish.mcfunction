tag @s add cook_ready
execute at @s run function age:fire/cook_serve
execute at @s run tellraw @a[team=old_stone_age,distance=..8] ["",{"text":"🍖 ","color":"gold"},{"text":"炉子里的食物烤熟了，快来取！","color":"#aaddaa"}]
execute at @s run playsound minecraft:entity.player.levelup block @a[distance=..8] ~ ~ ~ 0.6 1.6
