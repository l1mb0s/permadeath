#MESAS
#MESA DE HERRAMIENTAS
execute as @e[tag=block] at @s run function permadeath:tables/tick

#BLOQUES INAGARRABLES
clear @a *[minecraft:custom_data~{ungrabbable:1b}]
execute at @a run kill @e[type=item,distance=..8,nbt={Item:{components:{"minecraft:custom_data":{ungrabbable:1b}}}}]