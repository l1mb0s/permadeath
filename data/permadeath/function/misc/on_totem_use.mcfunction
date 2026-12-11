advancement revoke @s only permadeath:totem_check
tellraw @a [{"selector":"@s","color":"red"},{"text":" ha gastado un tótem.","color":"white"}]
scoreboard players add @s totemCount 1