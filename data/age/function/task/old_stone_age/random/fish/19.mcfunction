execute unless score @s cod_base matches -2147483648.. run scoreboard players operation @s cod_base = @s cod_fish
scoreboard players operation @s cod_delta = @s cod_fish
scoreboard players operation @s cod_delta -= @s cod_base
execute unless entity @s[tag=task_done] unless score @s cod_delta = @s cod_updata run title @s actionbar ["",{"text":"🎣 ","color":"#55AAFF"},{"text":"捕获: 鳕鱼 ","color":"#55AAFF"},{"score":{"name":"@s","objective":"cod_delta"},"color":"gray"},{"text":"/5","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s cod_delta = @s cod_updata run tag @s add actionbar_block
scoreboard players operation @s cod_updata = @s cod_delta
execute as @s unless entity @s[tag=task_done] if score @s cod_delta matches 5.. run function age:task/old_stone_age/random/fish/19_c