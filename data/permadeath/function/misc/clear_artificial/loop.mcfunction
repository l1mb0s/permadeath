function permadeath:misc/clear_artificial/slot with storage permadeath:temp
data modify storage permadeath:temp i set compute default integer {type:"add",inputs:[1,{type:"storage",storage:"permadeath:temp",path:"i"}]}
execute if predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:temp",path:"i"},test:{max:35}} run function permadeath:misc/clear_artificial/loop