execute unless score @s rotten_base matches -2147483648.. run scoreboard players operation @s rotten_base = @s rotten_eat
scoreboard players operation @s rotten_delta = @s rotten_eat
scoreboard players operation @s rotten_delta -= @s rotten_base
execute unless entity @s[tag=task_done] unless score @s rotten_delta = @s rotten_updata run title @s actionbar ["",{"text":"🍖 ","color":"#55FF55"},{"text":"食用: 腐肉 ","color":"#55FF55"},{"score":{"name":"@s","objective":"rotten_delta"},"color":"gray"},{"text":"/4","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s rotten_delta = @s rotten_updata run tag @s add actionbar_block
scoreboard players operation @s rotten_updata = @s rotten_delta
execute as @s unless entity @s[tag=task_done] if score @s rotten_delta matches 4.. run function age:task/old_stone_age/random/eat/40_c