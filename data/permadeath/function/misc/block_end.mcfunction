data modify storage permadeath:temp teleport.x set from entity @s respawn.pos[0]
data modify storage permadeath:temp teleport.y set from entity @s respawn.pos[1]
data modify storage permadeath:temp teleport.z set from entity @s respawn.pos[2]
data modify storage permadeath:temp teleport.dimension set from entity @s respawn.dimension
function permadeath:misc/tp with storage permadeath:temp teleport
tellraw @s {"text":"No puedes acceder al end!","color":"red"}
advancement revoke @s only minecraft:end/root
advancement revoke @s only minecraft:story/enter_the_end