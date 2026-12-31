tag @s add lava_rod_marker
ride @s mount @n[type=fishing_bobber,tag=lava_rod_bobber]
execute on vehicle on origin run data modify entity @n[type=marker,tag=lava_rod_marker] data.player_uuid set from entity @s UUID
data modify entity @s data.timer set value 0