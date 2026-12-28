# as el meteoro nuevo: distancia 80-140 en una direccion aleatoria desde el jugador
tag @s remove meteor_new
execute store result storage permadeath:temp meteor.d int 1 run random value 80..140
execute store result entity @s Rotation[0] float 1 run random value 0..359
function permadeath:meteors/place_at with storage permadeath:temp meteor
