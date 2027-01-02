#-------------------------
# 数据包主循环
# age:loop
#-------------------------


# 计时器
scoreboard players add a time 1
execute if score a time matches 1200.. positioned over world_surface positioned 0 0 0 run function age:update/time


# 节流门控（性能：高频扫描降频执行，不影响判定结果）
scoreboard players add a gate4 1
execute if score a gate4 matches 4.. run scoreboard players set a gate4 0
scoreboard players add a gate10 1
execute if score a gate10 matches 10.. run scoreboard players set a gate10 0
scoreboard players add a gate20 1
execute if score a gate20 matches 20.. run scoreboard players set a gate20 0


# 新玩家加入
function age:update/new


# Bossbar
bossbar set old_stone_age players @a[team=old_stone_age]
bossbar set mid_stone_age players @a[team=mid_stone_age]
bossbar set new_stone_age players @a[team=new_stone_age]
bossbar set copper_age players @a[team=copper_age]
bossbar set bronze_age players @a[team=bronze_age]
bossbar set pre_iron_age players @a[team=pre_iron_age]
bossbar set mid_iron_age players @a[team=mid_iron_age]
bossbar set late_iron_age players @a[team=late_iron_age]
bossbar set steam_age players @a[team=steam_age]
bossbar set steam_age_2 players @a[team=steam_age_2]
bossbar set steam_age_3 players @a[team=steam_age_3]
bossbar set steam_age_4 players @a[team=steam_age_4]
bossbar set steam_age_5 players @a[team=steam_age_5]
bossbar set modern_age players @a[team=modern_age]

execute store result bossbar old_stone_age value run scoreboard players get old_stone_age stage
execute store result bossbar mid_stone_age value run scoreboard players get mid_stone_age stage
execute store result bossbar new_stone_age value run scoreboard players get new_stone_age stage
execute store result bossbar copper_age value run scoreboard players get copper_age stage
execute store result bossbar bronze_age value run scoreboard players get bronze_age stage 
execute store result bossbar pre_iron_age value run scoreboard players get pre_iron_age stage 
execute store result bossbar mid_iron_age value run scoreboard players get mid_iron_age stage 
execute store result bossbar late_iron_age value run scoreboard players get late_iron_age stage  
execute store result bossbar steam_age value run scoreboard players get steam_age stage  
execute store result bossbar steam_age_2 value run scoreboard players get steam_age_2 stage   
execute store result bossbar steam_age_3 value run scoreboard players get steam_age_3 stage  
execute store result bossbar steam_age_4 value run scoreboard players get steam_age_4 stage  
execute store result bossbar steam_age_5 value run scoreboard players get steam_age_5 stage  


# 记分板
scoreboard players set @a[team=old_stone_age] age 1
scoreboard players set @a[team=mid_stone_age] age 2
scoreboard players set @a[team=new_stone_age] age 3
scoreboard players set @a[team=copper_age] age 4
scoreboard players set @a[team=bronze_age] age 5
scoreboard players set @a[team=pre_iron_age] age 6
scoreboard players set @a[team=mid_iron_age] age 7
scoreboard players set @a[team=late_iron_age] age 8
scoreboard players set @a[team=steam_age] age 9
scoreboard players set @a[team=steam_age_2] age 10
scoreboard players set @a[team=steam_age_3] age 11
scoreboard players set @a[team=steam_age_4] age 12
scoreboard players set @a[team=steam_age_5] age 13
scoreboard players set @a[team=modern_age] age 14


