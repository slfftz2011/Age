execute unless score @s squid_base matches -2147483648.. run scoreboard players operation @s squid_base = @s squid_fish
scoreboard players operation @s squid_delta = @s squid_fish
scoreboard players operation @s squid_delta -= @s squid_base
execute unless entity @s[tag=task_done] unless score @s squid_delta = @s squid_updata run title @s actionbar ["",{"text":"🎣 ","color":"#55AAFF"},{"text":"捕获: 鱿鱼 ","color":"#55AAFF"},{"score":{"name":"@s","objective":"squid_delta"},"color":"gray"},{"text":"/3","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s squid_delta = @s squid_updata run tag @s add actionbar_block
scoreboard players operation @s squid_updata = @s squid_delta
execute as @s unless entity @s[tag=task_done] if score @s squid_delta matches 3.. run function age:task/old_stone_age/random/fish/22_c