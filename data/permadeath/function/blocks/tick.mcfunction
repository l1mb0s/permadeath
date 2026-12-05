#WAYPOINT
execute as @s[type=interaction,tag=waypoint] run function permadeath:blocks/waypoint/tick with entity @s data
execute as @s[type=armor_stand,tag=waypoint] run function permadeath:blocks/waypoint/tick {id:-1}
