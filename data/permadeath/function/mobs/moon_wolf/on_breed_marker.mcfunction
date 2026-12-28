execute as @e[type=minecraft:wolf,nbt={Age:-24000},tag=!found,limit=1,sort=nearest] at @s run function permadeath:mobs/moon_wolf/on_breed
kill @s
