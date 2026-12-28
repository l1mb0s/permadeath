$item modify entity @s weapon.$(hand) {type:"set_custom_model_data",strings:{mode:replace_all,values:["waypoint_linker_off"]}}
$item modify entity @s weapon.$(hand) {type:"set_custom_data",tag:{"using":false,id:-1}}
tellraw @s {"color":"red","text":"El punto anterior fue destruído!"}
return fail 