execute unless data storage permadeath:temp variant[0] run return 1
data modify storage permadeath:temp row set from storage permadeath:temp variant[0]
data remove storage permadeath:temp variant[0]
execute unless function permadeath:tables/tool_table/crafting/match_cells run return fail

execute store result storage permadeath:temp cell.slot int 1 run compute default integer {type:"add",inputs:[{type:"storage",storage:"permadeath:temp",path:"cell.slot"},6]}
return run function permadeath:tables/tool_table/crafting/match_rows