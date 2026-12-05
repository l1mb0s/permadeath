$item modify entity @s weapon.$(hand) {type:"set_custom_model_data",strings:{mode:replace_all,values:["waypoint_linker_on"]}}
$item modify entity @s weapon.$(hand) {type:"set_custom_data",tag:{"using":true,id:$(id)}}
playsound block.end_portal_frame.fill block @a ~ ~ ~ 0.8 1.2