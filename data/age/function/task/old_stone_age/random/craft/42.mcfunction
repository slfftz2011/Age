execute unless score @s stick_base matches -2147483648.. run scoreboard players operation @s stick_base = @s stick_craft
scoreboard players operation @s stick_delta = @s stick_craft
scoreboard players operation @s stick_delta -= @s stick_base
execute unless entity @s[tag=task_done] unless score @s stick_delta = @s stick_updata run title @s actionbar ["",{"text":"🔨 ","color":"#FFAA55"},{"text":"制作: 木棍 ","color":"#FFAA55"},{"score":{"name":"@s","objective":"stick_delta"},"color":"gray"},{"text":"/8","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s stick_delta = @s stick_updata run tag @s add actionbar_block
scoreboard players operation @s stick_updata = @s stick_delta
execute as @s unless entity @s[tag=task_done] if score @s stick_delta matches 8.. run function age:task/old_stone_age/random/craft/42_c