advancement revoke @s only permadeath:loot_sack

execute if entity @s[scores={cooldown.loot_sack=0..}] run return fail

data merge storage permadeath:temp {loot_sack:{hand:"offhand","hand_number":0}}
execute if items entity @s weapon.mainhand music_disc_11[custom_data~{"loot_sack":true}] run data merge storage permadeath:temp {loot_sack:{hand:"mainhand","hand_number":1}}
function permadeath:misc/loot_sack/get_data with storage permadeath:temp loot_sack

function permadeath:misc/loot_sack/use with storage permadeath:temp loot_sack