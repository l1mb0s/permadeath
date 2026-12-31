execute if score @s fishing_rod matches 0 run return fail

scoreboard players set @s fishing_rod 0
execute as @e[type=fishing_bobber,distance=..34,tag=!lava_rod_bobber,sort=arbitrary] run function permadeath:misc/lava_rod/on_fished