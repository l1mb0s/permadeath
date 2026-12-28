#WAYPOINT
execute as @s[type=interaction,tag=waypoint] run function permadeath:blocks/waypoint/tick with entity @s data
execute as @s[type=armor_stand,tag=waypoint] run function permadeath:blocks/waypoint/tick {id:-1}

#SPAWNER PORTABLE
execute as @s[type=armor_stand,tag=portable_spawner] run function permadeath:blocks/portable_spawner/tick