$execute store result storage permadeath:temp min_range int 1 run function permadeath:blocks/waypoint/get_min_range {id:$(id),linked_with:$(linked_with)}

$data modify storage permadeath:temp compute.distance.posA set from storage permadeath:waypoints index.$(id).Pos
$data modify storage permadeath:temp compute.distance.posB set from storage permadeath:waypoints index.$(linked_with).Pos