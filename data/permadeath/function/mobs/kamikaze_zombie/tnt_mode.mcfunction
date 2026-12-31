#silly
item modify entity @s armor.head {type:"set_custom_model_data",strings:{values:["silly"],mode:"replace_all"}}

execute if predicate {type:"int_value_check",test:{max:-2},value:{type:"storage",storage:"permadeath:temp",path:"kamikaze_zombie.timer",fallback:0}} run return 0
#si llega a -1 explotar tnt

playsound minecraft:entity.tnt.primed ambient @a ~ ~ ~ 1 1
data modify entity @s data.timer set value 0
data modify storage permadeath:temp kamikaze_zombie.pos1 set from entity @s Pos
data modify storage permadeath:temp kamikaze_zombie.pos2 set from entity @s Pos
execute positioned ~ ~.25 ~ on target facing entity @s eyes run summon marker ^ ^ ^.5 {Tags:["tnt_marker_temp"]}
data modify storage permadeath:temp kamikaze_zombie.pos2 set from entity @n[type=marker,tag=tnt_marker_temp] Pos
kill @n[type=marker,tag=tnt_marker_temp]
data modify storage permadeath:temp kamikaze_zombie.tnt_motion set value [0.0,0.0,0.0]
data modify storage permadeath:temp kamikaze_zombie.tnt_motion[0] set compute default float {type:"sub",left:{type:"storage",storage:"permadeath:temp",path:"kamikaze_zombie.pos2[0]",fallback:0},right:{type:"storage",storage:"permadeath:temp",path:"kamikaze_zombie.pos1[0]",fallback:0}}
data modify storage permadeath:temp kamikaze_zombie.tnt_motion[1] set compute default float {type:"sub",left:{type:"storage",storage:"permadeath:temp",path:"kamikaze_zombie.pos2[1]",fallback:0},right:{type:"storage",storage:"permadeath:temp",path:"kamikaze_zombie.pos1[1]",fallback:0}}
data modify storage permadeath:temp kamikaze_zombie.tnt_motion[2] set compute default float {type:"sub",left:{type:"storage",storage:"permadeath:temp",path:"kamikaze_zombie.pos2[2]",fallback:0},right:{type:"storage",storage:"permadeath:temp",path:"kamikaze_zombie.pos1[2]",fallback:0}}
summon tnt ~ ~.5 ~ {Tags:["kamikaze_zombie_tnt"]}
execute positioned ~ ~.5 ~ as @n[type=tnt,tag=kamikaze_zombie_tnt] run data modify entity @s Motion set from storage permadeath:temp kamikaze_zombie.tnt_motion
execute positioned ~ ~.5 ~ as @n[type=tnt,tag=kamikaze_zombie_tnt] positioned ~ ~-.5 ~ run data modify entity @s owner set from entity @n[tag=kamikaze_zombie,type=zombie] UUID