# 时代晋升
execute if score old_stone_age stage matches 2900.. run function age:update/old_stone
execute if score mid_stone_age stage matches 600.. run function age:update/mid_stone
execute if score new_stone_age stage matches 1000.. run function age:update/new_stone
execute if score copper_age stage matches 250.. run function age:update/copper
execute if score bronze_age stage matches 1600.. run function age:update/bronze
execute if score pre_iron_age stage matches 560.. run function age:update/pre_iron
execute if score mid_iron_age stage matches 800.. run function age:update/mid_iron
execute if score late_iron_age stage matches 7200.. run function age:update/late_iron
execute if score steam_age stage matches 400.. run function age:update/steam
execute if score steam_age_2 stage matches 280.. run function age:update/steam_2
execute if score steam_age_3 stage matches 800.. run function age:update/steam_3
execute if score steam_age_4 stage matches 1280.. run function age:update/steam_4
execute if score steam_age_5 stage matches 5120.. run function age:update/steam_5


# 物品替换
execute as @a run clear @s minecraft:echo_shard[!minecraft:custom_data={"from": "old_stone_age", "special": 0b}]
execute as @a if items entity @s container.* flint[custom_data={special:1b,from:"old_stone_age"}] run function age:convert/flint
execute as @a if items entity @s container.* potion[!custom_data={water:1b},potion_contents={potion:thick}] run function age:convert/purified_water
execute as @a if items entity @s container.* potion[!custom_data={water:1b},potion_contents={potion:mundane}] run function age:convert/clear_water
execute as @a if items entity @s container.* potion[!custom_data={water:1b},potion_contents={potion:water}] run function age:convert/wasted_water
execute as @a if items entity @s container.* minecraft:glass_bottle[!item_model="age:wooden_bottle"] run function age:convert/bottle

execute as @a[team=old_stone_age] if items entity @s weapon.mainhand stone_axe[!custom_data={special:0b,from:"old_stone_age"}] run loot replace entity @s weapon.mainhand loot age:chopper
execute as @a[team=old_stone_age] if items entity @s weapon.mainhand stone_sword[!custom_data={special:0b,from:"old_stone_age"}] run loot replace entity @s weapon.mainhand loot age:scraper
execute as @a[team=old_stone_age] if items entity @s weapon.mainhand stone_shovel[!custom_data={special:0b,from:"old_stone_age"}] run loot replace entity @s weapon.mainhand loot age:engraver
# 旧石器：清掉箱子/战利品里来的普通木剑（本包的木矛带 item_model，不受影响）
execute as @a[team=old_stone_age] if items entity @s container.* minecraft:wooden_sword[!item_model="age:wooden_spear"] run clear @s minecraft:wooden_sword[!item_model="age:wooden_spear"]
execute as @a[team=old_stone_age] if items entity @s container.* #age:ban/old_stone_age run function age:clear/old_stone_age
execute as @a[team=old_stone_age] if items entity @s weapon.offhand #age:ban/old_stone_age run function age:clear/old_stone_age
execute as @a[team=old_stone_age] if items entity @s armor.head #age:ban/old_stone_age run function age:clear/old_stone_age
execute as @a[team=old_stone_age] if items entity @s armor.chest #age:ban/old_stone_age run function age:clear/old_stone_age
execute as @a[team=old_stone_age] if items entity @s armor.legs #age:ban/old_stone_age run function age:clear/old_stone_age
execute as @a[team=old_stone_age] if items entity @s armor.feet #age:ban/old_stone_age run function age:clear/old_stone_age


# 效果给予
# 负面效果（时长 5s，每 0.5s 重刷一次即可）
execute if score a gate10 matches 5 run effect give @a[team=old_stone_age] unluck 5 9
execute if score a gate10 matches 5 run effect clear @a[team=old_stone_age] hero_of_the_village
execute if score a gate10 matches 5 run effect give @a[team=old_stone_age] hunger 5 1
execute if score a gate10 matches 5 run effect give @a[team=old_stone_age,tag=!tech_haft] mining_fatigue 5 1
execute if score a gate10 matches 5 run effect give @a[team=old_stone_age,tag=tech_haft] mining_fatigue 5 0
execute if score a gate10 matches 5 run effect give @a[team=old_stone_age] slowness 5 1
execute if score a gate10 matches 5 run effect give @a[team=old_stone_age,tag=!tech_spear] weakness 5



