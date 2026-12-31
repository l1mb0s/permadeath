
#TIMESTAMPS
data modify storage permadeath:data timestamp set compute default integer {type:"add",inputs:[1,{type:"storage",storage:"permadeath:data",path:"timestamp"}]}
scoreboard players remove @a[scores={cooldown.waypoint=0..}] cooldown.waypoint 1
scoreboard players remove @a[scores={cooldown.loot_sack=0..}] cooldown.loot_sack 1
scoreboard players remove @a[scores={cooldown.portable_xp=0..}] cooldown.portable_xp 1
scoreboard players remove @a[scores={cooldown.breeding=0..}] cooldown.breeding 1
scoreboard players remove @e[type=marker,tag=loot_sack] cooldown.loot_sack 1

#MESA DE HERRAMIENTAS
execute as @e[tag=block] at @s run function permadeath:tables/tick
#BLOQUES
execute as @e[tag=block] at @s run function permadeath:blocks/tick
execute as @e[type=marker,tag=loot_sack] at @s run function permadeath:misc/loot_sack/marker_tick
execute as @e[type=block_display,tag=meteor] at @s run function permadeath:meteors/fall

#BLOQUES INAGARRABLES
clear @a *[minecraft:custom_data~{ungrabbable:1b}]
execute at @a run kill @e[type=item,distance=..8,nbt={Item:{components:{"minecraft:custom_data":{ungrabbable:1b}}}}]

#PERMADEATH
execute as @e[type=marker,tag=moon_wolf_breed,sort=arbitrary] at @s run function permadeath:mobs/moon_wolf/on_breed_marker
function permadeath:misc/type
function permadeath:game/tick with storage permadeath:data


#REEMPLAZOS DE ITEMS
#MUSIC DISC BOUNCE a 11 FALSO
execute as @e[type=item,tag=!item_found,nbt={Item:{id:"minecraft:music_disc_bounce"}}] unless data entity @s Item.components run data merge entity @s {Item:{id:"music_disc_11",components:{"jukebox_playable":"bounce","item_model":"music_disc_bounce","item_name":{"translate":"item.minecraft.music_disc_bounce"}}}}

#ETIQUETAR A ITEMS PARA NO DETECTAR MAS DE UNA VEZ
tag @e[type=item,tag=!item_found] add item_found

#OTROS TICKS
#LAVA ROD
execute as @e[type=fishing_bobber,tag=lava_rod_bobber,sort=arbitrary] at @s run function permadeath:misc/lava_rod/tick
execute as @e[type=marker,tag=lava_rod_marker,sort=arbitrary] at @s run function permadeath:misc/lava_rod/marker_tick with entity @s data
#KAMIKAZE MOBS
execute as @e[type=zombie,sort=arbitrary,tag=kamikaze_zombie] at @s run function permadeath:mobs/kamikaze_zombie/tick
execute at @e[type=item,sort=arbitrary,nbt={Item:{id:"minecraft:stone",components:{"minecraft:custom_data":{"turn_tnt":true}}}}] run summon tnt
kill @e[type=item,sort=arbitrary,nbt={Item:{id:"minecraft:stone",components:{"minecraft:custom_data":{"turn_tnt":true}}}}]
#KAMIKAZE EN JUGADORES
execute as @a if items entity @s armor.head *[custom_data~{troll_mask:true}] at @s run function permadeath:misc/troll_mask