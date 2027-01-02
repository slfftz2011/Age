execute unless score @s melon_base matches -2147483648.. run scoreboard players operation @s melon_base = @s melon_craft
scoreboard players operation @s melon_delta = @s melon_craft
scoreboard players operation @s melon_delta -= @s melon_base
execute unless entity @s[tag=task_done] unless score @s melon_delta = @s melon_updata run title @s actionbar ["",{"text":"🔨 ","color":"#FFAA55"},{"text":"制作: 西瓜 ","color":"#FFAA55"},{"score":{"name":"@s","objective":"melon_delta"},"color":"gray"},{"text":"/4","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s melon_delta = @s melon_updata run tag @s add actionbar_block
scoreboard players operation @s melon_updata = @s melon_delta
execute as @s unless entity @s[tag=task_done] if score @s melon_delta matches 4.. run function age:task/old_stone_age/random/craft/43_c