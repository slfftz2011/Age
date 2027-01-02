# 熄灭玩家身上所有点燃火把，变回未点燃火把
execute store result score @s torch_count run clear @s minecraft:nautilus_shell[item_model="age:torch_lit"] 0
execute if score @s torch_count matches 1.. run scoreboard players operation @s torch_tmp = @s torch_count
execute if score @s torch_count matches 1.. run clear @s minecraft:nautilus_shell[item_model="age:torch_lit"]
execute if score @s torch_count matches 1.. run function age:fire/torch_give_unlit
execute if score @s torch_count matches 1.. run tellraw @s ["",{"text":"💧 ","color":"aqua"},{"text":"火把被浇灭了，变回未点燃的火把","color":"#aaddaa"}]
execute if score @s torch_count matches 1.. run playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 1 1
scoreboard players set @s torch_burn 0
