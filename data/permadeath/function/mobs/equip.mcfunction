#armadura
execute if entity @s[type=#permadeath:wears_armor,tag=!armor_done] run function permadeath:mobs/equip_armor

execute as @s[tag=weapon_done] run return 1
tag @s add weapon_done
#melee
execute if entity @s[type=#permadeath:weapon/sword_shovel] run loot replace entity @s weapon.mainhand loot permadeath:mobs/equipment/weapon/sword_shovel
execute if entity @s[type=#permadeath:weapon/sword] run loot replace entity @s weapon.mainhand loot permadeath:mobs/equipment/weapon/sword
execute if entity @s[type=#permadeath:weapon/axe] run loot replace entity @s weapon.mainhand loot permadeath:mobs/equipment/weapon/axe
execute if entity @s[type=piglin] run loot replace entity @s weapon.mainhand loot permadeath:mobs/equipment/weapon/piglin

#a distancia
execute if entity @s[type=#permadeath:uses_bow] run item modify entity @s weapon.mainhand permadeath:mobs/enchant
execute if entity @s[type=#permadeath:uses_crossbow,type=!piglin] run item modify entity @s weapon.mainhand permadeath:mobs/enchant
