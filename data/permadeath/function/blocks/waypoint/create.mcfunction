#si el bloque ya está ocupadop entonces devolver el aromr stand
execute unless block ~ ~ ~ #minecraft:replaceable run return run function permadeath:blocks/waypoint/cancel

#convertir a entidad interaccion
execute as @s[type=armor_stand] run summon interaction ~ ~ ~ {width:0.6,height:0.55,Tags:["waypoint","block","loading"]}
execute as @s[type=armor_stand] run data modify entity @n[type=interaction,tag=waypoint,tag=loading] data set from entity @s data
execute as @s[type=armor_stand] as @n[type=interaction,tag=waypoint,tag=loading] run function permadeath:blocks/waypoint/create
execute as @s[type=armor_stand] run return run kill @s

tag @s remove loading

#colocar el slab
setblock ~ ~ ~ minecraft:quartz_slab replace

#display de bloques
execute align xyz run function permadeath:blocks/waypoint/part {b:"minecraft:quartz_block",x:-0.00125,y:-0.00125,z:-0.00125,w:1.0025,h:0.50025,d:1.0025}
execute align xyz run function permadeath:blocks/waypoint/part {b:"minecraft:quartz_block",x:-0.0625,y:-0.0025,z:-0.0625,w:1.125,h:0.3,d:1.125}
execute align xyz run summon block_display ~ ~ ~ {Tags:["part","block","waypoint","portal"],block_state:{id:"minecraft:end_portal"},brightness:{sky:15,block:15},transformation:{translation:[0.2f,-0.2448f,0.2f],scale:[0.6f,1f,0.6f],left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0f,0f,0f,1f]}}

function permadeath:blocks/light_update

tag @s add converted

execute if entity @s[nbt={data:{id:-1b}}] run data modify storage permadeath:waypoints global_id set compute default integer {type:"add",inputs:[{type:"storage",storage:"permadeath:waypoints",path:"global_id"},1]}
execute if entity @s[nbt={data:{id:-1b}}] run data modify entity @s data.id set from storage permadeath:waypoints global_id

function permadeath:blocks/waypoint/store_in_storage with entity @s data