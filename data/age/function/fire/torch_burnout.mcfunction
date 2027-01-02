# 火把燃尽：全部变回未点燃火把
scoreboard players operation @s torch_tmp = @s torch_count
clear @s minecraft:nautilus_shell[item_model="age:torch_lit"]
execute if score @s torch_tmp matches 1.. run function age:fire/torch_give_unlit
scoreboard players set @s torch_burn 0
tellraw @s ["",{"text":"🌫 ","color":"gold"},{"text":"火把燃尽了，只剩未点燃的火把","color":"#aaddaa"}]
playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 1 1
