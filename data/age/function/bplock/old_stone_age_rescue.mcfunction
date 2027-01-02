# 回收误入锁定槽位的玩家物品（防吞）
# 当某锁定槽出现非屏障物品时，依次尝试移入空快捷栏；快捷栏全满则保留原物品、
# 暂缓回填该槽屏障，并保留 bplock_pending 标记待下一轮重试。
# 后续扩展：可按槽位配置允许物品白名单（如饰品），命中白名单则跳过回收。

tag @s remove bplock_pending

# container.9
execute if items entity @s container.9 * unless items entity @s container.9 minecraft:barrier run tag @s add rescue_container_9
execute if entity @s[tag=rescue_container_9] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.9
execute if entity @s[tag=rescue_try] run item replace entity @s container.9 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_9
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_9] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.9
execute if entity @s[tag=rescue_try] run item replace entity @s container.9 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_9
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_9] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.9
execute if entity @s[tag=rescue_try] run item replace entity @s container.9 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_9
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_9] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.9
execute if entity @s[tag=rescue_try] run item replace entity @s container.9 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_9
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_9] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.9
execute if entity @s[tag=rescue_try] run item replace entity @s container.9 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_9
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_9] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.9
execute if entity @s[tag=rescue_try] run item replace entity @s container.9 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_9
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_9] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.9
execute if entity @s[tag=rescue_try] run item replace entity @s container.9 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_9
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_9] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.9
execute if entity @s[tag=rescue_try] run item replace entity @s container.9 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_9
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_9] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.9
execute if entity @s[tag=rescue_try] run item replace entity @s container.9 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_9
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.9 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_9] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_9] run tag @s remove rescue_container_9

# container.10
execute if items entity @s container.10 * unless items entity @s container.10 minecraft:barrier run tag @s add rescue_container_10
execute if entity @s[tag=rescue_container_10] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.10
execute if entity @s[tag=rescue_try] run item replace entity @s container.10 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_10
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_10] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.10
execute if entity @s[tag=rescue_try] run item replace entity @s container.10 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_10
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_10] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.10
execute if entity @s[tag=rescue_try] run item replace entity @s container.10 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_10
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_10] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.10
execute if entity @s[tag=rescue_try] run item replace entity @s container.10 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_10
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_10] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.10
execute if entity @s[tag=rescue_try] run item replace entity @s container.10 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_10
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_10] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.10
execute if entity @s[tag=rescue_try] run item replace entity @s container.10 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_10
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_10] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.10
execute if entity @s[tag=rescue_try] run item replace entity @s container.10 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_10
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_10] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.10
execute if entity @s[tag=rescue_try] run item replace entity @s container.10 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_10
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_10] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.10
execute if entity @s[tag=rescue_try] run item replace entity @s container.10 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_10
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.10 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_10] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_10] run tag @s remove rescue_container_10

# container.11
execute if items entity @s container.11 * unless items entity @s container.11 minecraft:barrier run tag @s add rescue_container_11
execute if entity @s[tag=rescue_container_11] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.11
execute if entity @s[tag=rescue_try] run item replace entity @s container.11 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_11
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_11] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.11
execute if entity @s[tag=rescue_try] run item replace entity @s container.11 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_11
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_11] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.11
execute if entity @s[tag=rescue_try] run item replace entity @s container.11 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_11
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_11] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.11
execute if entity @s[tag=rescue_try] run item replace entity @s container.11 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_11
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_11] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.11
execute if entity @s[tag=rescue_try] run item replace entity @s container.11 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_11
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_11] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.11
execute if entity @s[tag=rescue_try] run item replace entity @s container.11 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_11
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_11] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.11
execute if entity @s[tag=rescue_try] run item replace entity @s container.11 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_11
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_11] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.11
execute if entity @s[tag=rescue_try] run item replace entity @s container.11 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_11
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_11] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.11
execute if entity @s[tag=rescue_try] run item replace entity @s container.11 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_11
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.11 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_11] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_11] run tag @s remove rescue_container_11

