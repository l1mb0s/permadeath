#si el bloque ya está ocupadop entonces devolver el aromr stand
execute align xyz unless block ~ ~ ~ #minecraft:replaceable run return run function permadeath:tables/tool_table/cancel

#colocar el barril gordo
execute align xyz run setblock ~ ~ ~ minecraft:barrel{CustomName:"Mesa de herramientas"}

#display de item
execute align xyz positioned ~0.5 ~0.5 ~0.5 run summon item_display ~ ~ ~ {Tags:["tool_table","block"],item_display:"none",brightness:{sky:15,block:15},item:{id:"minecraft:barrel",count:1,components:{"minecraft:item_model":"tool_table"}},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.002f,1.002f,1.002f]}}

execute as @n[type=item_display,tag=block] run function permadeath:tables/light_update
kill @s