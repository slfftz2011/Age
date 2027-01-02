execute unless score @s rabbit_base matches -2147483648.. run scoreboard players operation @s rabbit_base = @s rabbit_hunt
scoreboard players operation @s rabbit_delta = @s rabbit_hunt
scoreboard players operation @s rabbit_delta -= @s rabbit_base
execute unless entity @s[tag=task_done] unless score @s rabbit_delta = @s rabbit_updata run title @s actionbar ["",{"text":"🏹 ","color":"#CFCF5F"},{"text":"狩猎: 兔 ","color":"#CFCF5F"},{"score":{"name":"@s","objective":"rabbit_delta"},"color":"gray"},{"text":"/3","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s rabbit_delta = @s rabbit_updata run tag @s add actionbar_block
scoreboard players operation @s rabbit_updata = @s rabbit_delta
execute as @s unless entity @s[tag=task_done] if score @s rabbit_delta matches 3.. run function age:task/old_stone_age/random/hunt/4_c