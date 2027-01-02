# ===== 方块热源/冷源扫描（每 10 tick 一次，结果缓存到 env_temp_block）=====
# 由 temperature/update.mcfunction 每 2 轮（5 tick/轮）调用一次

scoreboard players set @s env_temp_block 0
function age:state/temperature/env/block
