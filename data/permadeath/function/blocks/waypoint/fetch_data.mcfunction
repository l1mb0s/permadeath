data merge storage permadeath:temp {waypoint_data:{text:[]}}
$data modify storage permadeath:temp waypoint_data.text append from storage permadeath:waypoints index.$(id).waypoint_name
data modify storage permadeath:temp waypoint_data.text append value "\nVinculado a: "
$execute if predicate {type:"int_value_check",value:$(linked_with),test:-1} run data modify storage permadeath:temp waypoint_data.text append value "nadie"
$execute unless predicate {type:"int_value_check",value:$(linked_with),test:-1} run data modify storage permadeath:temp waypoint_data.text append from storage permadeath:waypoints index.$(linked_with).waypoint_name

$data modify storage permadeath:temp waypoint_data.level set from storage permadeath:waypoints index.$(id).level
$data modify storage permadeath:temp waypoint_data.xp set from storage permadeath:waypoints index.$(id).xp
$data modify storage permadeath:temp compute.level_xp set from storage permadeath:waypoints index.$(id)
$data modify storage permadeath:temp compute.eye_chance.level set from storage permadeath:waypoints index.$(id).level
data modify storage permadeath:temp waypoint_data.max_xp set compute default integer permadeath:level_xp
data modify storage permadeath:temp waypoint_data.eye set compute default float {type:"mul",inputs:[100,"permadeath:waypoint_eye_chance"]}
execute store result storage permadeath:temp waypoint_data.eye int 1 run data get storage permadeath:temp waypoint_data.eye 1.001
$data modify storage permadeath:temp compute.level_range.level set from storage permadeath:waypoints index.$(id).level
data modify storage permadeath:temp waypoint_data.range set compute default integer permadeath:level_range
function permadeath:blocks/waypoint/fetch_data2 with storage permadeath:temp waypoint_data