execute unless entity @n[type=text_display,tag=waypoint_label,distance=..1] run summon text_display ~ ~0.85 ~ {Tags:["waypoint","waypoint_label"],billboard:"center",background:0,brightness:{sky:15,block:15}}
data modify storage permadeath:temp text set value []
$data modify storage permadeath:temp text append from storage permadeath:waypoints index.$(id).waypoint_name
data modify storage permadeath:temp text append value "\n"
$execute if predicate {type:"int_value_check",value:$(linked_with),test:-1} run data modify storage permadeath:temp text append value {text:"Sin vincular",color:"gray"}
$execute unless predicate {type:"int_value_check",value:$(linked_with),test:-1} run data modify storage permadeath:temp text append value {text:"-> ",color:"gray"}
$execute unless predicate {type:"int_value_check",value:$(linked_with),test:-1} run data modify storage permadeath:temp text append from storage permadeath:waypoints index.$(linked_with).waypoint_name
$data modify storage permadeath:temp text append value {text:"\nNivel $(level)",color:"gray"}
$data modify storage permadeath:temp text append value {text:"\n$(xp)/$(max_xp) xp",color:"gray"}
data modify entity @n[type=text_display,tag=waypoint_label,distance=..1] text set from storage permadeath:temp text