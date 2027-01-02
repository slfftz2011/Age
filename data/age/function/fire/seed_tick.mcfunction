# 每 10 tick 对每个旧石器玩家检查：潜行 + 手持线
execute unless predicate age:entity_sneaking run return 0
execute unless items entity @s weapon.mainhand minecraft:string run return 0
function age:fire/seed_scan
tag @s remove seed_harvested
