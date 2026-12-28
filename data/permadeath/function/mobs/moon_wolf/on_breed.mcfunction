tag @s add moon_wolf

tag @n[type=minecraft:wolf,distance=..6,nbt={Age:5999},tag=moon_wolf] add temp_moon_wolf_parent_a
tag @n[type=minecraft:wolf,distance=..6,nbt={Age:5999},tag=!temp_moon_wolf_parent_a] add temp_moon_wolf_parent_b

data modify storage permadeath:temp parents_moon_blood set value [0,0]
data modify storage permadeath:temp parents_moon_blood[0] set from entity @n[tag=temp_moon_wolf_parent_a] data.moon_blood_percentage
data modify storage permadeath:temp parents_moon_blood[1] set from entity @n[tag=temp_moon_wolf_parent_b] data.moon_blood_percentage

tag @n[tag=temp_moon_wolf_parent_a] remove temp_moon_wolf_parent_a
tag @n[tag=temp_moon_wolf_parent_b] remove temp_moon_wolf_parent_b

data modify entity @s data.moon_blood_percentage set compute default float {type:"avg",inputs:[{type:"minecraft:storage",storage:"permadeath:temp",path:"parents_moon_blood[0]"},{type:"minecraft:storage",storage:"permadeath:temp",path:"parents_moon_blood[1]"}]}

function permadeath:mobs/moon_wolf/load