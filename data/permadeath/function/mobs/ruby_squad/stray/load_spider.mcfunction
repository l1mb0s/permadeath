tag @s add ruby_stray_spider
tag @s add custom_mob

attribute @s scale modifier add permadeath:ruby_squad -.25 add_multiplied_total
attribute @s max_health modifier add permadeath:ruby_squad 4 add_multiplied_total
execute store result entity @s Health float 0.01 run attribute @s max_health get 100
attribute @s movement_speed modifier add permadeath:ruby_squad .35 add_multiplied_total

item replace entity @s armor.head with diamond_helmet[enchantments={"blast_protection":255}]
item replace entity @s armor.chest with diamond_chestplate[enchantments={"blast_protection":255}]
item replace entity @s armor.legs with diamond_leggings[enchantments={"blast_protection":255}]
item replace entity @s armor.feet with diamond_boots[enchantments={"blast_protection":255}]

data merge entity @s {drop_chances:{offhand:0,mainhand:0,head:0,chest:0,legs:0,feet:0}}
data modify entity @s PersistenceRequired set value 1b