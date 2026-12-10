execute if score @s cooldown.loot_sack matches 40 run function permadeath:misc/loot_sack/spawn_loot with entity @s data
execute if score @s cooldown.loot_sack matches 35 run function permadeath:misc/loot_sack/spawn_loot with entity @s data
execute if score @s cooldown.loot_sack matches 30 run function permadeath:misc/loot_sack/spawn_loot with entity @s data
execute if score @s cooldown.loot_sack matches 25 run function permadeath:misc/loot_sack/spawn_loot with entity @s data
execute if score @s cooldown.loot_sack matches 20 run function permadeath:misc/loot_sack/spawn_loot with entity @s data
execute if score @s cooldown.loot_sack matches 15 run function permadeath:misc/loot_sack/spawn_loot with entity @s data
execute if score @s cooldown.loot_sack matches 10 run function permadeath:misc/loot_sack/spawn_loot with entity @s data
execute if score @s cooldown.loot_sack matches 5 run function permadeath:misc/loot_sack/spawn_loot with entity @s data

kill @s[scores={cooldown.loot_sack=..0}]