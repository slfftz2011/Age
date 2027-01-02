execute unless score @s clay_base matches -2147483648.. run scoreboard players operation @s clay_base = @s clay_craft
scoreboard players operation @s clay_delta = @s clay_craft
scoreboard players operation @s clay_delta -= @s clay_base
execute unless entity @s[tag=task_done] unless score @s clay_delta = @s clay_updata run title @s actionbar ["",{"text":"🔨 ","color":"#FFAA55"},{"text":"制作: 黏土 ","color":"#FFAA55"},{"score":{"name":"@s","objective":"clay_delta"},"color":"gray"},{"text":"/4","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s clay_delta = @s clay_updata run tag @s add actionbar_block
scoreboard players operation @s clay_updata = @s clay_delta
execute as @s unless entity @s[tag=task_done] if score @s clay_delta matches 4.. run function age:task/old_stone_age/random/craft/44_c