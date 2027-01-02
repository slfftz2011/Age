# 点燃当前位置的黏土炉（在方块位置执行）
setblock ~ ~ ~ soul_campfire[lit=true]
playsound minecraft:item.flintandsteel.use block @a[distance=..8] ~ ~ ~ 0.8 0.9
advancement grant @a[team=old_stone_age,distance=..8,advancements={age:old_stone_age/tech_fire_use=false}] only age:old_stone_age/tech_fire_use
