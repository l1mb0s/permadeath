$execute unless data storage permadeath:waypoints index.$(id) run return fail
$data modify storage permadeath:temp label set from storage permadeath:waypoints index.$(id)
$data modify storage permadeath:temp compute.level_xp set from storage permadeath:waypoints index.$(id)
data modify storage permadeath:temp label.max_xp set compute entity @s integer permadeath:level_xp
function permadeath:blocks/waypoint/set_label2 with storage permadeath:temp label