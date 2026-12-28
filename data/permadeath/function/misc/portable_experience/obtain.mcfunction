playsound minecraft:entity.experience_orb.pickup ambient @a ~ ~ ~ 1 1
playsound entity.item.pickup ambient @a ~ ~ ~ 1 1

summon experience_orb ~ ~ ~ {Value:100}
loot spawn ~ ~ ~ loot permadeath:items/portable_experience/empty

execute as @s[gamemode=creative] run return 1
execute if items entity @s weapon.mainhand music_disc_5[custom_data~{full:true}] run return run item modify entity @s weapon.mainhand {type:"set_count",count:-1,add:true}
item modify entity @s weapon.offhand {type:"set_count",count:-1,add:true}