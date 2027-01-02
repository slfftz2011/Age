playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5
execute if entity @s[team=old_stone_age] run scoreboard players add old_stone_age stage 40
xp add @s 10
tag @s add tech_spear
tellraw @a ["",{text:"恭喜玩家 ",color:"#aaddaa"},{type:"selector",selector:"@s"},{text:" 掌握了科技 ",color:"#aaddaa"},{text:"木矛",color:"gold"},{text:" !",color:"#aaddaa"}]
tellraw @a {text:"时代进度 +40! ",color:"#aaddaa"}
tellraw @s ["",{text:"🗡 ",color:"gold"},{text:"木矛",color:"gold"},{text:"：木棍×2 + 燧石 + 线 合成；伤害 5.5，攻击距离 +0.8",color:"gray"}]
tellraw @s {text:" - 羸弱消除（虚弱不再施加）",color:"#aaddaa"}
