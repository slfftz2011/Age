# 槽位锁定/解锁函数
# 锁定槽位: container.9-35
# 保留槽位: hotbar.0,hotbar.1,hotbar.2,hotbar.3,hotbar.4,hotbar.5,hotbar.6,hotbar.7,hotbar.8,weapon.offhand,armor.head,armor.chest,armor.legs,armor.feet,player.cursor,player.crafting.0,player.crafting.1,player.crafting.2,player.crafting.3

# 清除保留槽位中的屏障
execute if items entity @s hotbar.0 minecraft:barrier run item replace entity @s hotbar.0 with air
execute if items entity @s hotbar.1 minecraft:barrier run item replace entity @s hotbar.1 with air
execute if items entity @s hotbar.2 minecraft:barrier run item replace entity @s hotbar.2 with air
execute if items entity @s hotbar.3 minecraft:barrier run item replace entity @s hotbar.3 with air
execute if items entity @s hotbar.4 minecraft:barrier run item replace entity @s hotbar.4 with air
execute if items entity @s hotbar.5 minecraft:barrier run item replace entity @s hotbar.5 with air
execute if items entity @s hotbar.6 minecraft:barrier run item replace entity @s hotbar.6 with air
execute if items entity @s hotbar.7 minecraft:barrier run item replace entity @s hotbar.7 with air
execute if items entity @s hotbar.8 minecraft:barrier run item replace entity @s hotbar.8 with air
execute if items entity @s weapon.offhand minecraft:barrier run item replace entity @s weapon.offhand with air
execute if items entity @s armor.head minecraft:barrier run item replace entity @s armor.head with air
execute if items entity @s armor.chest minecraft:barrier run item replace entity @s armor.chest with air
execute if items entity @s armor.legs minecraft:barrier run item replace entity @s armor.legs with air
execute if items entity @s armor.feet minecraft:barrier run item replace entity @s armor.feet with air
execute if items entity @s player.cursor minecraft:barrier run item replace entity @s player.cursor with air
execute if items entity @s player.crafting.0 minecraft:barrier run item replace entity @s player.crafting.0 with air
execute if items entity @s player.crafting.1 minecraft:barrier run item replace entity @s player.crafting.1 with air
execute if items entity @s player.crafting.2 minecraft:barrier run item replace entity @s player.crafting.2 with air
execute if items entity @s player.crafting.3 minecraft:barrier run item replace entity @s player.crafting.3 with air

# 标记锁定槽位中的玩家物品（待回收，防吞）
execute if items entity @s container.9 * unless items entity @s container.9 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.10 * unless items entity @s container.10 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.11 * unless items entity @s container.11 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.12 * unless items entity @s container.12 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.13 * unless items entity @s container.13 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.14 * unless items entity @s container.14 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.15 * unless items entity @s container.15 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.16 * unless items entity @s container.16 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.17 * unless items entity @s container.17 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.18 * unless items entity @s container.18 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.19 * unless items entity @s container.19 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.20 * unless items entity @s container.20 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.21 * unless items entity @s container.21 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.22 * unless items entity @s container.22 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.23 * unless items entity @s container.23 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.24 * unless items entity @s container.24 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.25 * unless items entity @s container.25 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.26 * unless items entity @s container.26 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.27 * unless items entity @s container.27 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.28 * unless items entity @s container.28 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.29 * unless items entity @s container.29 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.30 * unless items entity @s container.30 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.31 * unless items entity @s container.31 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.32 * unless items entity @s container.32 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.33 * unless items entity @s container.33 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.34 * unless items entity @s container.34 minecraft:barrier run tag @s add bplock_pending
execute if items entity @s container.35 * unless items entity @s container.35 minecraft:barrier run tag @s add bplock_pending

# 回收误入锁定槽位的玩家物品：移入空快捷栏，快捷栏满则暂缓回填屏障
execute if entity @s[tag=bplock_pending] run function age:bplock/old_stone_age_rescue

# 强制锁定指定槽位
execute unless items entity @s container.9 * run item replace entity @s container.9 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.10 * run item replace entity @s container.10 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.11 * run item replace entity @s container.11 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.12 * run item replace entity @s container.12 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.13 * run item replace entity @s container.13 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.14 * run item replace entity @s container.14 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.15 * run item replace entity @s container.15 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.16 * run item replace entity @s container.16 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.17 * run item replace entity @s container.17 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.18 * run item replace entity @s container.18 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.19 * run item replace entity @s container.19 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.20 * run item replace entity @s container.20 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.21 * run item replace entity @s container.21 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.22 * run item replace entity @s container.22 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.23 * run item replace entity @s container.23 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.24 * run item replace entity @s container.24 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.25 * run item replace entity @s container.25 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.26 * run item replace entity @s container.26 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.27 * run item replace entity @s container.27 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.28 * run item replace entity @s container.28 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.29 * run item replace entity @s container.29 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.30 * run item replace entity @s container.30 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.31 * run item replace entity @s container.31 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.32 * run item replace entity @s container.32 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.33 * run item replace entity @s container.33 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.34 * run item replace entity @s container.34 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute unless items entity @s container.35 * run item replace entity @s container.35 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]