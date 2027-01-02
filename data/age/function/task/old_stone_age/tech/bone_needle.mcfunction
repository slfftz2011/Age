playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5
execute if entity @s[team=old_stone_age] run scoreboard players add old_stone_age stage 40
xp add @s 10
tag @s add tech_bone_needle
attribute @s minecraft:fall_damage_multiplier base set 1.5
tellraw @a ["",{text:"恭喜玩家 ",color:"#aaddaa"},{type:"selector",selector:"@s"},{text:" 掌握了科技 ",color:"#aaddaa"},{text:"骨针",color:"gold"},{text:" !",color:"#aaddaa"}]
tellraw @a {text:"时代进度 +40! ",color:"#aaddaa"}
tellraw @s ["",{text:"🦴 ",color:"gold"},{text:"骨针",color:"gold"},{text:"：骨头 + 燧石 磨成；缝制皮革头盔/胸甲/靴子与草裙时各消耗 1 根",color:"gray"}]
tellraw @s {text:" - 狩猎猪/牛/羊/马/驴会掉落骨头",color:"gray"}
tellraw @s {text:" - 易碎：摔落伤害 +100% → +50%",color:"#aaddaa"}
