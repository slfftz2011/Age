execute unless score @s log_base matches -2147483648.. run scoreboard players operation @s log_base = @s log_mine
scoreboard players operation @s log_delta = @s log_mine
scoreboard players operation @s log_delta -= @s log_base
execute unless entity @s[tag=task_done] unless score @s log_delta = @s log_updata run title @s actionbar ["",{"text":"⛏ ","color":"#AA55FF"},{"text":"采掘: 原木 ","color":"#AA55FF"},{"score":{"name":"@s","objective":"log_delta"},"color":"gray"},{"text":"/8","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s log_delta = @s log_updata run tag @s add actionbar_block
scoreboard players operation @s log_updata = @s log_delta
execute as @s unless entity @s[tag=task_done] if score @s log_delta matches 8.. run function age:task/old_stone_age/random/mine/51_c