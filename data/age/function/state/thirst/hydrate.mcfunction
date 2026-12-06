
execute if predicate age:weather/is_raining if predicate age:open_air run scoreboard players add @s hydrate_timer 1
execute if block ~ ~1 ~ water run scoreboard players add @s hydrate_timer 4
execute if score @s hydrate_timer matches 320.. run scoreboard players add @s thirst 1
execute if score @s hydrate_timer matches 320.. run scoreboard players set @s hydrate_timer 0
