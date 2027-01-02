execute unless score @s sand_base matches -2147483648.. run scoreboard players operation @s sand_base = @s sand_mine
scoreboard players operation @s sand_delta = @s sand_mine
scoreboard players operation @s sand_delta -= @s sand_base
execute unless entity @s[tag=task_done] unless score @s sand_delta = @s sand_updata run title @s actionbar ["",{"text":"⛏ ","color":"#AA55FF"},{"text":"采掘: 沙子 ","color":"#AA55FF"},{"score":{"name":"@s","objective":"sand_delta"},"color":"gray"},{"text":"/16","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s sand_delta = @s sand_updata run tag @s add actionbar_block
scoreboard players operation @s sand_updata = @s sand_delta
execute as @s unless entity @s[tag=task_done] if score @s sand_delta matches 16.. run function age:task/old_stone_age/random/mine/53_c