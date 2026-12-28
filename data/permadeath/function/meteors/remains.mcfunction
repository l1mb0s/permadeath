kill @e[type=armor_stand,tag=meteor_owner]
execute as @e[type=block_display,tag=meteor_crater] at @s run function permadeath:meteors/crater