# container.12
execute if items entity @s container.12 * unless items entity @s container.12 minecraft:barrier run tag @s add rescue_container_12
execute if entity @s[tag=rescue_container_12] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.12
execute if entity @s[tag=rescue_try] run item replace entity @s container.12 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_12
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_12] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.12
execute if entity @s[tag=rescue_try] run item replace entity @s container.12 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_12
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_12] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.12
execute if entity @s[tag=rescue_try] run item replace entity @s container.12 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_12
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_12] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.12
execute if entity @s[tag=rescue_try] run item replace entity @s container.12 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_12
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_12] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.12
execute if entity @s[tag=rescue_try] run item replace entity @s container.12 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_12
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_12] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.12
execute if entity @s[tag=rescue_try] run item replace entity @s container.12 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_12
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_12] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.12
execute if entity @s[tag=rescue_try] run item replace entity @s container.12 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_12
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_12] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.12
execute if entity @s[tag=rescue_try] run item replace entity @s container.12 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_12
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_12] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.12
execute if entity @s[tag=rescue_try] run item replace entity @s container.12 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_12
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.12 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_12] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_12] run tag @s remove rescue_container_12

# container.13
execute if items entity @s container.13 * unless items entity @s container.13 minecraft:barrier run tag @s add rescue_container_13
execute if entity @s[tag=rescue_container_13] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.13
execute if entity @s[tag=rescue_try] run item replace entity @s container.13 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_13
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_13] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.13
execute if entity @s[tag=rescue_try] run item replace entity @s container.13 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_13
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_13] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.13
execute if entity @s[tag=rescue_try] run item replace entity @s container.13 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_13
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_13] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.13
execute if entity @s[tag=rescue_try] run item replace entity @s container.13 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_13
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_13] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.13
execute if entity @s[tag=rescue_try] run item replace entity @s container.13 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_13
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_13] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.13
execute if entity @s[tag=rescue_try] run item replace entity @s container.13 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_13
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_13] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.13
execute if entity @s[tag=rescue_try] run item replace entity @s container.13 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_13
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_13] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.13
execute if entity @s[tag=rescue_try] run item replace entity @s container.13 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_13
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_13] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.13
execute if entity @s[tag=rescue_try] run item replace entity @s container.13 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_13
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.13 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_13] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_13] run tag @s remove rescue_container_13

# container.14
execute if items entity @s container.14 * unless items entity @s container.14 minecraft:barrier run tag @s add rescue_container_14
execute if entity @s[tag=rescue_container_14] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.14
execute if entity @s[tag=rescue_try] run item replace entity @s container.14 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_14
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_14] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.14
execute if entity @s[tag=rescue_try] run item replace entity @s container.14 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_14
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_14] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.14
execute if entity @s[tag=rescue_try] run item replace entity @s container.14 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_14
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_14] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.14
execute if entity @s[tag=rescue_try] run item replace entity @s container.14 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_14
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_14] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.14
execute if entity @s[tag=rescue_try] run item replace entity @s container.14 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_14
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_14] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.14
execute if entity @s[tag=rescue_try] run item replace entity @s container.14 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_14
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_14] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.14
execute if entity @s[tag=rescue_try] run item replace entity @s container.14 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_14
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_14] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.14
execute if entity @s[tag=rescue_try] run item replace entity @s container.14 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_14
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_14] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.14
execute if entity @s[tag=rescue_try] run item replace entity @s container.14 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_14
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.14 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_14] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_14] run tag @s remove rescue_container_14

# container.15
execute if items entity @s container.15 * unless items entity @s container.15 minecraft:barrier run tag @s add rescue_container_15
execute if entity @s[tag=rescue_container_15] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.15
execute if entity @s[tag=rescue_try] run item replace entity @s container.15 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_15
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_15] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.15
execute if entity @s[tag=rescue_try] run item replace entity @s container.15 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_15
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_15] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.15
execute if entity @s[tag=rescue_try] run item replace entity @s container.15 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_15
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_15] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.15
execute if entity @s[tag=rescue_try] run item replace entity @s container.15 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_15
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_15] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.15
execute if entity @s[tag=rescue_try] run item replace entity @s container.15 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_15
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_15] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.15
execute if entity @s[tag=rescue_try] run item replace entity @s container.15 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_15
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_15] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.15
execute if entity @s[tag=rescue_try] run item replace entity @s container.15 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_15
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_15] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.15
execute if entity @s[tag=rescue_try] run item replace entity @s container.15 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_15
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_15] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.15
execute if entity @s[tag=rescue_try] run item replace entity @s container.15 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_15
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.15 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_15] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_15] run tag @s remove rescue_container_15

