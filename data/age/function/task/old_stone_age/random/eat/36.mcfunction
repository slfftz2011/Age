execute unless score @s cod_base matches -2147483648.. run scoreboard players operation @s cod_base = @s cod_eat
scoreboard players operation @s cod_delta = @s cod_eat
scoreboard players operation @s cod_delta -= @s cod_base
execute unless entity @s[tag=task_done] unless score @s cod_delta = @s cod_updata run title @s actionbar ["",{"text":"🍖 ","color":"#55FF55"},{"text":"食用: 生鳕鱼 ","color":"#55FF55"},{"score":{"name":"@s","objective":"cod_delta"},"color":"gray"},{"text":"/4","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s cod_delta = @s cod_updata run tag @s add actionbar_block
scoreboard players operation @s cod_updata = @s cod_delta
execute as @s unless entity @s[tag=task_done] if score @s cod_delta matches 4.. run function age:task/old_stone_age/random/eat/36_c