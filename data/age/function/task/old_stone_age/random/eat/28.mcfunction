execute unless score @s apple_base matches -2147483648.. run scoreboard players operation @s apple_base = @s apple_eat
scoreboard players operation @s apple_delta = @s apple_eat
scoreboard players operation @s apple_delta -= @s apple_base
execute unless entity @s[tag=task_done] unless score @s apple_delta = @s apple_updata run title @s actionbar ["",{"text":"🍖 ","color":"#55FF55"},{"text":"食用: 苹果 ","color":"#55FF55"},{"score":{"name":"@s","objective":"apple_delta"},"color":"gray"},{"text":"/4","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s apple_delta = @s apple_updata run tag @s add actionbar_block
scoreboard players operation @s apple_updata = @s apple_delta
execute as @s unless entity @s[tag=task_done] if score @s apple_delta matches 4.. run function age:task/old_stone_age/random/eat/28_c