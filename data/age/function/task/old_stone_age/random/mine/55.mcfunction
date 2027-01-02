execute unless score @s cobweb_base matches -2147483648.. run scoreboard players operation @s cobweb_base = @s cobweb_mine
scoreboard players operation @s cobweb_delta = @s cobweb_mine
scoreboard players operation @s cobweb_delta -= @s cobweb_base
execute unless entity @s[tag=task_done] unless score @s cobweb_delta = @s cobweb_updata run title @s actionbar ["",{"text":"⛏ ","color":"#AA55FF"},{"text":"采掘: 蜘蛛网 ","color":"#AA55FF"},{"score":{"name":"@s","objective":"cobweb_delta"},"color":"gray"},{"text":"/4","color":"gray"}]
execute unless entity @s[tag=task_done] unless score @s cobweb_delta = @s cobweb_updata run tag @s add actionbar_block
scoreboard players operation @s cobweb_updata = @s cobweb_delta
execute as @s unless entity @s[tag=task_done] if score @s cobweb_delta matches 4.. run function age:task/old_stone_age/random/mine/55_c