# as el jugador elegido, at @s (overworld)
summon block_display ~ ~ ~ {Tags:["meteor","meteor_new"],teleport_duration:2,block_state:{id:"minecraft:magma_block"},brightness:{sky:15,block:15},transformation:{translation:[-1.5f,-1.5f,-1.5f],scale:[3f,3f,3f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute as @n[type=block_display,tag=meteor_new,distance=..1] at @s run function permadeath:meteors/place
