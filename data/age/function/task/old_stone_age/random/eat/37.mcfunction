execute unless score @s salmon_base matches -2147483648.. run scoreboard players operation @s salmon_base = @s salmon_eat
scoreboard players operation @s salmon_delta = @s salmon_eat
scoreboard players operation @s salmon_delta -= @s salmon_base
execute unless entity @s[tag=task_done] unless score @s salmon_delta = @s salmon_updata run title @s actionbar ["",{"text":"🍖 ","color":"#55FF55"},{"text":"食用: 生鲑鱼 ","color":"#55FF55"},{"score":{"name":"@s","objective":"salmon_delta"},"color":"gray"},{"text":"/4","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s salmon_delta = @s salmon_updata run tag @s add actionbar_block
scoreboard players operation @s salmon_updata = @s salmon_delta
execute as @s unless entity @s[tag=task_done] if score @s salmon_delta matches 4.. run function age:task/old_stone_age/random/eat/37_c