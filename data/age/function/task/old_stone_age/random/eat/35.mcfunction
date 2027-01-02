execute unless score @s chicken_base matches -2147483648.. run scoreboard players operation @s chicken_base = @s chicken_eat
scoreboard players operation @s chicken_delta = @s chicken_eat
scoreboard players operation @s chicken_delta -= @s chicken_base
execute unless entity @s[tag=task_done] unless score @s chicken_delta = @s chicken_updata run title @s actionbar ["",{"text":"🍖 ","color":"#55FF55"},{"text":"食用: 生鸡肉 ","color":"#55FF55"},{"score":{"name":"@s","objective":"chicken_delta"},"color":"gray"},{"text":"/4","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s chicken_delta = @s chicken_updata run tag @s add actionbar_block
scoreboard players operation @s chicken_updata = @s chicken_delta
execute as @s unless entity @s[tag=task_done] if score @s chicken_delta matches 4.. run function age:task/old_stone_age/random/eat/35_c