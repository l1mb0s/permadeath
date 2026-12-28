
$execute if predicate {type:"int_value_check",test:$(hand_number),value:1} run data modify storage permadeath:temp last_id set from entity @s SelectedItem.components."minecraft:custom_data".id
$execute if predicate {type:"int_value_check",test:$(hand_number),value:0} run data modify storage permadeath:temp last_id set from entity @s equipment.offhand.components."minecraft:custom_data".id

$execute as @n[type=interaction,tag=waypoint] if predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:temp",path:"last_id"},test:$(id)} run return fail
execute store result storage permadeath:temp safe int 1 run function permadeath:blocks/waypoint/check_if_broken with storage permadeath:temp
$execute if predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:temp",path:"safe"},test:0} run return run function permadeath:blocks/waypoint/broken_fail {hand:$(hand)}

data modify storage permadeath:temp indexes.id set from storage permadeath:temp last_id
$data modify storage permadeath:temp indexes.linked_with set value $(id)

execute store result storage permadeath:temp safe int 1 run function permadeath:blocks/waypoint/check_dimensions with storage permadeath:temp indexes
execute if predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:temp",path:"safe"},test:0} run return run function permadeath:blocks/waypoint/dimension_fail

function permadeath:blocks/waypoint/link_ranges_part with storage permadeath:temp indexes
execute if predicate {type:"float_value_check",value:"permadeath:distance",test:{min:{type:"storage","storage":"permadeath:temp",path:"min_range"}}} run return run function permadeath:blocks/waypoint/range_fail


data modify storage permadeath:temp link.a set from storage permadeath:temp last_id
$data modify storage permadeath:temp link.b set value $(id)
function permadeath:blocks/waypoint/link with storage permadeath:temp link
playsound minecraft:block.beacon.activate block @a ~ ~ ~ 0.9 1.4
$item modify entity @s weapon.$(hand) {type:"set_custom_model_data",strings:{mode:replace_all,values:["waypoint_linker_off"]}}
$item modify entity @s weapon.$(hand) {type:"set_custom_data",tag:{"using":false,id:-1}}

execute as @s[gamemode=creative] run return 1

$item modify entity @s weapon.$(hand) {type:"minecraft:set_damage",damage:-0.063,add:true}
$execute unless items entity @s weapon.$(hand) *[minecraft:damage=16] run return 1
execute at @s run playsound minecraft:entity.item.break player @a ~ ~ ~ 1 1
$item replace entity @s weapon.$(hand) with air