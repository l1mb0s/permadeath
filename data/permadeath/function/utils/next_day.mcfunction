data modify storage permadeath:data day set compute default integer {type:"minecraft:add",inputs:[1,{type:"minecraft:storage",storage:"permadeath:data",path:"day"}]}
function permadeath:game/load with storage permadeath:data
tellraw @s [{"text":"El día ha sido cambiado a "},{storage:"permadeath:data",nbt:"day","color":"red"}]