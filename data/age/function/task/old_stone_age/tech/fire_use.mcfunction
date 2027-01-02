playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5
execute if entity @s[team=old_stone_age] run scoreboard players add old_stone_age stage 60
xp add @s 15
tag @s add tech_fire_use
attribute @s minecraft:burning_time base set 1.5
tellraw @a ["",{text:"恭喜玩家 ",color:"#aaddaa"},{type:"selector",selector:"@s"},{text:" 掌握了科技 ",color:"#aaddaa"},{text:"火的利用",color:"gold"},{text:" !",color:"#aaddaa"}]
tellraw @a {text:"时代进度 +60! ",color:"#aaddaa"}
tellraw @s ["",{text:"🔥 ",color:"gold"},{text:"火的利用",color:"gold"},{text:"：解锁 黏土炉 / 篝火 / 未点燃火把 / 泥偶 配方，以及用火种点燃火把；可以吃熟食了",color:"gray"}]
tellraw @s {text:" - 炉与篝火放下时是灭的：放在熔岩旁、被雷劈，或用火种/打火石点燃",color:"gray"}
tellraw @s {text:" - 火种：手持线并潜行，靠近火源 2 格内停留片刻即可取得",color:"gray"}
tellraw @s {text:" - 恐火：着火时间 +100% → +50%",color:"red"}
