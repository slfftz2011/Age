execute unless score @s cow_base matches -2147483648.. run scoreboard players operation @s cow_base = @s cow_hunt
scoreboard players operation @s cow_delta = @s cow_hunt
scoreboard players operation @s cow_delta -= @s cow_base
execute unless entity @s[tag=task_done] unless score @s cow_delta = @s cow_updata run title @s actionbar ["",{"text":"🏹 ","color":"#CFCF5F"},{"text":"狩猎: 牛 ","color":"#CFCF5F"},{"score":{"name":"@s","objective":"cow_delta"},"color":"gray"},{"text":"/5","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s cow_delta = @s cow_updata run tag @s add actionbar_block
scoreboard players operation @s cow_updata = @s cow_delta
execute as @s unless entity @s[tag=task_done] if score @s cow_delta matches 5.. run function age:task/old_stone_age/random/hunt/3_c