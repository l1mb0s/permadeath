#TEMPORAL
scoreboard objectives add tempData1 dummy

#BARRA DE VIDA
scoreboard objectives add health health
scoreboard objectives setdisplay list health

#CONTADORES
scoreboard objectives add deathCount deathCount
scoreboard objectives add totemCount dummy
scoreboard objectives add shieldTotemCount dummy
scoreboard objectives add meteor_age dummy
scoreboard objectives add fishing_rod minecraft.used:fishing_rod

#COOLDOWNS
scoreboard objectives add cooldown.waypoint dummy
scoreboard objectives add cooldown.loot_sack dummy
scoreboard objectives add cooldown.portable_xp dummy
scoreboard objectives add cooldown.breeding dummy

execute unless data storage permadeath:data initialized run function permadeath:init/init

function permadeath:tables/load_recipes

#TICKS
schedule clear permadeath:ticks/2t
function permadeath:ticks/2t
schedule clear permadeath:ticks/10t
function permadeath:ticks/10t

#PERMADEATH
function permadeath:game/load with storage permadeath:data