# container.16
execute if items entity @s container.16 * unless items entity @s container.16 minecraft:barrier run tag @s add rescue_container_16
execute if entity @s[tag=rescue_container_16] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.16
execute if entity @s[tag=rescue_try] run item replace entity @s container.16 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_16
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_16] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.16
execute if entity @s[tag=rescue_try] run item replace entity @s container.16 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_16
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_16] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.16
execute if entity @s[tag=rescue_try] run item replace entity @s container.16 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_16
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_16] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.16
execute if entity @s[tag=rescue_try] run item replace entity @s container.16 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_16
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_16] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.16
execute if entity @s[tag=rescue_try] run item replace entity @s container.16 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_16
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_16] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.16
execute if entity @s[tag=rescue_try] run item replace entity @s container.16 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_16
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_16] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.16
execute if entity @s[tag=rescue_try] run item replace entity @s container.16 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_16
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_16] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.16
execute if entity @s[tag=rescue_try] run item replace entity @s container.16 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_16
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_16] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.16
execute if entity @s[tag=rescue_try] run item replace entity @s container.16 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_16
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.16 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_16] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_16] run tag @s remove rescue_container_16

# container.17
execute if items entity @s container.17 * unless items entity @s container.17 minecraft:barrier run tag @s add rescue_container_17
execute if entity @s[tag=rescue_container_17] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.17
execute if entity @s[tag=rescue_try] run item replace entity @s container.17 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_17
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_17] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.17
execute if entity @s[tag=rescue_try] run item replace entity @s container.17 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_17
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_17] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.17
execute if entity @s[tag=rescue_try] run item replace entity @s container.17 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_17
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_17] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.17
execute if entity @s[tag=rescue_try] run item replace entity @s container.17 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_17
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_17] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.17
execute if entity @s[tag=rescue_try] run item replace entity @s container.17 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_17
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_17] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.17
execute if entity @s[tag=rescue_try] run item replace entity @s container.17 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_17
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_17] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.17
execute if entity @s[tag=rescue_try] run item replace entity @s container.17 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_17
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_17] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.17
execute if entity @s[tag=rescue_try] run item replace entity @s container.17 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_17
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_17] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.17
execute if entity @s[tag=rescue_try] run item replace entity @s container.17 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_17
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.17 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_17] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_17] run tag @s remove rescue_container_17

# container.18
execute if items entity @s container.18 * unless items entity @s container.18 minecraft:barrier run tag @s add rescue_container_18
execute if entity @s[tag=rescue_container_18] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.18
execute if entity @s[tag=rescue_try] run item replace entity @s container.18 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_18
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_18] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.18
execute if entity @s[tag=rescue_try] run item replace entity @s container.18 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_18
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_18] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.18
execute if entity @s[tag=rescue_try] run item replace entity @s container.18 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_18
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_18] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.18
execute if entity @s[tag=rescue_try] run item replace entity @s container.18 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_18
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_18] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.18
execute if entity @s[tag=rescue_try] run item replace entity @s container.18 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_18
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_18] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.18
execute if entity @s[tag=rescue_try] run item replace entity @s container.18 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_18
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_18] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.18
execute if entity @s[tag=rescue_try] run item replace entity @s container.18 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_18
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_18] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.18
execute if entity @s[tag=rescue_try] run item replace entity @s container.18 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_18
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_18] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.18
execute if entity @s[tag=rescue_try] run item replace entity @s container.18 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_18
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.18 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_18] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_18] run tag @s remove rescue_container_18

