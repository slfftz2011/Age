# 燧石打火石右键炉/篝火：原版已点燃，补记“火的利用”
advancement revoke @s only age:fire/use_strike
execute unless entity @s[advancements={age:old_stone_age/tech_fire_use=true}] run advancement grant @s only age:old_stone_age/tech_fire_use
tellraw @s ["",{"text":"🔥 ","color":"gold"},{"text":"打火石点着了火","color":"#aaddaa"}]
