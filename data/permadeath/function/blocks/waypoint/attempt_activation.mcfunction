$execute if predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:waypoints",path:"index.$(id).linked_with"},test:-1} run return fail

scoreboard players set @s cooldown.waypoint 60
playsound block.portal.trigger block @a ~ ~ ~ 0.5 1.2
tag @s add teleporting
return 1