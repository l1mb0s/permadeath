data modify storage permadeath:temp item_name set from entity @s equipment.offhand.components."minecraft:custom_name"
swing @s offhand
item modify entity @s[gamemode=!creative] weapon.offhand {type:"set_count",count:-1,add:true}