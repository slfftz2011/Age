# 火种右键未点燃的炉/篝火：点燃附近并消耗 1 火种
advancement revoke @s only age:fire/use_seed
function age:fire/ignite_near_unlit
clear @s minecraft:echo_shard[item_model="age:fire_seed"] 1
tellraw @s ["",{"text":"🔥 ","color":"gold"},{"text":"火种点着了炉火","color":"#aaddaa"}]
playsound minecraft:item.flintandsteel.use player @s ~ ~ ~ 1 1
