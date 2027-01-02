execute unless score @s red_sandstone_base matches -2147483648.. run scoreboard players operation @s red_sandstone_base = @s red_sandstone_craft
scoreboard players operation @s red_sandstone_delta = @s red_sandstone_craft
scoreboard players operation @s red_sandstone_delta -= @s red_sandstone_base
execute unless entity @s[tag=task_done] unless score @s red_sandstone_delta = @s red_sandstone_updata run title @s actionbar ["",{"text":"🔨 ","color":"#FFAA55"},{"text":"制作: 红砂岩 ","color":"#FFAA55"},{"score":{"name":"@s","objective":"red_sandstone_delta"},"color":"gray"},{"text":"/16","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s red_sandstone_delta = @s red_sandstone_updata run tag @s add actionbar_block
scoreboard players operation @s red_sandstone_updata = @s red_sandstone_delta
execute as @s unless entity @s[tag=task_done] if score @s red_sandstone_delta matches 16.. run function age:task/old_stone_age/random/craft/47_c