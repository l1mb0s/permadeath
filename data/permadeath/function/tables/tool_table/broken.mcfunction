loot replace entity @e[type=item,distance=..1.5,nbt={Item:{id:"minecraft:barrel",components:{"minecraft:custom_name":"Mesa de herramientas"}}}] container.0 loot permadeath:blocks/tool_table
execute if entity @s[tag=crafted_success] run kill @n[type=item,distance=..2,nbt={Item:{components:{"minecraft:custom_data":{artificial:1b}}}}]
kill @e[type=item,distance=..8,nbt={Item:{components:{"minecraft:custom_data":{ungrabbable:1b}}}}]
kill @s