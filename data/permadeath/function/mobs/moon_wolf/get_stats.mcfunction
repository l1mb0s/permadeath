execute store result storage permadeath:temp stats.health float .01 run attribute @s max_health get 100
execute store result storage permadeath:temp stats.damage float .01 run attribute @s attack_damage get 100
execute store result storage permadeath:temp stats.scale float .01 run attribute @s scale get 100
execute store result storage permadeath:temp stats.speed float .01 run attribute @s movement_speed get 100
execute store result storage permadeath:temp stats.blood float 1 run data get entity @s data.moon_blood_percentage 100

tellraw @p [{"storage":"permadeath:temp",nbt:"stats.blood"},{"text":"%"}]
tellraw @p [{"storage":"permadeath:temp",nbt:"stats.health"},{"text":" vida"}]
tellraw @p [{"storage":"permadeath:temp",nbt:"stats.damage"},{"text":" daño"}]
tellraw @p [{"storage":"permadeath:temp",nbt:"stats.scale"},{"text":" tamaño"}]
tellraw @p [{"storage":"permadeath:temp",nbt:"stats.speed"},{"text":" velocidad"}]
