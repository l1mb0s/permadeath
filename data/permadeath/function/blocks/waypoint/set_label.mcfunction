$execute unless data storage permadeath:waypoints index.$(id) run return fail
$data modify storage permadeath:temp label set from storage permadeath:waypoints index.$(id)
function permadeath:blocks/waypoint/set_label2 with storage permadeath:temp label