```bat
.venv\Scripts\python.exe python\data\age\inventory\main.py -l container.9-35 -o data\age\function\bplock\old_stone_age.mcfunction
.venv\Scripts\python.exe python\assets\age\item_models\main.py -n age --handheld-dir handheld --generated-dir generated --no-items
.venv\Scripts\python.exe python\assets\age\item_models\main.py -n age --handheld-dir handheld --generated-dir generated --force --exclude 'slingshot*'
.venv\Scripts\python.exe pack.py --resource --version online
```