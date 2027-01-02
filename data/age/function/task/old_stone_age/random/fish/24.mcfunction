execute unless score @s puffer_base matches -2147483648.. run scoreboard players operation @s puffer_base = @s puffer_fish
scoreboard players operation @s puffer_delta = @s puffer_fish
scoreboard players operation @s puffer_delta -= @s puffer_base
execute unless entity @s[tag=task_done] unless score @s puffer_delta = @s puffer_updata run title @s actionbar ["",{"text":"🎣 ","color":"#55AAFF"},{"text":"捕获: 河豚 ","color":"#55AAFF"},{"score":{"name":"@s","objective":"puffer_delta"},"color":"gray"},{"text":"/2","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s puffer_delta = @s puffer_updata run tag @s add actionbar_block
scoreboard players operation @s puffer_updata = @s puffer_delta
execute as @s unless entity @s[tag=task_done] if score @s puffer_delta matches 2.. run function age:task/old_stone_age/random/fish/24_c