# container.19
execute if items entity @s container.19 * unless items entity @s container.19 minecraft:barrier run tag @s add rescue_container_19
execute if entity @s[tag=rescue_container_19] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.19
execute if entity @s[tag=rescue_try] run item replace entity @s container.19 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_19
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_19] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.19
execute if entity @s[tag=rescue_try] run item replace entity @s container.19 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_19
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_19] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.19
execute if entity @s[tag=rescue_try] run item replace entity @s container.19 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_19
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_19] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.19
execute if entity @s[tag=rescue_try] run item replace entity @s container.19 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_19
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_19] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.19
execute if entity @s[tag=rescue_try] run item replace entity @s container.19 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_19
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_19] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.19
execute if entity @s[tag=rescue_try] run item replace entity @s container.19 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_19
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_19] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.19
execute if entity @s[tag=rescue_try] run item replace entity @s container.19 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_19
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_19] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.19
execute if entity @s[tag=rescue_try] run item replace entity @s container.19 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_19
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_19] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.19
execute if entity @s[tag=rescue_try] run item replace entity @s container.19 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_19
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.19 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_19] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_19] run tag @s remove rescue_container_19

# container.20
execute if items entity @s container.20 * unless items entity @s container.20 minecraft:barrier run tag @s add rescue_container_20
execute if entity @s[tag=rescue_container_20] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.20
execute if entity @s[tag=rescue_try] run item replace entity @s container.20 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_20
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_20] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.20
execute if entity @s[tag=rescue_try] run item replace entity @s container.20 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_20
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_20] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.20
execute if entity @s[tag=rescue_try] run item replace entity @s container.20 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_20
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_20] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.20
execute if entity @s[tag=rescue_try] run item replace entity @s container.20 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_20
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_20] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.20
execute if entity @s[tag=rescue_try] run item replace entity @s container.20 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_20
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_20] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.20
execute if entity @s[tag=rescue_try] run item replace entity @s container.20 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_20
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_20] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.20
execute if entity @s[tag=rescue_try] run item replace entity @s container.20 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_20
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_20] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.20
execute if entity @s[tag=rescue_try] run item replace entity @s container.20 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_20
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_20] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.20
execute if entity @s[tag=rescue_try] run item replace entity @s container.20 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_20
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.20 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_20] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_20] run tag @s remove rescue_container_20

# container.21
execute if items entity @s container.21 * unless items entity @s container.21 minecraft:barrier run tag @s add rescue_container_21
execute if entity @s[tag=rescue_container_21] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.21
execute if entity @s[tag=rescue_try] run item replace entity @s container.21 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_21
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_21] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.21
execute if entity @s[tag=rescue_try] run item replace entity @s container.21 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_21
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_21] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.21
execute if entity @s[tag=rescue_try] run item replace entity @s container.21 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_21
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_21] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.21
execute if entity @s[tag=rescue_try] run item replace entity @s container.21 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_21
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_21] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.21
execute if entity @s[tag=rescue_try] run item replace entity @s container.21 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_21
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_21] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.21
execute if entity @s[tag=rescue_try] run item replace entity @s container.21 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_21
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_21] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.21
execute if entity @s[tag=rescue_try] run item replace entity @s container.21 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_21
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_21] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.21
execute if entity @s[tag=rescue_try] run item replace entity @s container.21 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_21
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_21] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.21
execute if entity @s[tag=rescue_try] run item replace entity @s container.21 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_21
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.21 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_21] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_21] run tag @s remove rescue_container_21

# container.22
execute if items entity @s container.22 * unless items entity @s container.22 minecraft:barrier run tag @s add rescue_container_22
execute if entity @s[tag=rescue_container_22] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.22
execute if entity @s[tag=rescue_try] run item replace entity @s container.22 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_22
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_22] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.22
execute if entity @s[tag=rescue_try] run item replace entity @s container.22 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_22
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_22] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.22
execute if entity @s[tag=rescue_try] run item replace entity @s container.22 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_22
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_22] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.22
execute if entity @s[tag=rescue_try] run item replace entity @s container.22 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_22
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_22] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.22
execute if entity @s[tag=rescue_try] run item replace entity @s container.22 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_22
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_22] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.22
execute if entity @s[tag=rescue_try] run item replace entity @s container.22 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_22
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_22] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.22
execute if entity @s[tag=rescue_try] run item replace entity @s container.22 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_22
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_22] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.22
execute if entity @s[tag=rescue_try] run item replace entity @s container.22 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_22
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_22] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.22
execute if entity @s[tag=rescue_try] run item replace entity @s container.22 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_22
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.22 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_22] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_22] run tag @s remove rescue_container_22

