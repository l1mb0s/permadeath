execute as @s[tag=!converted] run return run function permadeath:blocks/waypoint/create

#si se rompio el bloque romper
execute unless block ~ ~ ~ minecraft:quartz_slab[type=bottom] run return run function permadeath:blocks/waypoint/broken

#logica
scoreboard players remove @s cooldown.waypoint 1
function permadeath:particles/waypoint_tick with entity @s data

execute if data entity @s interaction run function permadeath:blocks/waypoint/on_interaction with entity @s interaction

execute if entity @s[tag=!teleporting] run return 1
execute if score @s cooldown.waypoint matches 1.. run return 1
$function permadeath:blocks/waypoint/get_coords with storage permadeath:waypoints index.$(id)
data modify storage permadeath:temp tp.id set from entity @s data.id
function permadeath:blocks/waypoint/teleport with storage permadeath:temp tp