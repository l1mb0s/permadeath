
#TIMESTAMPS
data modify storage permadeath:data timestamp set compute default integer {type:"add",inputs:[1,{type:"storage",storage:"permadeath:data",path:"timestamp"}]}
scoreboard players remove @a[scores={cooldown.waypoint=0..}] cooldown.waypoint 1
scoreboard players remove @a[scores={cooldown.loot_sack=0..}] cooldown.loot_sack 1
scoreboard players remove @e[type=marker,tag=loot_sack] cooldown.loot_sack 1

#MESA DE HERRAMIENTAS
execute as @e[tag=block] at @s run function permadeath:tables/tick
#BLOQUES
execute as @e[tag=block] at @s run function permadeath:blocks/tick
execute as @e[type=marker,tag=loot_sack] at @s run function permadeath:misc/loot_sack/marker_tick

#BLOQUES INAGARRABLES
clear @a *[minecraft:custom_data~{ungrabbable:1b}]
execute at @a run kill @e[type=item,distance=..8,nbt={Item:{components:{"minecraft:custom_data":{ungrabbable:1b}}}}]

#PERMADEATH
function permadeath:game/tick with storage permadeath:data