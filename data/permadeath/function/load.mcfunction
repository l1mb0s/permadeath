#BARRA DE VIDA
scoreboard objectives add health health
scoreboard objectives setdisplay list health

#ESTRUCTURA STORAGES:
#permadeath:data
#{day:1,}
#
#

execute unless data storage permadeath:data initialized run function permadeath:init/init

#TICKS
schedule clear permadeath:ticks/2t
function permadeath:ticks/2t
schedule clear permadeath:ticks/10t
function permadeath:ticks/10t