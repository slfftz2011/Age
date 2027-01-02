# 宏：开烤（标记放在玩家脚下）
$clear @s $(raw) 1
$summon marker ~ ~ ~ {Tags:["oven_cooking","cook_$(type)"]}
tellraw @s ["",{"text":"🍳 ","color":"gold"},{"text":"放上炉子了：5 秒后熟，20 秒不取会烤糊","color":"gray"}]
playsound minecraft:block.furnace.fire_crackle block @s ~ ~ ~ 1 1
