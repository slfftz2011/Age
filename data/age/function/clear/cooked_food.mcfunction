execute store result score @s fire_tmp run clear @s #age:cooked_food 0
execute if score @s fire_tmp matches 1.. run clear @s #age:cooked_food
execute if score @s fire_tmp matches 1.. run tellraw @s {text:"茹毛饮血：你还没学会用火，吃不了熟食",color:"red"}
