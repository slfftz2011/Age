execute unless score @s gravel_base matches -2147483648.. run scoreboard players operation @s gravel_base = @s gravel_mine
scoreboard players operation @s gravel_delta = @s gravel_mine
scoreboard players operation @s gravel_delta -= @s gravel_base
execute unless entity @s[tag=task_done] unless score @s gravel_delta = @s gravel_updata run title @s actionbar ["",{"text":"⛏ ","color":"#AA55FF"},{"text":"采掘: 沙砾 ","color":"#AA55FF"},{"score":{"name":"@s","objective":"gravel_delta"},"color":"gray"},{"text":"/8","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s gravel_delta = @s gravel_updata run tag @s add actionbar_block
scoreboard players operation @s gravel_updata = @s gravel_delta
execute as @s unless entity @s[tag=task_done] if score @s gravel_delta matches 8.. run function age:task/old_stone_age/random/mine/56_c