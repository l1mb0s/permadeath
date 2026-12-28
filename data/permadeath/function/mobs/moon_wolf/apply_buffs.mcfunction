$attribute @s max_health modifier add permadeath:moon_wolf $(health) add_value
execute store result entity @s Health float 1 run attribute @s max_health get
$attribute @s attack_damage modifier add permadeath:moon_wolf $(damage) add_value

$attribute @s scale modifier add permadeath:moon_wolf $(scale) add_multiplied_total
$attribute @s movement_speed modifier add permadeath:moon_wolf $(scale) add_multiplied_total