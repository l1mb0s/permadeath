data modify storage permadeath:temp waypoint_id set from entity @s data.id
execute on target run function permadeath:blocks/waypoint/target with entity @n[type=interaction,tag=waypoint] data
data remove entity @s interaction

