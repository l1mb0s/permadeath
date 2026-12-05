execute if entity @s[scores={cooldown.waypoint=0..}] run return fail
scoreboard players set @s cooldown.waypoint 10
$swing @s $(hand)
$execute if items entity @s weapon.$(hand) music_disc_11[custom_data~{"using":false}] run return run function permadeath:blocks/waypoint/link_a {id:$(id),hand:$(hand)}
$execute if items entity @s weapon.$(hand) music_disc_11[custom_data~{"using":true}] run function permadeath:blocks/waypoint/link_b {id:$(id),hand:$(hand),hand_number:$(hand_number)}