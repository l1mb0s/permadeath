tag @s add crafted_success
$item replace block ~ ~ ~ container.16 with $(item)
item modify block ~ ~ ~ container.16 {type:"set_custom_data",tag:{"artificial":1b}}