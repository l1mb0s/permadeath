execute positioned ~ ~1 ~ if predicate {type:"minecraft:location_check","predicate":{"light":{"light":{"min": 14}}}} run return run data merge entity @s {brightness:{sky:14,block:14}}
execute positioned ~ ~1 ~ if predicate {type:"minecraft:location_check","predicate":{"light":{"light":{"min": 13}}}} run return run data merge entity @s {brightness:{sky:12,block:12}}
execute positioned ~ ~1 ~ if predicate {type:"minecraft:location_check","predicate":{"light":{"light":{"min": 12}}}} run return run data merge entity @s {brightness:{sky:10,block:10}}
execute positioned ~ ~1 ~ if predicate {type:"minecraft:location_check","predicate":{"light":{"light":{"min": 11}}}} run return run data merge entity @s {brightness:{sky:9,block:9}}

execute positioned ~ ~1 ~ if predicate {type:"minecraft:location_check","predicate":{"light":{"light":{"min": 9}}}} run return run data merge entity @s {brightness:{sky:7,block:7}}

execute positioned ~ ~1 ~ if predicate {type:"minecraft:location_check","predicate":{"light":{"light":{"min": 7}}}} run return run data merge entity @s {brightness:{sky:5,block:5}}

execute positioned ~ ~1 ~ if predicate {type:"minecraft:location_check","predicate":{"light":{"light":{"min": 5}}}} run return run data merge entity @s {brightness:{sky:3,block:3}}

execute positioned ~ ~1 ~ if predicate {type:"minecraft:location_check","predicate":{"light":{"light":{"min": 3}}}} run return run data merge entity @s {brightness:{sky:2,block:2}}

execute positioned ~ ~1 ~ if predicate {type:"minecraft:location_check","predicate":{"light":{"light":{"min": 1}}}} run return run data merge entity @s {brightness:{sky:1,block:1}}
data merge entity @s {brightness:{sky:0,block:0}}