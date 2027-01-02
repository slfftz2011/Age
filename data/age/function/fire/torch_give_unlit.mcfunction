loot give @s loot age:torch_unlit
scoreboard players remove @s torch_tmp 1
execute if score @s torch_tmp matches 1.. run function age:fire/torch_give_unlit
