tag @s add stone_zombie
tag @s add weapon_done
tag @s add armor_done
tag @s add custom_mob

attribute @s minecraft:spawn_reinforcements base set 1
attribute @s max_health base set 35
data merge entity @s {Health:35,equipment:{feet:{id:"minecraft:leather_boots",count:1},legs:{id:"minecraft:leather_leggings",count:1},chest:{id:"minecraft:leather_chestplate",count:1},head:{id:"minecraft:chainmail_helmet",count:1},mainhand:{id:"minecraft:wooden_axe",count:1,components:{"minecraft:attribute_modifiers":[{id:"minecraft:base_attack_damage",type:"attack_damage",amount:4,operation:"add_value",slot:"mainhand"},{id:"minecraft:base_attack_speed",type:"attack_speed",amount:-3.2,operation:"add_value",slot:"mainhand"}]}},offhand:{id:"minecraft:stone",count:1}},drop_chances:{feet:0.200,legs:0.200,chest:0.200,head:0.100,mainhand:0.20,offhand:0.935}}
