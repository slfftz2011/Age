execute unless score @s beef_base matches -2147483648.. run scoreboard players operation @s beef_base = @s beef_eat
scoreboard players operation @s beef_delta = @s beef_eat
scoreboard players operation @s beef_delta -= @s beef_base
execute unless entity @s[tag=task_done] unless score @s beef_delta = @s beef_updata run title @s actionbar ["",{"text":"🍖 ","color":"#55FF55"},{"text":"食用: 生牛肉 ","color":"#55FF55"},{"score":{"name":"@s","objective":"beef_delta"},"color":"gray"},{"text":"/4","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s beef_delta = @s beef_updata run tag @s add actionbar_block
scoreboard players operation @s beef_updata = @s beef_delta
execute as @s unless entity @s[tag=task_done] if score @s beef_delta matches 4.. run function age:task/old_stone_age/random/eat/33_c