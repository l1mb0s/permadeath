$execute if predicate {type:"int_value_check",test:$(hand),value:1} on target run function permadeath:blocks/waypoint/rename_mainhand
$execute if predicate {type:"int_value_check",test:$(hand),value:0} on target run function permadeath:blocks/waypoint/rename_offhand

data modify entity @s data.waypoint_name set from storage permadeath:temp item_name
$data modify storage permadeath:waypoints index.$(id).waypoint_name set from storage permadeath:temp item_name

function permadeath:blocks/waypoint/set_label with entity @s data
playsound minecraft:entity.illusioner.cast_spell block @a ~ ~ ~ 1 1.1