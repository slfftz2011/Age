scoreboard players set @s seed_eat 0
execute unless score @s seed_wheat_seeds_base matches -2147483648.. run scoreboard players operation @s seed_wheat_seeds_base = @s seed_wheat_seeds
scoreboard players operation @s seed_eat += @s seed_wheat_seeds
scoreboard players operation @s seed_eat -= @s seed_wheat_seeds_base
execute unless score @s seed_beetroot_seeds_base matches -2147483648.. run scoreboard players operation @s seed_beetroot_seeds_base = @s seed_beetroot_seeds
scoreboard players operation @s seed_eat += @s seed_beetroot_seeds
scoreboard players operation @s seed_eat -= @s seed_beetroot_seeds_base
execute unless score @s seed_pumpkin_seeds_base matches -2147483648.. run scoreboard players operation @s seed_pumpkin_seeds_base = @s seed_pumpkin_seeds
scoreboard players operation @s seed_eat += @s seed_pumpkin_seeds
scoreboard players operation @s seed_eat -= @s seed_pumpkin_seeds_base
execute unless entity @s[tag=task_done] unless score @s seed_eat = @s seed_updata run title @s actionbar ["",{"text":"🍖 ","color":"#55FF55"},{"text":"食用: 种子 ","color":"#55FF55"},{"score":{"name":"@s","objective":"seed_eat"},"color":"gray"},{"text":"/8","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s seed_eat = @s seed_updata run tag @s add actionbar_block
scoreboard players operation @s seed_updata = @s seed_eat
execute as @s unless entity @s[tag=task_done] if score @s seed_eat matches 8.. run function age:task/old_stone_age/random/eat/26_c