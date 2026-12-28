execute as @s[tag=!done] if data entity @s data run function permadeath:blocks/portable_spawner/create with entity @s
execute as @s[tag=!done] run function permadeath:blocks/portable_spawner/create_empty

data modify entity @s data set from block ~ ~ ~

execute at @s[tag=done] unless block ~ ~ ~ spawner run function permadeath:blocks/portable_spawner/destroy