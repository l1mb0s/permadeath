execute as @e[type=item_display,tag=block] at @s run function permadeath:tables/light_update
execute as @e[type=interaction,tag=block] at @s run function permadeath:blocks/light_update
execute as @e[type=armor_stand,tag=block] at @s run function permadeath:blocks/light_update

execute if predicate permadeath:meteor_chance as @r[gamemode=!spectator] at @s if dimension minecraft:overworld run function permadeath:meteors/spawn

#TIMESTAMP
data modify storage permadeath:data slow_timestamp set compute default integer {type:"add",inputs:[10,{type:"storage",storage:"permadeath:data",path:"slow_timestamp"}]}

execute as @e[type=interaction,tag=waypoint,tag=converted] at @s run function permadeath:blocks/waypoint/set_label with entity @s data

schedule function permadeath:ticks/10t 10t