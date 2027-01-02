# 每秒推进一次火把燃烧（玩家上下文）
# 1) 淋雨(露天)或入水 → 立即熄灭
execute if predicate age:weather/is_raining if predicate age:open_air run function age:fire/torch_douse
execute if block ~ ~ ~ water run function age:fire/torch_douse
execute if block ~ ~1 ~ water run function age:fire/torch_douse
execute if block ~ ~ ~ bubble_column run function age:fire/torch_douse
# 2) 统计背包与手持中点燃火把的数量（maxCount 0 只计数不扣除）
execute store result score @s torch_count run clear @s minecraft:nautilus_shell[item_model="age:torch_lit"] 0
# 3) 没有火把：计时归零
execute if score @s torch_count matches ..0 run scoreboard players set @s torch_burn 0
# 4) 数量增加（新做了/重新点燃了火把）：计时清零，耐久条回满
execute if score @s torch_count > @s torch_prev run scoreboard players set @s torch_burn 0
execute if score @s torch_count > @s torch_prev if score @s torch_count matches 1.. run function age:fire/torch_refill
# 5) 有火把：计时 +1 秒，并让耐久条下降
execute if score @s torch_count matches 1.. run scoreboard players add @s torch_burn 1
execute if score @s torch_count matches 1.. run function age:fire/torch_damage
# 6) 满 600 秒：燃尽，变回未点燃火把
execute if score @s torch_count matches 1.. if score @s torch_burn matches 600.. run function age:fire/torch_burnout
# 7) 记录数量
scoreboard players operation @s torch_prev = @s torch_count
