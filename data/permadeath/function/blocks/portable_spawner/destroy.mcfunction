kill @e[type=experience_orb,distance=...5]
loot spawn ~ ~ ~ loot permadeath:blocks/portable_spawner
data remove entity @s data.x
data remove entity @s data.y
data remove entity @s data.z
data modify entity @s data.Delay set value 400s
data modify entity @n[type=item] Item.components."minecraft:entity_data".data set from entity @s data
execute align y run tp @n[type=item] ~ ~.5 ~
kill @s
