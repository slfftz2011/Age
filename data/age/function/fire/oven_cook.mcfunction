# 由 item_used_on_block 触发：识别主手生食并开烤
advancement revoke @s only age:fire/oven_cook
execute if items entity @s weapon.mainhand minecraft:porkchop run function age:fire/cook_start {raw:"minecraft:porkchop",type:"pork"}
execute if items entity @s weapon.mainhand minecraft:beef run function age:fire/cook_start {raw:"minecraft:beef",type:"beef"}
execute if items entity @s weapon.mainhand minecraft:mutton run function age:fire/cook_start {raw:"minecraft:mutton",type:"mutton"}
execute if items entity @s weapon.mainhand minecraft:chicken run function age:fire/cook_start {raw:"minecraft:chicken",type:"chicken"}
execute if items entity @s weapon.mainhand minecraft:rabbit run function age:fire/cook_start {raw:"minecraft:rabbit",type:"rabbit"}
execute if items entity @s weapon.mainhand minecraft:cod run function age:fire/cook_start {raw:"minecraft:cod",type:"cod"}
execute if items entity @s weapon.mainhand minecraft:salmon run function age:fire/cook_start {raw:"minecraft:salmon",type:"salmon"}
execute if items entity @s weapon.mainhand minecraft:potato run function age:fire/cook_start {raw:"minecraft:potato",type:"potato"}
execute if items entity @s weapon.mainhand minecraft:kelp run function age:fire/cook_start {raw:"minecraft:kelp",type:"kelp"}
