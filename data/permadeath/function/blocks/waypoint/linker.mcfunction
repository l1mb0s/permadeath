$swing @s $(hand)
$execute if items entity @s weapon.$(hand) music_disc_11[custom_data~{"using":false}] run return run function permadeath:blocks/waypoint/link_a {id:$(id),hand:$(hand)}
$data modify storage permadeath:temp linker_data set value {id:$(id),hand:$(hand),hand_number:$(hand_number)}
data modify storage permadeath:temp linker_data.my_id set from entity @n[type=interaction,tag=waypoint] data.id
$execute if items entity @s weapon.$(hand) music_disc_11[custom_data~{"using":true}] store result storage permadeath:temp link_success int 1 run function permadeath:blocks/waypoint/link_b with storage permadeath:temp linker_data

execute if predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:temp",path:"link_success"},test:-1} run playsound enchant.thorns.hit player @a ~ ~ ~ 1 1