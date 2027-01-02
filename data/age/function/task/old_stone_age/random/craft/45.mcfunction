execute unless score @s leather_base matches -2147483648.. run scoreboard players operation @s leather_base = @s leather_craft
scoreboard players operation @s leather_delta = @s leather_craft
scoreboard players operation @s leather_delta -= @s leather_base
execute unless entity @s[tag=task_done] unless score @s leather_delta = @s leather_updata run title @s actionbar ["",{"text":"🔨 ","color":"#FFAA55"},{"text":"制作: 皮革 ","color":"#FFAA55"},{"score":{"name":"@s","objective":"leather_delta"},"color":"gray"},{"text":"/3","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s leather_delta = @s leather_updata run tag @s add actionbar_block
scoreboard players operation @s leather_updata = @s leather_delta
execute as @s unless entity @s[tag=task_done] if score @s leather_delta matches 3.. run function age:task/old_stone_age/random/craft/45_c