tag @s remove teleporting
$execute positioned ~ ~.5 ~ as @e[tag=!waypoint,distance=..0.71] at @s in $(dimension) positioned $(x) $(y) $(z) run tp @s ~ ~.5 ~ 
$execute in $(dimension) positioned $(x) $(y) $(z) run playsound minecraft:block.portal.travel block @a ~ ~ ~ 0.5 1.2