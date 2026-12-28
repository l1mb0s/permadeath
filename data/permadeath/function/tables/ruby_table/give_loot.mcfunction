tag @s add crafted_success
$loot replace block ~ ~ ~ container.16 loot $(loot)
item modify block ~ ~ ~ container.16 {type:"set_custom_data",tag:{"artificial":1b}}