$execute align xyz positioned ~.5 ~ ~.5 summon marker run function permadeath:misc/loot_sack/marker {type:$(type),level:$(level)}

scoreboard players set @s cooldown.loot_sack 10

$item modify entity @s[gamemode=!creative] weapon.$(hand) {type:"set_count",count:-1,add:true}