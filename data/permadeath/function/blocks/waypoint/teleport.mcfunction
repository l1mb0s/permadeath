tag @s remove teleporting
$execute positioned ~ ~.5 ~ as @e[tag=!waypoint,distance=..0.71] at @s in $(dimension) positioned $(x) $(y) $(z) run tp @s ~ ~.5 ~ 
$execute in $(dimension) positioned $(x) $(y) $(z) run playsound minecraft:block.portal.travel block @a ~ ~ ~ 0.5 1.2
$data modify storage permadeath:waypoints index.$(id).xp set compute default integer {type:"add",inputs:[1,{type:"storage",storage:"permadeath:waypoints",path:"index.$(id).xp"}]}
$data modify entity @s data.xp set from storage permadeath:waypoints index.$(id).xp
function permadeath:blocks/waypoint/update_level with entity @s data