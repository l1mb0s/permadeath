particle minecraft:smoke ~ ~ ~ .1 .1 .1 0 3 force
$execute if predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:waypoints",path:"index.$(id).linked_with"},test:-1} run return 1
particle minecraft:witch ~ ~ ~ 0.1 0.1 0.1 0 1 force
execute as @s[tag=teleporting] run particle minecraft:witch ~ ~.25 ~ 0.05 0.1 0.05 0.1 5 force