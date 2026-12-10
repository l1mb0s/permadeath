$data modify storage permadeath:waypoints index merge value {$(id):{id:$(id),linked_with:-1,waypoint_name:"Waypoint #$(id)"}}
$execute if data entity @s data.waypoint_name run data modify storage permadeath:waypoints index.$(id).waypoint_name set from entity @s data.waypoint_name
$data modify storage permadeath:waypoints index.$(id).level set from entity @s data.level
$data modify storage permadeath:waypoints index.$(id).xp set from entity @s data.xp
$data modify storage permadeath:waypoints index.$(id).Pos set from entity @s Pos

$execute at @s if dimension minecraft:overworld run data modify storage permadeath:waypoints index.$(id).dimension set value "minecraft:overworld"
$execute at @s if dimension minecraft:the_nether run data modify storage permadeath:waypoints index.$(id).dimension set value "minecraft:the_nether"
$execute at @s if dimension minecraft:the_end run data modify storage permadeath:waypoints index.$(id).dimension set value "minecraft:the_end"

$data modify entity @s data.waypoint_name set from storage permadeath:waypoints index.$(id).waypoint_name