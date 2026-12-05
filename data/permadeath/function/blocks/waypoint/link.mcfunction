$execute unless predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:waypoints",path:"index.$(a).linked_with"},test:-1} run function permadeath:blocks/waypoint/unlink with storage permadeath:waypoints index.$(a)
$execute unless predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:waypoints",path:"index.$(b).linked_with"},test:-1} run function permadeath:blocks/waypoint/unlink with storage permadeath:waypoints index.$(b)

$data modify storage permadeath:waypoints index.$(a).linked_with set value $(b)
$data modify storage permadeath:waypoints index.$(b).linked_with set value $(a)