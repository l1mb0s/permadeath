execute as @n[type=interaction,tag=waypoint] if entity @s[tag=teleporting] run return fail

$swing @s $(hand)

$execute store result storage permadeath:temp success int 1 as @n[type=interaction,tag=waypoint] run function permadeath:blocks/waypoint/attempt_activation {id:$(id)}
execute if predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:temp",path:"success"},test:0} at @s run return run playsound enchant.thorns.hit player @a ~ ~ ~ 1 1

data modify storage permadeath:temp compute.eye_chance.level set from entity @n[type=interaction,tag=waypoint] data.level
$execute if predicate {type:"random_chance",chance:"permadeath:waypoint_eye_chance"} run item modify entity @s[gamemode=!creative] weapon.$(hand) {type:"set_count",count:-1,add:true}