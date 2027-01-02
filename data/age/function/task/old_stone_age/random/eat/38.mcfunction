execute unless score @s tropical_base matches -2147483648.. run scoreboard players operation @s tropical_base = @s tropical_eat
scoreboard players operation @s tropical_delta = @s tropical_eat
scoreboard players operation @s tropical_delta -= @s tropical_base
execute unless entity @s[tag=task_done] unless score @s tropical_delta = @s tropical_updata run title @s actionbar ["",{"text":"🍖 ","color":"#55FF55"},{"text":"食用: 热带鱼 ","color":"#55FF55"},{"score":{"name":"@s","objective":"tropical_delta"},"color":"gray"},{"text":"/3","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s tropical_delta = @s tropical_updata run tag @s add actionbar_block
scoreboard players operation @s tropical_updata = @s tropical_delta
execute as @s unless entity @s[tag=task_done] if score @s tropical_delta matches 3.. run function age:task/old_stone_age/random/eat/38_c