# container.23
execute if items entity @s container.23 * unless items entity @s container.23 minecraft:barrier run tag @s add rescue_container_23
execute if entity @s[tag=rescue_container_23] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.23
execute if entity @s[tag=rescue_try] run item replace entity @s container.23 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_23
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_23] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.23
execute if entity @s[tag=rescue_try] run item replace entity @s container.23 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_23
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_23] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.23
execute if entity @s[tag=rescue_try] run item replace entity @s container.23 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_23
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_23] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.23
execute if entity @s[tag=rescue_try] run item replace entity @s container.23 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_23
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_23] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.23
execute if entity @s[tag=rescue_try] run item replace entity @s container.23 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_23
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_23] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.23
execute if entity @s[tag=rescue_try] run item replace entity @s container.23 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_23
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_23] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.23
execute if entity @s[tag=rescue_try] run item replace entity @s container.23 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_23
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_23] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.23
execute if entity @s[tag=rescue_try] run item replace entity @s container.23 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_23
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_23] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.23
execute if entity @s[tag=rescue_try] run item replace entity @s container.23 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_23
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.23 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_23] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_23] run tag @s remove rescue_container_23

# container.24
execute if items entity @s container.24 * unless items entity @s container.24 minecraft:barrier run tag @s add rescue_container_24
execute if entity @s[tag=rescue_container_24] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.24
execute if entity @s[tag=rescue_try] run item replace entity @s container.24 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_24
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_24] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.24
execute if entity @s[tag=rescue_try] run item replace entity @s container.24 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_24
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_24] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.24
execute if entity @s[tag=rescue_try] run item replace entity @s container.24 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_24
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_24] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.24
execute if entity @s[tag=rescue_try] run item replace entity @s container.24 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_24
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_24] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.24
execute if entity @s[tag=rescue_try] run item replace entity @s container.24 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_24
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_24] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.24
execute if entity @s[tag=rescue_try] run item replace entity @s container.24 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_24
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_24] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.24
execute if entity @s[tag=rescue_try] run item replace entity @s container.24 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_24
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_24] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.24
execute if entity @s[tag=rescue_try] run item replace entity @s container.24 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_24
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_24] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.24
execute if entity @s[tag=rescue_try] run item replace entity @s container.24 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_24
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.24 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_24] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_24] run tag @s remove rescue_container_24

# container.25
execute if items entity @s container.25 * unless items entity @s container.25 minecraft:barrier run tag @s add rescue_container_25
execute if entity @s[tag=rescue_container_25] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.25
execute if entity @s[tag=rescue_try] run item replace entity @s container.25 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_25
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_25] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.25
execute if entity @s[tag=rescue_try] run item replace entity @s container.25 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_25
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_25] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.25
execute if entity @s[tag=rescue_try] run item replace entity @s container.25 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_25
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_25] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.25
execute if entity @s[tag=rescue_try] run item replace entity @s container.25 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_25
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_25] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.25
execute if entity @s[tag=rescue_try] run item replace entity @s container.25 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_25
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_25] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.25
execute if entity @s[tag=rescue_try] run item replace entity @s container.25 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_25
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_25] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.25
execute if entity @s[tag=rescue_try] run item replace entity @s container.25 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_25
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_25] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.25
execute if entity @s[tag=rescue_try] run item replace entity @s container.25 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_25
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_25] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.25
execute if entity @s[tag=rescue_try] run item replace entity @s container.25 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_25
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.25 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_25] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_25] run tag @s remove rescue_container_25

