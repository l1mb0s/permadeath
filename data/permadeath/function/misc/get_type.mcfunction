execute if data entity @s data.type run return fail
execute if entity @s[type=player] run return fail
summon armor_stand ~ ~ ~ {Invisible:1b,Silent:1b,Marker:1b,Tags:["id_getter"]}
execute on vehicle run tag @s add last_vehicle
execute if function permadeath:misc/checks/check_vehicle run tag @s add had_vehicle
ride @s[tag=had_vehicle] dismount

ride @s mount @n[type=armor_stand,tag=id_getter]
data modify entity @s data.type set from entity @n[type=armor_stand,tag=id_getter] Passengers[0].id
execute on vehicle run kill @s
ride @s dismount

tag @s add has_type

execute if entity @s[tag=!had_vehicle] run return 1

ride @s mount @n[tag=last_vehicle]
tag @s remove had_vehicle
execute on vehicle run tag @s remove last_vehicle

return 2