execute unless score @s grass_base matches -2147483648.. run scoreboard players operation @s grass_base = @s grass_mine
scoreboard players operation @s grass_delta = @s grass_mine
scoreboard players operation @s grass_delta -= @s grass_base
execute unless entity @s[tag=task_done] unless score @s grass_delta = @s grass_updata run title @s actionbar ["",{"text":"⛏ ","color":"#AA55FF"},{"text":"采掘: 草方块 ","color":"#AA55FF"},{"score":{"name":"@s","objective":"grass_delta"},"color":"gray"},{"text":"/16","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s grass_delta = @s grass_updata run tag @s add actionbar_block
scoreboard players operation @s grass_updata = @s grass_delta
execute as @s unless entity @s[tag=task_done] if score @s grass_delta matches 16.. run function age:task/old_stone_age/random/mine/49_c