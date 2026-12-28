advancement revoke @s only permadeath:moon_wolf_breeding
execute if score @s cooldown.breeding matches 0.. run return fail
scoreboard players add @s cooldown.breeding 1
summon marker ~ ~ ~ {Tags:["moon_wolf_breed"]}
