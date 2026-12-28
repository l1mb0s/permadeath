advancement revoke @s only permadeath:portable_experience
execute if score @s cooldown.portable_xp matches 0.. run return fail
scoreboard players set @s cooldown.portable_xp 5
execute if items entity @s weapon.* music_disc_5[custom_data~{full:true}] run return run function permadeath:misc/portable_experience/obtain
execute unless items entity @s weapon.* music_disc_5[custom_data~{full:false}] run return fail
execute unless entity @s[level=10..] run return run tellraw @s {"text":"Necesitas al menos 10 niveles de experiencia","color":"red"}

playsound minecraft:entity.experience_orb.pickup ambient @a ~ ~ ~ 1 1.5
playsound entity.item.pickup ambient @a ~ ~ ~ 1 1

experience add @s[gamemode=!creative] -100 points
loot spawn ~ ~ ~ loot permadeath:items/portable_experience/full

execute as @s[gamemode=creative] run return 1
execute if items entity @s weapon.mainhand music_disc_5[custom_data~{full:false}] run return run item modify entity @s weapon.mainhand {type:"set_count",count:-1,add:true}
item modify entity @s weapon.offhand {type:"set_count",count:-1,add:true}