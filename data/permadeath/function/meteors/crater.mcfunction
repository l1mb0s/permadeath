# baja hasta el suelo del crater y deja el nucleo
execute if block ~ ~-1 ~ #permadeath:meteor_passable positioned ~ ~-1 ~ run function permadeath:meteors/crater
execute unless block ~ ~-1 ~ #permadeath:meteor_passable run function permadeath:meteors/core
