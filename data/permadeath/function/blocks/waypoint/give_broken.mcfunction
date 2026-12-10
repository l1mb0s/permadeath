loot replace entity @s container.0 loot permadeath:blocks/waypoint
data modify entity @s Item.components."minecraft:entity_data".data set from entity @n[type=interaction,tag=waypoint] data
data modify entity @s Item.components."minecraft:item_name" set from entity @n[type=interaction,tag=waypoint] data.waypoint_name