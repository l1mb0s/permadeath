$data modify storage permadeath:waypoints index.$(linked_with).linked_with set value -1
$data modify storage permadeath:waypoints index.$(id).linked_with set value -1

$execute as @n[type=interaction,nbt={data:{id:$(linked_with)}},tag=teleporting] at @s run function permadeath:blocks/waypoint/cancel_teleport