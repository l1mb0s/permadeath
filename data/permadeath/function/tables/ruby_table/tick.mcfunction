#si se rompio el bloque romper
execute unless block ~ ~ ~ minecraft:barrel{CustomName:"Mesa de rubí"} run return run function permadeath:tables/ruby_table/broken

execute unless entity @p[distance=..8] run return 0
function permadeath:tables/ruby_table/fill_slots

#si hay un objeto puesto por jugador echarlo
execute if items block ~ ~ ~ container.16 * unless items block ~ ~ ~ container.16 *[custom_data~{artificial:1b}] run function permadeath:tables/ruby_table/eject_slot {slot:16}

#si se agarro el objeto crafteado
execute if entity @s[tag=crafted_success] unless items block ~ ~ ~ container.16 * run function permadeath:tables/ruby_table/grabbed_result

#logica de crafteo
execute if function permadeath:tables/ruby_table/crafting/recipes/ruby_sword/check run return run function permadeath:tables/tool_table/give_loot {loot:"permadeath:items/ruby_set/sword"}
execute if function permadeath:tables/ruby_table/crafting/recipes/ruby_axe/check run return run function permadeath:tables/tool_table/give_loot {loot:"permadeath:items/ruby_set/axe"}
execute if function permadeath:tables/ruby_table/crafting/recipes/ruby_helmet/check run return run function permadeath:tables/tool_table/give_loot {loot:"permadeath:items/ruby_set/helmet"}
execute if function permadeath:tables/ruby_table/crafting/recipes/ruby_leggings/check run return run function permadeath:tables/tool_table/give_loot {loot:"permadeath:items/ruby_set/leggings"}
execute if function permadeath:tables/ruby_table/crafting/recipes/ruby_chestplate/check run return run function permadeath:tables/tool_table/give_loot {loot:"permadeath:items/ruby_set/chestplate"}
execute if function permadeath:tables/ruby_table/crafting/recipes/ruby_boots/check run return run function permadeath:tables/tool_table/give_loot {loot:"permadeath:items/ruby_set/boots"}
execute if function permadeath:tables/ruby_table/crafting/recipes/ruby_joint/check run return run function permadeath:tables/tool_table/give_loot {loot:"permadeath:items/ruby_joint"}

execute if entity @s[tag=crafted_success] run function permadeath:tables/ruby_table/clear_result