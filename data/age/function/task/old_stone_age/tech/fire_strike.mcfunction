playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5
execute if entity @s[team=old_stone_age] run scoreboard players add old_stone_age stage 50
xp add @s 12
tag @s add tech_fire_strike
attribute @s minecraft:burning_time base set 1.0
tellraw @a ["",{text:"恭喜玩家 ",color:"#aaddaa"},{type:"selector",selector:"@s"},{text:" 掌握了科技 ",color:"#aaddaa"},{text:"击石取火",color:"gold"},{text:" !",color:"#aaddaa"}]
tellraw @a {text:"时代进度 +50! ",color:"#aaddaa"}
tellraw @s ["",{text:"🪨 ",color:"gold"},{text:"击石取火",color:"gold"},{text:"：打出第一把燧石打火石：1 耐久，点一次就碎",color:"gray"}]
tellraw @s {text:" - 黄铁矿由筛砂砾（QTE）获得",color:"gray"}
tellraw @s {text:" - 恐火消除：着火时间 +50% → +0%",color:"#aaddaa"}
