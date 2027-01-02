execute unless score @s spider_eye_base matches -2147483648.. run scoreboard players operation @s spider_eye_base = @s spider_eye_eat
scoreboard players operation @s spider_eye_delta = @s spider_eye_eat
scoreboard players operation @s spider_eye_delta -= @s spider_eye_base
execute unless entity @s[tag=task_done] unless score @s spider_eye_delta = @s spider_eye_updata run title @s actionbar ["",{"text":"🍖 ","color":"#55FF55"},{"text":"食用: 蜘蛛眼 ","color":"#55FF55"},{"score":{"name":"@s","objective":"spider_eye_delta"},"color":"gray"},{"text":"/1","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s spider_eye_delta = @s spider_eye_updata run tag @s add actionbar_block
scoreboard players operation @s spider_eye_updata = @s spider_eye_delta
execute as @s unless entity @s[tag=task_done] if score @s spider_eye_delta matches 1.. run function age:task/old_stone_age/random/eat/41_c