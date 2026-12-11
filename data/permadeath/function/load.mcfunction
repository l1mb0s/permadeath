#BARRA DE VIDA
scoreboard objectives add health health
scoreboard objectives setdisplay list health
#CONTADORES
scoreboard objectives add deathCount deathCount
scoreboard objectives add totemCount dummy
scoreboard objectives add shieldTotemCount dummy

#COOLDOWNS
scoreboard objectives add cooldown.waypoint dummy
scoreboard objectives add cooldown.loot_sack dummy

execute unless data storage permadeath:data initialized run function permadeath:init/init

function permadeath:tables/load_recipes

#TICKS
schedule clear permadeath:ticks/2t
function permadeath:ticks/2t
schedule clear permadeath:ticks/10t
function permadeath:ticks/10t

#PERMADEATH
function permadeath:game/load with storage permadeath:data