# container.26
execute if items entity @s container.26 * unless items entity @s container.26 minecraft:barrier run tag @s add rescue_container_26
execute if entity @s[tag=rescue_container_26] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.26
execute if entity @s[tag=rescue_try] run item replace entity @s container.26 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_26
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_26] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.26
execute if entity @s[tag=rescue_try] run item replace entity @s container.26 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_26
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_26] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.26
execute if entity @s[tag=rescue_try] run item replace entity @s container.26 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_26
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_26] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.26
execute if entity @s[tag=rescue_try] run item replace entity @s container.26 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_26
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_26] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.26
execute if entity @s[tag=rescue_try] run item replace entity @s container.26 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_26
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_26] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.26
execute if entity @s[tag=rescue_try] run item replace entity @s container.26 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_26
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_26] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.26
execute if entity @s[tag=rescue_try] run item replace entity @s container.26 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_26
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_26] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.26
execute if entity @s[tag=rescue_try] run item replace entity @s container.26 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_26
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_26] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.26
execute if entity @s[tag=rescue_try] run item replace entity @s container.26 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_26
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.26 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_26] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_26] run tag @s remove rescue_container_26

# container.27
execute if items entity @s container.27 * unless items entity @s container.27 minecraft:barrier run tag @s add rescue_container_27
execute if entity @s[tag=rescue_container_27] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.27
execute if entity @s[tag=rescue_try] run item replace entity @s container.27 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_27
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_27] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.27
execute if entity @s[tag=rescue_try] run item replace entity @s container.27 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_27
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_27] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.27
execute if entity @s[tag=rescue_try] run item replace entity @s container.27 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_27
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_27] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.27
execute if entity @s[tag=rescue_try] run item replace entity @s container.27 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_27
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_27] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.27
execute if entity @s[tag=rescue_try] run item replace entity @s container.27 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_27
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_27] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.27
execute if entity @s[tag=rescue_try] run item replace entity @s container.27 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_27
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_27] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.27
execute if entity @s[tag=rescue_try] run item replace entity @s container.27 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_27
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_27] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.27
execute if entity @s[tag=rescue_try] run item replace entity @s container.27 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_27
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_27] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.27
execute if entity @s[tag=rescue_try] run item replace entity @s container.27 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_27
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.27 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_27] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_27] run tag @s remove rescue_container_27

# container.28
execute if items entity @s container.28 * unless items entity @s container.28 minecraft:barrier run tag @s add rescue_container_28
execute if entity @s[tag=rescue_container_28] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.28
execute if entity @s[tag=rescue_try] run item replace entity @s container.28 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_28
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_28] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.28
execute if entity @s[tag=rescue_try] run item replace entity @s container.28 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_28
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_28] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.28
execute if entity @s[tag=rescue_try] run item replace entity @s container.28 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_28
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_28] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.28
execute if entity @s[tag=rescue_try] run item replace entity @s container.28 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_28
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_28] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.28
execute if entity @s[tag=rescue_try] run item replace entity @s container.28 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_28
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_28] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.28
execute if entity @s[tag=rescue_try] run item replace entity @s container.28 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_28
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_28] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.28
execute if entity @s[tag=rescue_try] run item replace entity @s container.28 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_28
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_28] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.28
execute if entity @s[tag=rescue_try] run item replace entity @s container.28 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_28
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_28] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.28
execute if entity @s[tag=rescue_try] run item replace entity @s container.28 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_28
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.28 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_28] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_28] run tag @s remove rescue_container_28

# container.29
execute if items entity @s container.29 * unless items entity @s container.29 minecraft:barrier run tag @s add rescue_container_29
execute if entity @s[tag=rescue_container_29] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.29
execute if entity @s[tag=rescue_try] run item replace entity @s container.29 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_29
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_29] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.29
execute if entity @s[tag=rescue_try] run item replace entity @s container.29 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_29
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_29] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.29
execute if entity @s[tag=rescue_try] run item replace entity @s container.29 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_29
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_29] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.29
execute if entity @s[tag=rescue_try] run item replace entity @s container.29 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_29
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_29] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.29
execute if entity @s[tag=rescue_try] run item replace entity @s container.29 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_29
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_29] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.29
execute if entity @s[tag=rescue_try] run item replace entity @s container.29 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_29
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_29] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.29
execute if entity @s[tag=rescue_try] run item replace entity @s container.29 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_29
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_29] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.29
execute if entity @s[tag=rescue_try] run item replace entity @s container.29 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_29
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_29] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.29
execute if entity @s[tag=rescue_try] run item replace entity @s container.29 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_29
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.29 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_29] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_29] run tag @s remove rescue_container_29