# 火系统
# 熔岩旁自动点燃未点燃的炉/篝火（每 10 tick 扫一次）
execute if score a gate10 matches 1 as @a[team=old_stone_age] at @s run function age:fire/guard
# 手持线潜行取火种（每 10 tick）
execute if score a gate10 matches 1 as @a[team=old_stone_age] at @s run function age:fire/seed_tick
# 未学会用火前仍吃不了熟食（每 10 tick）
execute if score a gate10 matches 2 as @a[team=old_stone_age,tag=!tech_fire_use] run function age:clear/cooked_food
# 炉烤计时（每 10 tick 推进）
execute if score a gate10 matches 3 as @e[type=marker,tag=oven_cooking] at @s run function age:fire/cook_tick
# 雷击点燃炉/篝火（逐 tick 检测，触发一次即打标）
execute as @e[type=lightning_bolt,tag=!fire_struck] at @s run function age:fire/lightning_ignite
# 火把燃烧（每秒推进 1 次）
execute if score a gate20 matches 1 as @a[team=old_stone_age] at @s run function age:fire/torch_tick


# 配方锁定（每 4 tick 执行一次）
execute if score a gate4 matches 1 as @a[team=old_stone_age] run function age:recipe_take/old_stone_age


# 任务跟踪
function age:task/check

execute as @a[tag=task_old_stone_1_tracking] run function age:task/old_stone_age/main/1_track
execute as @a[tag=task_old_stone_2a_tracking] run function age:task/old_stone_age/main/2a_track
execute as @a[tag=task_old_stone_2b_tracking] run function age:task/old_stone_age/main/2b_track
execute as @a[tag=task_old_stone_4a_tracking] run function age:task/old_stone_age/main/4a_track
execute as @a if score @s task_old_stone_a_done matches 1 if score @s task_old_stone_b_done matches 1 run function age:task/old_stone_age/main/done

# 背包禁用
# 背包禁用（每 4 tick 执行一次；清除保留槽屏障/条件写锁定槽屏障）
execute if score a gate4 matches 2 as @a[team=old_stone_age] run function age:bplock/old_stone_age
# 清理玩家附近掉落的锁定屏障（每 4 tick；屏障掉落物只可能产生于玩家附近）
execute if score a gate4 matches 3 as @a[team=old_stone_age] at @s run kill @e[type=item,distance=..16,nbt={Item:{id:"minecraft:barrier"}}]

# 状态更新
execute as @a run function age:state/update

scoreboard players add #state time 1
execute if score #state time matches 32.. run function age:state/show


# 其他
# 检测旧石器玩家是否看向容器，如果是则锁定（每 10 tick 执行一次）
execute if score a gate10 matches 1 as @a[team=old_stone_age] at @s run function age:container/unlock_radius
execute as @a[team=old_stone_age] at @s anchored eyes run function age:container/lock_sight
# 破坏旧石器玩家周围红石方块（每 4 tick）
execute if score a gate4 matches 0 as @a[team=old_stone_age] at @s run fill ~-2 ~-2 ~-2 ~2 ~2 ~2 air replace #age:redstone_blocks destroy
# QTE
execute as @a[tag=!in_qte] run function age:qte/old_stone_age/try_trigger
execute as @a[tag=in_qte,tag=qte_waiting] run function age:qte/old_stone_age/wait_tick
execute as @a[tag=in_qte,tag=qte_running] run function age:qte/old_stone_age/bar_tick

# 启用所有玩家的翻页触发器
scoreboard players enable @a age_gamerule_page
function age:gamerule/check


# 启用菜单触发器
scoreboard players enable @a age_menu

# 点击“游戏规则” → 跳转第一页
execute as @a[scores={age_menu=1}] run function age:gamerule/1

# 点击“更新日志” → 打开更新日志
execute as @a[scores={age_menu=2}] run function age:change_log

# 处理完毕，重置并重新启用
scoreboard players reset @a age_menu
scoreboard players enable @a age_menu