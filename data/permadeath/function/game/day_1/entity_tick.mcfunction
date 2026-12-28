#ZOMBIE DE PIEDRA (5% <y=55, 18% >y=55)
execute as @s[type=zombie,tag=!custom_mob] if predicate permadeath:mob_chances/stone_zombie run function permadeath:mobs/stone_zombie/load

function permadeath:mobs/equip

tag @s add found