$execute store result storage permadeath:temp min_lvl int 1 run function permadeath:blocks/waypoint/get_min_level {id:$(id),linked_with:$(linked_with)}
execute if predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:temp",path:"min_lvl"},test:{min:11}} run return 1

$data modify storage permadeath:temp dimensions.a set from storage permadeath:waypoints index.$(id).dimension
$data modify storage permadeath:temp dimensions.b set from storage permadeath:waypoints index.$(linked_with).dimension

return run function permadeath:blocks/waypoint/check_dimensions2 with storage permadeath:temp dimensions