#MESAS
#MESA DE HERRAMIENTAS
execute as @e[tag=block] at @s run function permadeath:tables/tick

#BLOQUES INAGARRABLES
clear @a *[minecraft:custom_data~{ungrabbable:1b}]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{ungrabbable:1b}}}}]