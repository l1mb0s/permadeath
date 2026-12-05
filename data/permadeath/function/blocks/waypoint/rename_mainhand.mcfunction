data modify storage permadeath:temp item_name set from entity @s SelectedItem.components."minecraft:custom_name"
swing @s mainhand
item modify entity @s[gamemode=!creative] weapon.mainhand {type:"set_count",count:-1,add:true}