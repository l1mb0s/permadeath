execute if entity @s[scores={cooldown.waypoint=0..}] run return run scoreboard players set @s cooldown.waypoint 10
scoreboard players set @s cooldown.waypoint 10

$execute if items entity @s weapon.mainhand name_tag if data entity @s SelectedItem.components."minecraft:custom_name" as @n[type=interaction,tag=waypoint] run return run function permadeath:blocks/waypoint/rename {id:$(id),hand:1}
$execute if items entity @s weapon.offhand name_tag if data entity @s equipment.offhand.components."minecraft:custom_name" as @n[type=interaction,tag=waypoint] run return run function permadeath:blocks/waypoint/rename {id:$(id),hand:0}

execute if score @n[type=interaction,tag=waypoint] cooldown.waypoint matches 0.. run return fail

$execute if items entity @s weapon.mainhand music_disc_11[custom_data~{waypoint_linker:true}] run return run function permadeath:blocks/waypoint/linker {id:$(id),hand:"mainhand",hand_number:1}
$execute if items entity @s weapon.offhand music_disc_11[custom_data~{waypoint_linker:true}] run return run function permadeath:blocks/waypoint/linker {id:$(id),hand:"offhand",hand_number:0}

$execute if items entity @s weapon.mainhand music_disc_11[custom_data~{burning_eye:true}] run return run function permadeath:blocks/waypoint/activate {id:$(id),hand:"mainhand",hand_number:1}
$execute if items entity @s weapon.offhand music_disc_11[custom_data~{burning_eye:true}] run return run function permadeath:blocks/waypoint/activate {id:$(id),hand:"offhand",hand_number:0}

swing @s mainhand
$function permadeath:blocks/waypoint/tellraw {id:$(id)}