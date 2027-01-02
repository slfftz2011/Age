scoreboard players set @s berry_eat 0
execute unless score @s berry_sweet_berries_base matches -2147483648.. run scoreboard players operation @s berry_sweet_berries_base = @s berry_sweet_berries
scoreboard players operation @s berry_eat += @s berry_sweet_berries
scoreboard players operation @s berry_eat -= @s berry_sweet_berries_base
execute unless score @s berry_glow_berries_base matches -2147483648.. run scoreboard players operation @s berry_glow_berries_base = @s berry_glow_berries
scoreboard players operation @s berry_eat += @s berry_glow_berries
scoreboard players operation @s berry_eat -= @s berry_glow_berries_base
execute unless entity @s[tag=task_done] unless score @s berry_eat = @s berry_updata run title @s actionbar ["",{"text":"🍖 ","color":"#55FF55"},{"text":"食用: 浆果 ","color":"#55FF55"},{"score":{"name":"@s","objective":"berry_eat"},"color":"gray"},{"text":"/8","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s berry_eat = @s berry_updata run tag @s add actionbar_block
scoreboard players operation @s berry_updata = @s berry_eat
execute as @s unless entity @s[tag=task_done] if score @s berry_eat matches 8.. run function age:task/old_stone_age/random/eat/27_c