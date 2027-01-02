execute unless score @s clay_base matches -2147483648.. run scoreboard players operation @s clay_base = @s clay_mine
scoreboard players operation @s clay_delta = @s clay_mine
scoreboard players operation @s clay_delta -= @s clay_base
execute unless entity @s[tag=task_done] unless score @s clay_delta = @s clay_updata run title @s actionbar ["",{"text":"⛏ ","color":"#AA55FF"},{"text":"采掘: 黏土 ","color":"#AA55FF"},{"score":{"name":"@s","objective":"clay_delta"},"color":"gray"},{"text":"/8","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s clay_delta = @s clay_updata run tag @s add actionbar_block
scoreboard players operation @s clay_updata = @s clay_delta
execute as @s unless entity @s[tag=task_done] if score @s clay_delta matches 8.. run function age:task/old_stone_age/random/mine/52_c