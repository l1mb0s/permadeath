$function permadeath:game/day_$(day)/tick with storage permadeath:data

execute if predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:data",path:"nether_on"},test:false} at @a run fill ~-1 ~-1 ~-1 ~1 ~2 ~1 air replace nether_portal
execute if predicate {type:"int_value_check",value:{type:"storage",storage:"permadeath:data",path:"end_on"},test:false} in minecraft:the_end as @a[distance=0..] run function permadeath:misc/block_end