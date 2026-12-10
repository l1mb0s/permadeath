$data modify storage permadeath:temp compute.level_xp set from storage permadeath:waypoints index.$(id)
$execute unless predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:waypoints",path:"index.$(id).xp"},test:{min:"permadeath:level_xp"}} run return fail
function permadeath:blocks/waypoint/level_up with entity @s data
function permadeath:blocks/waypoint/update_level with entity @s data