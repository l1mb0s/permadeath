item modify block ~ ~ ~ container.10 {type:"set_count",add:true,count:-1}

item modify block ~ ~ ~ container.3 {type:"set_count",add:true,count:-1}
item modify block ~ ~ ~ container.4 {type:"set_count",add:true,count:-1}
item modify block ~ ~ ~ container.5 {type:"set_count",add:true,count:-1}
item modify block ~ ~ ~ container.12 {type:"set_count",add:true,count:-1}
item modify block ~ ~ ~ container.13 {type:"set_count",add:true,count:-1}
item modify block ~ ~ ~ container.14 {type:"set_count",add:true,count:-1}
item modify block ~ ~ ~ container.21 {type:"set_count",add:true,count:-1}
item modify block ~ ~ ~ container.22 {type:"set_count",add:true,count:-1}
item modify block ~ ~ ~ container.23 {type:"set_count",add:true,count:-1}

tag @s remove crafted_success

execute as @a[distance=..16] if items entity @s player.cursor *[custom_data~{artificial:1b}] run item modify entity @s player.cursor {type:"set_custom_data",tag:{artificial:0b}}
execute as @a[distance=..16] if items entity @s container.* *[custom_data~{artificial:1b}] run function permadeath:misc/clear_artificial/clear