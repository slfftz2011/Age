execute unless score @s glow_squid_base matches -2147483648.. run scoreboard players operation @s glow_squid_base = @s glow_squid_fish
scoreboard players operation @s glow_squid_delta = @s glow_squid_fish
scoreboard players operation @s glow_squid_delta -= @s glow_squid_base
execute unless entity @s[tag=task_done] unless score @s glow_squid_delta = @s glow_squid_updata run title @s actionbar ["",{"text":"🎣 ","color":"#55AAFF"},{"text":"捕获: 发光鱿鱼 ","color":"#55AAFF"},{"score":{"name":"@s","objective":"glow_squid_delta"},"color":"gray"},{"text":"/3","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s glow_squid_delta = @s glow_squid_updata run tag @s add actionbar_block
scoreboard players operation @s glow_squid_updata = @s glow_squid_delta
execute as @s unless entity @s[tag=task_done] if score @s glow_squid_delta matches 3.. run function age:task/old_stone_age/random/fish/23_c