# container.30
execute if items entity @s container.30 * unless items entity @s container.30 minecraft:barrier run tag @s add rescue_container_30
execute if entity @s[tag=rescue_container_30] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.30
execute if entity @s[tag=rescue_try] run item replace entity @s container.30 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_30
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_30] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.30
execute if entity @s[tag=rescue_try] run item replace entity @s container.30 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_30
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_30] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.30
execute if entity @s[tag=rescue_try] run item replace entity @s container.30 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_30
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_30] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.30
execute if entity @s[tag=rescue_try] run item replace entity @s container.30 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_30
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_30] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.30
execute if entity @s[tag=rescue_try] run item replace entity @s container.30 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_30
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_30] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.30
execute if entity @s[tag=rescue_try] run item replace entity @s container.30 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_30
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_30] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.30
execute if entity @s[tag=rescue_try] run item replace entity @s container.30 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_30
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_30] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.30
execute if entity @s[tag=rescue_try] run item replace entity @s container.30 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_30
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_30] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.30
execute if entity @s[tag=rescue_try] run item replace entity @s container.30 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_30
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.30 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_30] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_30] run tag @s remove rescue_container_30

# container.31
execute if items entity @s container.31 * unless items entity @s container.31 minecraft:barrier run tag @s add rescue_container_31
execute if entity @s[tag=rescue_container_31] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.31
execute if entity @s[tag=rescue_try] run item replace entity @s container.31 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_31
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_31] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.31
execute if entity @s[tag=rescue_try] run item replace entity @s container.31 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_31
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_31] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.31
execute if entity @s[tag=rescue_try] run item replace entity @s container.31 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_31
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_31] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.31
execute if entity @s[tag=rescue_try] run item replace entity @s container.31 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_31
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_31] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.31
execute if entity @s[tag=rescue_try] run item replace entity @s container.31 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_31
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_31] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.31
execute if entity @s[tag=rescue_try] run item replace entity @s container.31 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_31
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_31] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.31
execute if entity @s[tag=rescue_try] run item replace entity @s container.31 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_31
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_31] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.31
execute if entity @s[tag=rescue_try] run item replace entity @s container.31 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_31
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_31] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.31
execute if entity @s[tag=rescue_try] run item replace entity @s container.31 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_31
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.31 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_31] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_31] run tag @s remove rescue_container_31

# container.32
execute if items entity @s container.32 * unless items entity @s container.32 minecraft:barrier run tag @s add rescue_container_32
execute if entity @s[tag=rescue_container_32] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.32
execute if entity @s[tag=rescue_try] run item replace entity @s container.32 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_32
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_32] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.32
execute if entity @s[tag=rescue_try] run item replace entity @s container.32 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_32
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_32] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.32
execute if entity @s[tag=rescue_try] run item replace entity @s container.32 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_32
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_32] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.32
execute if entity @s[tag=rescue_try] run item replace entity @s container.32 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_32
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_32] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.32
execute if entity @s[tag=rescue_try] run item replace entity @s container.32 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_32
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_32] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.32
execute if entity @s[tag=rescue_try] run item replace entity @s container.32 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_32
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_32] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.32
execute if entity @s[tag=rescue_try] run item replace entity @s container.32 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_32
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_32] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.32
execute if entity @s[tag=rescue_try] run item replace entity @s container.32 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_32
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_32] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.32
execute if entity @s[tag=rescue_try] run item replace entity @s container.32 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_32
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.32 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_32] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_32] run tag @s remove rescue_container_32

