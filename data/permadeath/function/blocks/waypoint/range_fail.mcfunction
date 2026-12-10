data modify storage permadeath:temp distance set compute default integer {type:"from_float",input:"permadeath:distance"}
tellraw @s {"color":"red","text":"Puntos muy alejados!"}
tellraw @s [{"color":"red","text":"El rango máximo para estos puntos es de "},{"color":"red","storage":"permadeath:temp","nbt":"min_range"},{"color":"red","text":" bloques,"}]
tellraw @s [{"color":"red","text":"sin embargo están a "},{"color":"red","storage":"permadeath:temp","nbt":"distance"},{"color":"red","text":" bloques,"}]
return fail 