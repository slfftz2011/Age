playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5
execute if entity @s[team=old_stone_age] run scoreboard players add old_stone_age stage 40
xp add @s 10
tag @s add tech_fire_keep
tellraw @a ["",{text:"恭喜玩家 ",color:"#aaddaa"},{type:"selector",selector:"@s"},{text:" 掌握了科技 ",color:"#aaddaa"},{text:"保存火种",color:"gold"},{text:" !",color:"#aaddaa"}]
tellraw @a {text:"时代进度 +40! ",color:"#aaddaa"}
tellraw @s ["",{text:"🕯 ",color:"gold"},{text:"保存火种",color:"gold"},{text:"：解锁燧石打火石配方（燧石 + 黄铁矿，1 耐久）",color:"gray"}]
tellraw @s {text:" - 点燃的火把能烧 600 秒：拿在手里或放在背包里都会燃尽",color:"gray"}
tellraw @s {text:" - 淋雨或入水会立刻熄灭（熄灭后拼回未点燃火把）",color:"gray"}
