tag @s add kamikaze_zombie
tag @s add custom_mob

data modify entity @s CustomName set value "Zombie Kamikaze"

execute as @s[tag=!armor_done] run function permadeath:mobs/equip_armor
loot replace entity @s armor.head loot permadeath:items/troll_mask

item replace entity @s weapon.mainhand with copper_sword[enchantments={"sharpness":10,knockback:3,fire_aspect:3}]
item replace entity @s weapon.offhand with tnt[enchantments={"permadeath:fake_blast_protection":5},!enchantment_glint_override]

tag @s add weapon_done

data modify entity @s drop_chances.mainhand set value 0.025
data modify entity @s drop_chances.offhand set value 0.0
data modify entity @s drop_chances.head set value 0.025

attribute @s max_health modifier add permadeath:kamikaze_zombie 1.5 add_multiplied_total
execute store result entity @s Health float 1 run attribute @s max_health get

data modify entity @s data.timer set value 0