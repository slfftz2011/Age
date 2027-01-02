execute unless score @s red_sand_base matches -2147483648.. run scoreboard players operation @s red_sand_base = @s red_sand_mine
scoreboard players operation @s red_sand_delta = @s red_sand_mine
scoreboard players operation @s red_sand_delta -= @s red_sand_base
execute unless entity @s[tag=task_done] unless score @s red_sand_delta = @s red_sand_updata run title @s actionbar ["",{"text":"⛏ ","color":"#AA55FF"},{"text":"采掘: 红沙 ","color":"#AA55FF"},{"score":{"name":"@s","objective":"red_sand_delta"},"color":"gray"},{"text":"/16","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s red_sand_delta = @s red_sand_updata run tag @s add actionbar_block
scoreboard players operation @s red_sand_updata = @s red_sand_delta
execute as @s unless entity @s[tag=task_done] if score @s red_sand_delta matches 16.. run function age:task/old_stone_age/random/mine/54_c