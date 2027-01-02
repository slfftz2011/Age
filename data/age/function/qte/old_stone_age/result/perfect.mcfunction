scoreboard players add @s qte_combo 1
execute if score @s qte_combo matches 10.. if entity @s[team=old_stone_age] run advancement grant @s only age:old_stone_age/branch_4
tellraw @s {"text":"完美！","color":"green"}
execute store result storage age:qte.old_stone_age.res combo int 1 run scoreboard players get @s qte_combo
function age:qte/old_stone_age/show_combo with storage age:qte.old_stone_age.res
function age:qte/old_stone_age/reward/perfect
function age:qte/old_stone_age/util/cleanup