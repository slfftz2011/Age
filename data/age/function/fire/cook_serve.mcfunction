# 按标记类型在炉的位置掉出熟食
execute if entity @s[tag=cook_pork] run summon item ~ ~ ~ {Item:{id:"minecraft:cooked_porkchop",count:1b},Tags:["oven_cooked"]}
execute if entity @s[tag=cook_beef] run summon item ~ ~ ~ {Item:{id:"minecraft:cooked_beef",count:1b},Tags:["oven_cooked"]}
execute if entity @s[tag=cook_mutton] run summon item ~ ~ ~ {Item:{id:"minecraft:cooked_mutton",count:1b},Tags:["oven_cooked"]}
execute if entity @s[tag=cook_chicken] run summon item ~ ~ ~ {Item:{id:"minecraft:cooked_chicken",count:1b},Tags:["oven_cooked"]}
execute if entity @s[tag=cook_rabbit] run summon item ~ ~ ~ {Item:{id:"minecraft:cooked_rabbit",count:1b},Tags:["oven_cooked"]}
execute if entity @s[tag=cook_cod] run summon item ~ ~ ~ {Item:{id:"minecraft:cooked_cod",count:1b},Tags:["oven_cooked"]}
execute if entity @s[tag=cook_salmon] run summon item ~ ~ ~ {Item:{id:"minecraft:cooked_salmon",count:1b},Tags:["oven_cooked"]}
execute if entity @s[tag=cook_potato] run summon item ~ ~ ~ {Item:{id:"minecraft:baked_potato",count:1b},Tags:["oven_cooked"]}
execute if entity @s[tag=cook_kelp] run summon item ~ ~ ~ {Item:{id:"minecraft:dried_kelp",count:1b},Tags:["oven_cooked"]}
