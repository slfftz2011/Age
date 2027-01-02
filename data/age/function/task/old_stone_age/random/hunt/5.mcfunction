execute unless score @s horse_base matches -2147483648.. run scoreboard players operation @s horse_base = @s horse_hunt
scoreboard players operation @s horse_delta = @s horse_hunt
scoreboard players operation @s horse_delta -= @s horse_base
execute unless entity @s[tag=task_done] unless score @s horse_delta = @s horse_updata run title @s actionbar ["",{"text":"🏹 ","color":"#CFCF5F"},{"text":"狩猎: 马 ","color":"#CFCF5F"},{"score":{"name":"@s","objective":"horse_delta"},"color":"gray"},{"text":"/3","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s horse_delta = @s horse_updata run tag @s add actionbar_block
scoreboard players operation @s horse_updata = @s horse_delta
execute as @s unless entity @s[tag=task_done] if score @s horse_delta matches 3.. run function age:task/old_stone_age/random/hunt/5_c