# container.33
execute if items entity @s container.33 * unless items entity @s container.33 minecraft:barrier run tag @s add rescue_container_33
execute if entity @s[tag=rescue_container_33] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.33
execute if entity @s[tag=rescue_try] run item replace entity @s container.33 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_33
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_33] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.33
execute if entity @s[tag=rescue_try] run item replace entity @s container.33 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_33
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_33] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.33
execute if entity @s[tag=rescue_try] run item replace entity @s container.33 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_33
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_33] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.33
execute if entity @s[tag=rescue_try] run item replace entity @s container.33 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_33
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_33] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.33
execute if entity @s[tag=rescue_try] run item replace entity @s container.33 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_33
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_33] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.33
execute if entity @s[tag=rescue_try] run item replace entity @s container.33 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_33
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_33] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.33
execute if entity @s[tag=rescue_try] run item replace entity @s container.33 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_33
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_33] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.33
execute if entity @s[tag=rescue_try] run item replace entity @s container.33 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_33
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_33] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.33
execute if entity @s[tag=rescue_try] run item replace entity @s container.33 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_33
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.33 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_33] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_33] run tag @s remove rescue_container_33

# container.34
execute if items entity @s container.34 * unless items entity @s container.34 minecraft:barrier run tag @s add rescue_container_34
execute if entity @s[tag=rescue_container_34] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.34
execute if entity @s[tag=rescue_try] run item replace entity @s container.34 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_34
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_34] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.34
execute if entity @s[tag=rescue_try] run item replace entity @s container.34 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_34
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_34] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.34
execute if entity @s[tag=rescue_try] run item replace entity @s container.34 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_34
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_34] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.34
execute if entity @s[tag=rescue_try] run item replace entity @s container.34 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_34
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_34] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.34
execute if entity @s[tag=rescue_try] run item replace entity @s container.34 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_34
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_34] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.34
execute if entity @s[tag=rescue_try] run item replace entity @s container.34 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_34
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_34] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.34
execute if entity @s[tag=rescue_try] run item replace entity @s container.34 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_34
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_34] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.34
execute if entity @s[tag=rescue_try] run item replace entity @s container.34 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_34
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_34] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.34
execute if entity @s[tag=rescue_try] run item replace entity @s container.34 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_34
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.34 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_34] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_34] run tag @s remove rescue_container_34

# container.35
execute if items entity @s container.35 * unless items entity @s container.35 minecraft:barrier run tag @s add rescue_container_35
execute if entity @s[tag=rescue_container_35] unless items entity @s hotbar.0 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.0 from entity @s container.35
execute if entity @s[tag=rescue_try] run item replace entity @s container.35 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_35
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_35] unless items entity @s hotbar.1 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.1 from entity @s container.35
execute if entity @s[tag=rescue_try] run item replace entity @s container.35 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_35
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_35] unless items entity @s hotbar.2 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.2 from entity @s container.35
execute if entity @s[tag=rescue_try] run item replace entity @s container.35 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_35
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_35] unless items entity @s hotbar.3 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.3 from entity @s container.35
execute if entity @s[tag=rescue_try] run item replace entity @s container.35 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_35
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_35] unless items entity @s hotbar.4 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.4 from entity @s container.35
execute if entity @s[tag=rescue_try] run item replace entity @s container.35 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_35
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_35] unless items entity @s hotbar.5 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.5 from entity @s container.35
execute if entity @s[tag=rescue_try] run item replace entity @s container.35 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_35
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_35] unless items entity @s hotbar.6 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.6 from entity @s container.35
execute if entity @s[tag=rescue_try] run item replace entity @s container.35 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_35
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_35] unless items entity @s hotbar.7 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.7 from entity @s container.35
execute if entity @s[tag=rescue_try] run item replace entity @s container.35 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_35
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
execute if entity @s[tag=rescue_container_35] unless items entity @s hotbar.8 * run tag @s add rescue_try
execute if entity @s[tag=rescue_try] run item replace entity @s hotbar.8 from entity @s container.35
execute if entity @s[tag=rescue_try] run item replace entity @s container.35 with minecraft:barrier[minecraft:custom_name={text:"✖",color:"red",italic:false}]
execute if entity @s[tag=rescue_try] run tag @s remove rescue_container_35
execute if entity @s[tag=rescue_try] run tag @s remove rescue_try
# container.35 未能回收（快捷栏全满）：保留物品，标记下轮重试
execute if entity @s[tag=rescue_container_35] run tag @s add bplock_pending
execute if entity @s[tag=rescue_container_35] run tag @s remove rescue_container_35
