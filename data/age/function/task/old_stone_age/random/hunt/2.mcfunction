execute unless score @s sheep_base matches -2147483648.. run scoreboard players operation @s sheep_base = @s sheep_hunt
scoreboard players operation @s sheep_delta = @s sheep_hunt
scoreboard players operation @s sheep_delta -= @s sheep_base
execute unless entity @s[tag=task_done] unless score @s sheep_delta = @s sheep_updata run title @s actionbar ["",{"text":"🏹 ","color":"#CFCF5F"},{"text":"狩猎: 羊 ","color":"#CFCF5F"},{"score":{"name":"@s","objective":"sheep_delta"},"color":"gray"},{"text":"/5","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s sheep_delta = @s sheep_updata run tag @s add actionbar_block
scoreboard players operation @s sheep_updata = @s sheep_delta
execute as @s unless entity @s[tag=task_done] if score @s sheep_delta matches 5.. run function age:task/old_stone_age/random/hunt/2_c