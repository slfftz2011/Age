execute unless score @s melon_base matches -2147483648.. run scoreboard players operation @s melon_base = @s melon_eat
scoreboard players operation @s melon_delta = @s melon_eat
scoreboard players operation @s melon_delta -= @s melon_base
execute unless entity @s[tag=task_done] unless score @s melon_delta = @s melon_updata run title @s actionbar ["",{"text":"🍖 ","color":"#55FF55"},{"text":"食用: 西瓜片 ","color":"#55FF55"},{"score":{"name":"@s","objective":"melon_delta"},"color":"gray"},{"text":"/8","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s melon_delta = @s melon_updata run tag @s add actionbar_block
scoreboard players operation @s melon_updata = @s melon_delta
execute as @s unless entity @s[tag=task_done] if score @s melon_delta matches 8.. run function age:task/old_stone_age/random/eat/29_c