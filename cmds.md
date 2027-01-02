```bat
.venv\Scripts\python.exe python\data\age\inventory\main.py -l container.9-35 -o data\age\function\bplock\old_stone_age.mcfunction
.venv\Scripts\python.exe python\assets\age\item_models\main.py -n age --handheld-dir handheld --generated-dir generated --no-items
.venv\Scripts\python.exe python\assets\age\item_models\main.py -n age --handheld-dir handheld --generated-dir generated --force --exclude 'slingshot*'
.venv\Scripts\python.exe pack.py --resource --version online
    
.venv\Scripts\python.exe python\data\age\recipe\recipe_blgen.py -r python\data\age\recipe\recipes.json -f python\data\age\recipe -w data\age\tags\item\allow\old_stone_age.json -b  python\data\age\recipe\extra_bl.json -ew python\data\age\recipe\extra_wl.json -o  python\data\age\recipe\allow_recipes.json -g -ob data\age\function\recipe_take\old_stone_age.mcfunction
```
```mcfunction
# 槽位交换（通用宏函数，from 为空时无操作；to 为空=移动，非空=互换）
execute as @a at @s run function age:inventory/swap {from:"container.9",to:"hotbar.0"}
# 带白名单的槽位交换（allow 可为物品ID或 #标签，未命中则留在原槽）
execute as @a at @s run function age:inventory/swap_allow {from:"hotbar.0",to:"armor.head",allow:"#age:accessory"}
```
