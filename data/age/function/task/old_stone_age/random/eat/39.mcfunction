execute unless score @s puffer_base matches -2147483648.. run scoreboard players operation @s puffer_base = @s puffer_eat
scoreboard players operation @s puffer_delta = @s puffer_eat
scoreboard players operation @s puffer_delta -= @s puffer_base
execute unless entity @s[tag=task_done] unless score @s puffer_delta = @s puffer_updata run title @s actionbar ["",{"text":"🍖 ","color":"#55FF55"},{"text":"食用: 河豚 ","color":"#55FF55"},{"score":{"name":"@s","objective":"puffer_delta"},"color":"gray"},{"text":"/1","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s puffer_delta = @s puffer_updata run tag @s add actionbar_block
scoreboard players operation @s puffer_updata = @s puffer_delta
execute as @s unless entity @s[tag=task_done] if score @s puffer_delta matches 1.. run function age:task/old_stone_age/random/eat/39_c