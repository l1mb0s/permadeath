execute unless data storage permadeath:temp row[0] run return 1

data modify storage permadeath:temp cell.id set from storage permadeath:temp row[0]
data remove storage permadeath:temp row[0]

data modify storage permadeath:temp ok set value 0
execute store result storage permadeath:temp ok int 1 run function permadeath:tables/tool_table/crafting/match_cell with storage permadeath:temp cell
execute store result storage permadeath:temp cell.slot int 1 run compute default integer {type:"add",inputs:[{type:"storage",storage:"permadeath:temp",path:"cell.slot"},1]}
execute if predicate {type:"minecraft:int_value_check",value:{type:"storage",storage:"permadeath:temp",path:"ok"},test:0} run return fail
return run function permadeath:tables/tool_table/crafting/match_cells