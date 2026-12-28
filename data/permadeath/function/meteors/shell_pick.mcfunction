# cascara exterior (at la celda)
execute store result score #r meteor_age run random value 0..99
setblock ~ ~ ~ minecraft:blackstone
execute if score #r meteor_age matches 45..64 run setblock ~ ~ ~ minecraft:magma_block
execute if score #r meteor_age matches 65..84 run setblock ~ ~ ~ minecraft:obsidian
execute if score #r meteor_age matches 85..94 run setblock ~ ~ ~ minecraft:gilded_blackstone
execute if score #r meteor_age matches 95..99 run setblock ~ ~ ~ minecraft:crying_obsidian
