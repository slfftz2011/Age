playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5
execute if entity @s[team=old_stone_age] run scoreboard players add old_stone_age stage 60
xp add @s 15
tag @s add tech_haft
tellraw @a ["",{text:"恭喜玩家 ",color:"#aaddaa"},{type:"selector",selector:"@s"},{text:" 掌握了科技 ",color:"#aaddaa"},{text:"装柄",color:"gold"},{text:" !",color:"#aaddaa"}]
tellraw @a {text:"时代进度 +60! ",color:"#aaddaa"}
tellraw @s ["",{text:"🪓 ",color:"gold"},{text:"装柄",color:"gold"},{text:"：石片 + 木棍 + 绑定结（线 / 蜜脾 / 树脂）合成装柄手斧、石刀、石锥、石凿",color:"gray"}]
tellraw @s {text:" - 伤害比徒手版 +2，耐久 +50%，挖掘效率提升",color:"gray"}
tellraw @s {text:" - 效率低下：挖掘疲劳 II → I",color:"#aaddaa"}
