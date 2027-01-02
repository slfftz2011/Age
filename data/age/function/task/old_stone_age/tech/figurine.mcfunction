playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5
execute if entity @s[team=old_stone_age] run scoreboard players add old_stone_age stage 50
xp add @s 12
tag @s add tech_figurine
tellraw @a ["",{text:"恭喜玩家 ",color:"#aaddaa"},{type:"selector",selector:"@s"},{text:" 掌握了科技 ",color:"#aaddaa"},{text:"陶之萌芽",color:"gold"},{text:" !",color:"#aaddaa"}]
tellraw @a {text:"时代进度 +50! ",color:"#aaddaa"}
tellraw @s ["",{text:"🏺 ",color:"gold"},{text:"陶之萌芽",color:"gold"},{text:"：把泥偶（黏土 + 木棍）对点燃的炉子右键，烧成陶偶（不会糊）",color:"gray"}]
tellraw @s {text:" - 陶偶目前是装饰物，也是后续陶容器与饰品系统的前置",color:"gray"}
