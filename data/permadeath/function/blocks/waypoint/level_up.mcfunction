$data modify storage permadeath:waypoints index.$(id).level set compute default integer {type:"add",inputs:[1,{type:"storage",storage:"permadeath:waypoints",path:"index.$(id).level"}]}

$data modify entity @s data.level set from storage permadeath:waypoints index.$(id).level
$data modify entity @s data.xp set from storage permadeath:waypoints index.$(id).xp

function permadeath:blocks/waypoint/firework