# 点燃的火把右键未点燃的炉/篝火：点燃附近（不消耗火把）
advancement revoke @s only age:fire/use_torch
function age:fire/ignite_near_unlit
tellraw @s ["",{"text":"🔥 ","color":"gold"},{"text":"火把点着了炉火","color":"#aaddaa"}]
playsound minecraft:item.flintandsteel.use player @s ~ ~ ~ 1 1
