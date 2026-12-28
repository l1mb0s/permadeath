playsound minecraft:entity.generic.explode ambient @a ~ ~ ~ 10 0.6
particle minecraft:explosion_emitter ~ ~ ~
# el owner es un armor stand llamado Meteorito (mensaje de muerte: "...por Meteorito")
summon armor_stand ~ ~ ~ {Marker:1b,Invisible:1b,NoGravity:1b,Silent:1b,Tags:["meteor_owner"],CustomName:"Meteorito"}
summon tnt ~ ~ ~ {fuse:0s,explosion_power:8f,block_state:{id:"minecraft:air"},Tags:["meteor_tnt"]}
data modify entity @n[type=tnt,tag=meteor_tnt,distance=..1] owner set from entity @n[type=armor_stand,tag=meteor_owner,distance=..1] UUID
tag @n[type=tnt,tag=meteor_tnt,distance=..1] remove meteor_tnt
tag @s remove meteor
tag @s add meteor_crater
data merge entity @s {block_state:{id:"minecraft:air"}}
schedule function permadeath:meteors/remains 3t
