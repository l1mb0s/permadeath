# macro: $(d) = distancia al jugador
$execute at @s run tp @s ^ ^ ^$(d)
execute at @s run spreadplayers ~ ~ 0 1 false @s
# zona protegida: jugadores o bloques custom (mesas, waypoints) cerca -> cancelar
execute at @s if entity @a[distance=..40] run return run kill @s
execute at @s if entity @e[tag=block,distance=..50] run return run kill @s
data modify entity @s Rotation[1] set value 65f
execute at @s run tp @s ^ ^ ^-70
execute at @s run playsound minecraft:entity.firework_rocket.launch ambient @a ~ ~ ~ 6 0.5
