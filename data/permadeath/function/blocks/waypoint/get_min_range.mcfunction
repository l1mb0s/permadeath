$data modify storage permadeath:temp compute.level_range.level set from storage permadeath:waypoints index.$(id).level
data modify storage permadeath:temp rangeA set compute default integer permadeath:level_range
execute if predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:temp",path:"rangeA"},test:-1} run data modify storage permadeath:temp rangeA set value 999999999

$data modify storage permadeath:temp compute.level_range.level set from storage permadeath:waypoints index.$(linked_with).level
data modify storage permadeath:temp rangeB set compute default integer permadeath:level_range
execute if predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:temp",path:"rangeB"},test:-1} run data modify storage permadeath:temp rangeB set value 999999999

return run compute default integer {type:"min",inputs:[{type:"storage",storage:"permadeath:temp",path:"rangeA"},{type:"storage",storage:"permadeath:temp",path:"rangeB"}]}