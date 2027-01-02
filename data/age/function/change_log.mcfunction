# ===== 更新日志（游戏内入口：菜单 → 更新日志 [@s]）=====
# @VERSION@ 由 pack.py 在打包时替换为 defines.yml 的版本号

tellraw @s {text:"========== 更新日志 ==========",color:"gold"}
tellraw @s [{text:"当前版本：",color:"gray"},{text:"Age @VERSION@",color:"yellow"}]
tellraw @s {text:"",color:"white"}

tellraw @s [{text:"[旧石器科技树]",color:"gold","bold":true},{text:"新增 7 个科技节点（进度自动达成 + tellraw 提示 + 时代惩罚减免）：",color:"white"}]
tellraw @s {text:"  · 火线：火的利用（点燃黏土炉或篝火）→ 保存火种（600 秒火把）→ 击石取火（1 耐久燧石打火石）",color:"gray"}
tellraw @s {text:"  · 木骨：木矛（伤害 5.5，攻击距离 +0.8）、骨针（一次性缝制皮甲/草裙，猎物掉骨）、装柄四器",color:"gray"}
tellraw @s {text:"  · 陶：陶之萌芽（泥偶入炉烧成陶偶）",color:"gray"}
tellraw @s {text:"  · 火种：手持线潜行靠近火源取得；炉=黏土炉（右键生食 5 秒熟、20 秒糊），篝=篝火（原版 30 秒烹饪）",color:"gray"}
tellraw @s {text:"  · 惩罚减免：恐火/易碎减半、击石去恐火、木矛消羸弱、装柄降挖掘疲劳",color:"gray"}
tellraw @s {text:"",color:"white"}

tellraw @s [{text:"[旧石器内容]",color:"gold","bold":true},{text:"主线与挑战扩充：",color:"white"}]
tellraw @s {text:"  · 主线新章：削木为碟 → 沙里淘金 → 饮泽（木碟、筛子与饮水）",color:"gray"}
tellraw @s {text:"  · 主线新章：除秽（僵尸、蜘蛛、苦力怕 各击杀一只）",color:"gray"}
tellraw @s {text:"  · 新挑战：连珠（筛淘十连击）、行者无疆（冷/热/湿群系）、徒手搏僵、四器俱全",color:"gray"}
tellraw @s {text:"",color:"white"}

tellraw @s [{text:"[性能]",color:"gold","bold":true},{text:"重构高频循环的执行节奏，命令负担大幅下降：",color:"white"}]
tellraw @s {text:"  · 配方锁定改为每 4 tick 扫描一次（由每 tick 1,400+ 条命令降至 1/4）",color:"gray"}
tellraw @s {text:"  · 容器半径锁定改为每 10 tick 判定一次",color:"gray"}
tellraw @s {text:"  · 背包锁定、屏障回收、红石清理、状态效果刷新统一挂节流门控",color:"gray"}
tellraw @s {text:"  · 方块热源/冷源检测改为每 10 tick 重扫一次并缓存，体温结算手感不变",color:"gray"}
tellraw @s {text:"",color:"white"}

tellraw @s [{text:"[任务系统]",color:"gold","bold":true},{text:"重写随机委托的判定方式，改为记录接取时的基线、按增量结算：",color:"white"}]
tellraw @s {text:"  · 修复老玩家接任务瞬间完成、种子任务靠种地即可通过的问题",color:"gray"}
tellraw @s {text:"  · 修复抽签范围越界（抽到 57 时整分钟无任务、Boss 栏停留旧内容）",color:"gray"}
tellraw @s {text:"  · 队伍任务改为统计接取后各成员的增量",color:"gray"}
tellraw @s {text:"",color:"white"}

tellraw @s [{text:"[物品与背包]",color:"gold","bold":true}]
tellraw @s {text:"  · 误放进禁用槽位的物品不再被吞：优先退回空快捷栏，快捷栏满则暂存原槽并延后回填屏障",color:"gray"}
tellraw @s {text:"  · 修复副手/保留槽内的屏障无法被清除的问题",color:"gray"}
tellraw @s {text:"",color:"white"}

tellraw @s [{text:"[温度系统]",color:"gold","bold":true}]
tellraw @s {text:"  · 修复药水降温三段阈值判定恒不生效的问题",color:"gray"}
tellraw @s {text:"  · 修复温度抗性（金胡萝卜等）不生效的问题",color:"gray"}
tellraw @s {text:"  · 修复蒸汽时代-II 晋升后残留的旧标签",color:"gray"}
tellraw @s {text:"",color:"white"}

tellraw @s [{text:"[新增]",color:"gold","bold":true}]
tellraw @s {text:"  · 通用槽位交换函数 age:inventory/swap 与带白名单的 swap_allow（面向后续饰品等受限槽位）",color:"gray"}
tellraw @s {text:"",color:"white"}

tellraw @s [{text:"[说明]",color:"aqua","bold":true},{text:" 冒险者可通过菜单查看「游戏规则」了解各系统玩法。",color:"white"}]
