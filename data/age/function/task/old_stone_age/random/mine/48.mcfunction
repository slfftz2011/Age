execute unless score @s dirt_base matches -2147483648.. run scoreboard players operation @s dirt_base = @s dirt_mine
scoreboard players operation @s dirt_delta = @s dirt_mine
scoreboard players operation @s dirt_delta -= @s dirt_base
execute unless entity @s[tag=task_done] unless score @s dirt_delta = @s dirt_updata run title @s actionbar ["",{"text":"⛏ ","color":"#AA55FF"},{"text":"采掘: 泥土 ","color":"#AA55FF"},{"score":{"name":"@s","objective":"dirt_delta"},"color":"gray"},{"text":"/32","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s dirt_delta = @s dirt_updata run tag @s add actionbar_block
scoreboard players operation @s dirt_updata = @s dirt_delta
execute as @s unless entity @s[tag=task_done] if score @s dirt_delta matches 32.. run function age:task/old_stone_age/random/mine/48_c