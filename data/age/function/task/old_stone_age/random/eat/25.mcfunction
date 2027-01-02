scoreboard players set @s veg_eat 0
execute unless score @s veg_carrot_base matches -2147483648.. run scoreboard players operation @s veg_carrot_base = @s veg_carrot
scoreboard players operation @s veg_eat += @s veg_carrot
scoreboard players operation @s veg_eat -= @s veg_carrot_base
execute unless score @s veg_potato_base matches -2147483648.. run scoreboard players operation @s veg_potato_base = @s veg_potato
scoreboard players operation @s veg_eat += @s veg_potato
scoreboard players operation @s veg_eat -= @s veg_potato_base
execute unless score @s veg_beetroot_base matches -2147483648.. run scoreboard players operation @s veg_beetroot_base = @s veg_beetroot
scoreboard players operation @s veg_eat += @s veg_beetroot
scoreboard players operation @s veg_eat -= @s veg_beetroot_base
execute unless entity @s[tag=task_done] unless score @s veg_eat = @s veg_updata run title @s actionbar ["",{"text":"🍖 ","color":"#55FF55"},{"text":"食用: 蔬菜 ","color":"#55FF55"},{"score":{"name":"@s","objective":"veg_eat"},"color":"gray"},{"text":"/8","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s veg_eat = @s veg_updata run tag @s add actionbar_block
scoreboard players operation @s veg_updata = @s veg_eat
execute as @s unless entity @s[tag=task_done] if score @s veg_eat matches 8.. run function age:task/old_stone_age/random/eat/25_c