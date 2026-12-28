# as el meteoro, at @s, cada tick
scoreboard players add @s meteor_age 1
execute if score @s meteor_age matches 150.. run return run kill @s
particle minecraft:flame ~ ~ ~ 0.7 0.7 0.7 0.02 12 force
particle minecraft:large_smoke ~ ~ ~ 0.6 0.6 0.6 0.01 5 force
execute unless block ^ ^ ^3.5 #permadeath:meteor_passable run return run function permadeath:meteors/impact
tp @s ^ ^ ^2
