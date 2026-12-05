execute if entity @s[scores={cooldown.waypoint=0..}] run return fail
scoreboard players set @s cooldown.waypoint 10
$swing @s $(hand)

$execute store result storage permadeath:temp success int 1 as @n[type=interaction,tag=waypoint] run function permadeath:blocks/waypoint/attempt_activation {id:$(id)}
execute if predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:temp",path:"success"},test:0} at @s run return run playsound enchant.thorns.hit player @a ~ ~ ~ 1 1

$item modify entity @s weapon.$(hand) {type:"set_count",count:-1,add:true}