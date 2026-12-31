execute on origin unless entity @s[distance=0..] run return fail
tag @s add lava_rod_bobber
execute on origin if items entity @s weapon.mainhand fishing_rod[enchantments~[{enchantments:["permadeath:lava_rod"]}]] run return run data modify entity @n[type=fishing_bobber,tag=lava_rod_bobber] data.lure set from entity @s SelectedItem.components."minecraft:enchantments"."permadeath:lava_rod"
data modify entity @n[type=fishing_bobber,tag=lava_rod_bobber] data.lure set from entity @s equipment.offhand.components."minecraft:enchantments"."permadeath:lava_rod"