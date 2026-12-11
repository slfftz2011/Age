```bat
.venv\Scripts\python.exe python\data\age\inventory\main.py -l container.9-35 -o data\age\function\bplock\old_stone_age.mcfunction
.venv\Scripts\python.exe python\assets\age\item_models\main.py -n age --handheld-dir handheld --generated-dir generated --no-items
.venv\Scripts\python.exe python\assets\age\item_models\main.py -n age --handheld-dir handheld --generated-dir generated --force --exclude 'slingshot*'
.venv\Scripts\python.exe pack.py --resource --version online
    
.venv\Scripts\python.exe python\data\age\recipe\recipe_blgen.py -r python\data\age\recipe\recipes.json -f python\data\age\recipe -w data\age\tags\item\allow\old_stone_age.json -b  python\data\age\recipe\extra_bl.json -ew python\data\age\recipe\extra_wl.json -o  python\data\age\recipe\allow_recipes.json -g -ob data\age\function\recipe_take\old_stone_age.mcfunction
```