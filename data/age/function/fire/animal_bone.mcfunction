# 击杀动物（猪/牛/羊/马/驴/骡）掉一根骨头
advancement revoke @s only age:fire/animal_bone
loot give @s loot age:bone
tellraw @s ["",{"text":"🦴 ","color":"gold"},{"text":"从猎物身上取下一根骨头","color":"#aaddaa"}]
