execute unless score @s salmon_base matches -2147483648.. run scoreboard players operation @s salmon_base = @s salmon_fish
scoreboard players operation @s salmon_delta = @s salmon_fish
scoreboard players operation @s salmon_delta -= @s salmon_base
execute unless entity @s[tag=task_done] unless score @s salmon_delta = @s salmon_updata run title @s actionbar ["",{"text":"🎣 ","color":"#55AAFF"},{"text":"捕获: 鲑鱼 ","color":"#55AAFF"},{"score":{"name":"@s","objective":"salmon_delta"},"color":"gray"},{"text":"/5","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s salmon_delta = @s salmon_updata run tag @s add actionbar_block
scoreboard players operation @s salmon_updata = @s salmon_delta
execute as @s unless entity @s[tag=task_done] if score @s salmon_delta matches 5.. run function age:task/old_stone_age/random/fish/20_c