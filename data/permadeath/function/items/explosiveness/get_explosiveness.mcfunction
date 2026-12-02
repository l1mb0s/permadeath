execute on origin unless items entity @s[gamemode=!creative,type=player] container.* tnt run return run playsound enchant.thorns.hit player @a ~ ~ ~ 1 1

execute on origin run clear @s[gamemode=!creative,type=player] tnt 1
tag @s add explosive_arrow
execute store result entity @s data.explosiveness int 1 on origin run function permadeath:items/explosiveness/return_explosiveness