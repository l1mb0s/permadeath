#ZOMBIE DE PIEDRA (5% <y=55, 18% >y=55)
execute as @s[type=zombie] if predicate {type:"random_chance",chance:{type:"sub",left:1,right:{type:"pow",exponent:{"type":"conditional",condition:{"type":"entity_properties",entity:"this",predicate:{"location":{"position":{y:{min:55}}}}},on_true:4,on_false:1},base:{type:"sub",left:1,right:{type:"storage",storage:"permadeath:data",path:"chances.stone_zombie"}}}}} run function permadeath:mobs/stone_zombie/load

tag @s add found