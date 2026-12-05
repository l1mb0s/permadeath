$data modify storage permadeath:temp tp.x set from storage permadeath:waypoints index.$(linked_with).Pos[0]
$data modify storage permadeath:temp tp.y set from storage permadeath:waypoints index.$(linked_with).Pos[1]
$data modify storage permadeath:temp tp.z set from storage permadeath:waypoints index.$(linked_with).Pos[2]
$data modify storage permadeath:temp tp.dimension set from storage permadeath:waypoints index.$(linked_with).dimension

$data modify storage permadeath:temp tp.dx set compute default float {type:"sub",left:{type:"storage",storage:"permadeath:temp",path:"tp.x"},right:{type:"storage",storage:"permadeath:waypoints",path:"index.$(id).Pos[0]"}}
$data modify storage permadeath:temp tp.dy set compute default float {type:"sub",left:{type:"storage",storage:"permadeath:temp",path:"tp.y"},right:{type:"storage",storage:"permadeath:waypoints",path:"index.$(id).Pos[1]"}}
$data modify storage permadeath:temp tp.dz set compute default float {type:"sub",left:{type:"storage",storage:"permadeath:temp",path:"tp.z"},right:{type:"storage",storage:"permadeath:waypoints",path:"index.$(id).Pos[2]"}}