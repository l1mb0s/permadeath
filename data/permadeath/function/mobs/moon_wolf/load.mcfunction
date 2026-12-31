tag @s add moon_wolf
tag @s add custom_mob
data modify entity @s variant set value "permadeath:moon_wolf"

effect give @s strength infinite 0
effect give @s regeneration infinite 1

execute unless data entity @s data.moon_blood_percentage run data modify entity @s data.moon_blood_percentage set value 1
data modify storage permadeath:temp moon_blood_percentage set from entity @s data.moon_blood_percentage

data modify storage permadeath:temp buffs.moon_blood.main set compute default float permadeath:moon_blood_buff
data modify storage permadeath:temp buffs.moon_blood.health set compute default float {type:"add",inputs:[12,{type:"mul",inputs:[7.5,{type:"storage",storage:"permadeath:temp",path:"buffs.moon_blood.main"}]}]}
data modify storage permadeath:temp buffs.moon_blood.damage set compute default float {type:"mul",inputs:[3,{type:"storage",storage:"permadeath:temp",path:"buffs.moon_blood.main"}]}
data modify storage permadeath:temp buffs.moon_blood.scale set compute default float {type:"add",inputs:[0.4,{type:"mul",inputs:[-0.15,{type:"storage",storage:"permadeath:temp",path:"moon_blood_percentage"}]}]}

function permadeath:mobs/moon_wolf/apply_buffs with storage permadeath:temp buffs.moon_blood