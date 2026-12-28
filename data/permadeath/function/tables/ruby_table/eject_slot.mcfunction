summon item ~ ~1 ~ {Tags:["eject"],PickupDelay:10s,Item:{id:"minecraft:barrier",count:1}}
$item replace entity @n[type=item,tag=eject,distance=..2] container.0 from block ~ ~ ~ container.$(slot)
tag @n[type=item,tag=eject,distance=..2] remove eject
$item replace block ~ ~ ~ container.$(slot) with air