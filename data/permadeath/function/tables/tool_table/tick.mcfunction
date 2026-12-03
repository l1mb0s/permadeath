#si se rompio el bloque romper
execute unless block ~ ~ ~ minecraft:barrel{CustomName:"Mesa de herramientas"} run return run function permadeath:tables/tool_table/broken

execute unless entity @p[distance=..8] run return 0
function permadeath:tables/tool_table/fill_slots

#si hay un objeto puesto por jugador echarlo
execute if items block ~ ~ ~ container.16 * unless items block ~ ~ ~ container.16 *[custom_data~{artificial:1b}] run function permadeath:tables/tool_table/eject_slot {slot:16}

#si se agarro el objeto crafteado
execute if entity @s[tag=crafted_success] unless items block ~ ~ ~ container.16 * run function permadeath:tables/tool_table/grabbed_result

#logica de crafteo
execute if function permadeath:tables/tool_table/crafting/recipes/iron_sword/check run return run function permadeath:tables/tool_table/give_result {item:"minecraft:iron_sword"}
execute if function permadeath:tables/tool_table/crafting/recipes/iron_hoe/check run return run function permadeath:tables/tool_table/give_result {item:"minecraft:iron_hoe"}
execute if function permadeath:tables/tool_table/crafting/recipes/iron_pickaxe/check run return run function permadeath:tables/tool_table/give_result {item:"minecraft:iron_pickaxe"}
execute if function permadeath:tables/tool_table/crafting/recipes/iron_axe/check run return run function permadeath:tables/tool_table/give_result {item:"minecraft:iron_axe"}
execute if function permadeath:tables/tool_table/crafting/recipes/iron_shovel/check run return run function permadeath:tables/tool_table/give_result {item:"minecraft:iron_shovel"}
execute if function permadeath:tables/tool_table/crafting/recipes/iron_spear/check run return run function permadeath:tables/tool_table/give_result {item:"minecraft:iron_spear"}

execute if entity @s[tag=crafted_success] run function permadeath:tables/tool_table/clear_result