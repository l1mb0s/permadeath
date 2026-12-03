execute unless data storage permadeath:temp tempRecipes[0] run return fail
data modify storage permadeath:temp variant set from storage permadeath:temp tempRecipes[0]
data remove storage permadeath:temp tempRecipes[0]
data modify storage permadeath:temp cell.slot set value 3
execute if function permadeath:tables/tool_table/crafting/match_rows run return 1
return run function permadeath:tables/tool_table/crafting/match_next