execute if block ~ ~ ~ minecraft:quartz_slab[type=double] run loot spawn ~ ~ ~ loot permadeath:blocks/waypoint
loot replace entity @e[type=item,sort=nearest,limit=1,distance=..1.5,nbt={Item:{id:"minecraft:quartz_slab"}}] container.0 loot permadeath:blocks/waypoint
execute align xyz run kill @e[type=block_display,tag=waypoint,limit=3,sort=nearest]
particle minecraft:witch ~ ~.25 ~ 0.3 0.1 0.3 3 45

function permadeath:blocks/waypoint/remove_from_storage with entity @s data

kill @n[type=text_display,tag=waypoint_label,distance=..1]
kill @s