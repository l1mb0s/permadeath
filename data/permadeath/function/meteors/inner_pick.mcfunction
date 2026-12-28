# interior con minerales (at la celda)
execute store result score #r meteor_age run random value 0..99
setblock ~ ~ ~ minecraft:blackstone
execute if score #r meteor_age matches 0..19 run setblock ~ ~ ~ minecraft:iron_ore
execute if score #r meteor_age matches 20..34 run setblock ~ ~ ~ minecraft:copper_ore
execute if score #r meteor_age matches 35..46 run setblock ~ ~ ~ minecraft:gold_ore
execute if score #r meteor_age matches 47..54 run setblock ~ ~ ~ minecraft:lapis_ore
execute if score #r meteor_age matches 55..64 run setblock ~ ~ ~ minecraft:redstone_ore
execute if score #r meteor_age matches 65..71 run setblock ~ ~ ~ minecraft:diamond_ore
execute if score #r meteor_age matches 72..75 run setblock ~ ~ ~ minecraft:emerald_ore
execute if score #r meteor_age matches 76..78 run setblock ~ ~ ~ minecraft:ancient_debris
