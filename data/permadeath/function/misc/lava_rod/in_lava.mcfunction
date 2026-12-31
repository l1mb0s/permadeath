execute if entity @s[tag=!in_lava] run function permadeath:misc/lava_rod/on_lava_touch

#movimiento
data modify storage permadeath:temp fishing_bobber.motion set from entity @s Motion
data modify entity @s Motion[0] set compute default float {type:"mul",inputs:[0.25,{type:"storage",storage:"permadeath:temp",path:"fishing_bobber.motion[0]",fallback:0}]}
execute if block ~ ~.25 ~ lava run data modify entity @s Motion[1] set compute default float {type:"add",inputs:[0.08,{type:"mul",inputs:[0.25,{type:"storage",storage:"permadeath:temp",path:"fishing_bobber.motion[1]",fallback:0}]}]}
data modify entity @s Motion[2] set compute default float {type:"mul",inputs:[0.25,{type:"storage",storage:"permadeath:temp",path:"fishing_bobber.motion[2]",fallback:0}]}
data modify storage permadeath:temp fishing_bobber.lava_timer set from entity @s data.lava_timer
data modify entity @s data.lava_timer set compute default integer {type:"add",inputs:[-1,{type:"storage",storage:"permadeath:temp",path:"fishing_bobber.lava_timer",fallback:0}]}

#si encontro pez
execute unless predicate {type:"int_value_check","value":{type:"storage",storage:"permadeath:temp",path:"fishing_bobber.lava_timer"},test:{max:1}} run return 1
execute if predicate {type:"int_value_check","value":{type:"storage",storage:"permadeath:temp",path:"fishing_bobber.lava_timer"},test:1} run function permadeath:misc/lava_rod/on_timer_end

data modify storage permadeath:temp fishing_bobber.motion set from entity @s Motion
data modify entity @s Motion[1] set compute default float {type:"add",inputs:[-0.1,{type:"storage",storage:"permadeath:temp",path:"fishing_bobber.motion[1]",fallback:0}]}

execute unless predicate {type:"int_value_check","value":{type:"storage",storage:"permadeath:temp",path:"fishing_bobber.lava_timer"},test:{max:-15}} run return 2
function permadeath:misc/lava_rod/get_timer