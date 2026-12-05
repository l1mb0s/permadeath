#MESAS
#MESA DE HERRAMIENTAS
execute as @e[tag=block] at @s run function permadeath:tables/tick
execute as @e[tag=block] at @s run function permadeath:blocks/tick

#BLOQUES INAGARRABLES
clear @a *[minecraft:custom_data~{ungrabbable:1b}]
execute at @a run kill @e[type=item,distance=..8,nbt={Item:{components:{"minecraft:custom_data":{ungrabbable:1b}}}}]

#TIMESTAMPS
data modify storage permadeath:data timestamp set compute default integer {type:"add",inputs:[1,{type:"storage",storage:"permadeath:data",path:"timestamp"}]}
scoreboard players remove @a[scores={cooldown.waypoint=0..}] cooldown.waypoint 1