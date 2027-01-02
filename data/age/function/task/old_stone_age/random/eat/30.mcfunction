execute unless score @s sugar_cane_base matches -2147483648.. run scoreboard players operation @s sugar_cane_base = @s sugar_cane_eat
scoreboard players operation @s sugar_cane_delta = @s sugar_cane_eat
scoreboard players operation @s sugar_cane_delta -= @s sugar_cane_base
execute unless entity @s[tag=task_done] unless score @s sugar_cane_delta = @s sugar_cane_updata run title @s actionbar ["",{"text":"🍖 ","color":"#55FF55"},{"text":"食用: 甘蔗 ","color":"#55FF55"},{"score":{"name":"@s","objective":"sugar_cane_delta"},"color":"gray"},{"text":"/6","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s sugar_cane_delta = @s sugar_cane_updata run tag @s add actionbar_block
scoreboard players operation @s sugar_cane_updata = @s sugar_cane_delta
execute as @s unless entity @s[tag=task_done] if score @s sugar_cane_delta matches 6.. run function age:task/old_stone_age/random/eat/30_c