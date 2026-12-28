tag @s add ruby_squad
tag @s add ruby_zombie
tag @s add weapon_done
tag @s add armor_done
tag @s add custom_mob

attribute @s max_health modifier add permadeath:ruby_squad 1.25 add_multiplied_total
execute store result entity @s Health float 0.01 run attribute @s max_health get 100

loot replace entity @s weapon.offhand loot permadeath:items/ruby
loot replace entity @s weapon.mainhand loot permadeath:items/old_ruby_set/sword
loot replace entity @s armor.head loot permadeath:items/old_ruby_set/helmet
loot replace entity @s armor.chest loot permadeath:items/old_ruby_set/chestplate
loot replace entity @s armor.legs loot permadeath:items/old_ruby_set/leggings
loot replace entity @s armor.feet loot permadeath:items/old_ruby_set/boots

data merge entity @s {drop_chances:{offhand:0.0,mainhand:0.0,head:0.0,chest:0.0,legs:0.0,feet:0.0},CanPickUpLoot:0b,DeathLootTable:"permadeath:mobs/ruby_squad"}
data modify entity @s PersistenceRequired set value 1b

execute summon chicken run function permadeath:mobs/ruby_squad/zombie/load_chicken

ride @s mount @n[type=chicken,tag=ruby_zombie_chicken]

execute unless predicate {type:"random_chance",chance:0.2} run return 1

data modify entity @s IsBaby set value true
execute on vehicle run data modify entity @s Age set value -24000