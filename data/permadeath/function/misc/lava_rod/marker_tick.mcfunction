$data modify entity @s data.timer set compute default integer {type:"add",inputs:[1,$(timer)]}

$execute if predicate {type:"int_value_check","value":{type:"add",inputs:[1,$(timer)]},test:{min:15}} run return run kill @s
execute on vehicle as @n[type=marker,tag=lava_rod_marker] run return fail

execute positioned ~ ~1.25 ~ run summon item ~ ~ ~ {Item:{id:"stone",count:1},Tags:["lava_loot"]}
execute positioned ~ ~1.25 ~ run loot replace entity @n[tag=lava_loot,type=item,tag=!done] container.0 loot permadeath:lava_rod
$execute positioned ~ ~1.25 ~ facing entity @p[nbt={UUID:$(player_uuid)}] eyes positioned 0.0 0.0 0.0 positioned ^ ^0.15 ^0.9 summon marker run data modify entity @n[type=item,tag=lava_loot,tag=!done] Motion set from entity @s Pos
tag @n[type=item,tag=lava_loot,tag=!done] add done

return run kill @s