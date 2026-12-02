execute as @s[type=#arrows,tag=!explosive_arrow] run return fail

data modify storage permadeath:temp explosiveArrow.explosiveness set from entity @s data.explosiveness
execute on origin run data modify storage permadeath:temp explosiveArrow.ownerUUID set from entity @s UUID
function permadeath:items/explosiveness/tnt with storage permadeath:temp explosiveArrow