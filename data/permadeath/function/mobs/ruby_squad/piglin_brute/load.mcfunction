tag @s add ruby_squad
tag @s add ruby_piglin_brute
tag @s add weapon_done
tag @s add armor_done
tag @s add custom_mob

attribute @s attack_damage modifier add permadeath:ruby_squad .2 add_multiplied_total
attribute @s max_health modifier add permadeath:ruby_squad 1.25 add_multiplied_total
execute store result entity @s Health float 0.01 run attribute @s max_health get 100

loot replace entity @s weapon.offhand loot permadeath:items/ruby
loot replace entity @s weapon.mainhand loot permadeath:items/old_ruby_set/axe
loot replace entity @s armor.head loot permadeath:items/old_ruby_set/helmet
loot replace entity @s armor.chest loot permadeath:items/old_ruby_set/chestplate
loot replace entity @s armor.legs loot permadeath:items/old_ruby_set/leggings
loot replace entity @s armor.feet loot permadeath:items/old_ruby_set/boots

data merge entity @s {drop_chances:{offhand:0,mainhand:0,head:0,chest:0,legs:0,feet:0},CanPickUpLoot:0b,DeathLootTable:"permadeath:mobs/ruby_squad"}
data modify entity @s PersistenceRequired set value 1b