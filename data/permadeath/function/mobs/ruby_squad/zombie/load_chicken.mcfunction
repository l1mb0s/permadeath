tag @s add ruby_zombie_chicken

attribute @s max_health modifier add permadeath:ruby_squad 20 add_multiplied_total
execute store result entity @s Health float 0.01 run attribute @s max_health get 100
attribute @s movement_speed modifier add permadeath:ruby_squad .35 add_multiplied_total

data modify entity @s PersistenceRequired set value 1b

function permadeath:mobs/zombie_chicken/load