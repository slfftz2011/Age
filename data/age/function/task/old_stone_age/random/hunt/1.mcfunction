execute unless score @s pig_base matches -2147483648.. run scoreboard players operation @s pig_base = @s pig_hunt
scoreboard players operation @s pig_delta = @s pig_hunt
scoreboard players operation @s pig_delta -= @s pig_base
execute unless entity @s[tag=task_done] unless score @s pig_delta = @s pig_updata run title @s actionbar ["",{"text":"🏹 ","color":"#CFCF5F"},{"text":"狩猎: 猪 ","color":"#CFCF5F"},{"score":{"name":"@s","objective":"pig_delta"},"color":"gray"},{"text":"/5","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s pig_delta = @s pig_updata run tag @s add actionbar_block
scoreboard players operation @s pig_updata = @s pig_delta
execute as @s unless entity @s[tag=task_done] if score @s pig_delta matches 5.. run function age:task/old_stone_age/random/hunt/1_c