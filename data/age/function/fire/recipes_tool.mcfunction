# 开天之后发放“木/骨/装柄”配方（可由阶段完成或旧存档补发触发）
recipe give @s age:crafting/wooden_spear
recipe give @s age:crafting/bone_needle
recipe give @s age:crafting/hafted_chopper
recipe give @s age:crafting/hafted_scraper
recipe give @s age:crafting/hafted_point
recipe give @s age:crafting/hafted_engraver
tag @s add tech_recipes_tool
tellraw @s ["",{"text":"🪨 ","color":"gold"},{"text":"解锁配方：","color":"#aaddaa"},{"text":"木矛、骨针、装柄四器","color":"gray"}]
