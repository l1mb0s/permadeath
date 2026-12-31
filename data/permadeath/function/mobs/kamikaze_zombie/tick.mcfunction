#+1 al timer cada tick
data modify storage permadeath:temp kamikaze_zombie.timer set from entity @s data.timer
data modify entity @s data.timer set compute default integer {type:"add",inputs:[1,{type:"storage",storage:"permadeath:temp",path:"kamikaze_zombie.timer",fallback:0}]}

#si el timer es negativo está en modo tnt
execute if predicate {type:"int_value_check",test:{max:-1},value:{type:"storage",storage:"permadeath:temp",path:"kamikaze_zombie.timer",fallback:0}} run return run function permadeath:mobs/kamikaze_zombie/tnt_mode

#default
item modify entity @s armor.head {type:"set_custom_model_data",strings:{values:["default"],mode:"replace_all"}}
#si se esta moviendo = concentrao
data modify storage permadeath:temp kamikaze_zombie.motion set from entity @s Motion
execute if predicate {type:"any_of",terms:[{type:"float_value_check",value:{type:"abs",input:{type:"storage",storage:"permadeath:temp",path:"kamikaze_zombie.motion[0]",fallback:0}},test:{min:0.01}},{type:"float_value_check",value:{type:"abs",input:{type:"storage",storage:"permadeath:temp",path:"kamikaze_zombie.motion[1]",fallback:0}},test:{min:0.1}},{type:"float_value_check",value:{type:"abs",input:{type:"storage",storage:"permadeath:temp",path:"kamikaze_zombie.motion[2]",fallback:0}},test:{min:0.01}}]} run item modify entity @s armor.head {type:"set_custom_model_data",strings:{values:["concentrated"],mode:"replace_all"}}
#si le estan pegando = rage
execute as @s[nbt=!{HurtTime:0s}] run item modify entity @s armor.head {type:"set_custom_model_data",strings:{values:["raged"],mode:"replace_all"}}



#si el timer es mayor a 2 segundos
execute if predicate {type:"int_value_check",test:{max:40},value:{type:"storage",storage:"permadeath:temp",path:"kamikaze_zombie.timer",fallback:0}} run return 1

#si tiene un enemigo, 25% de probabilidad de activar el modo tnt
execute on target as @n[type=zombie,tag=kamikaze_zombie] if predicate {type:"random_chance",chance:.25} run return run data modify entity @s data.timer set compute default integer {type:"uniform",min:-100,max:-40}
#sino, solo un 1% (no por ahora)
#execute if predicate {type:"random_chance",chance:0.01} run return run data modify entity @s data.timer set compute default integer {type:"uniform",min:-100,max:-40}
#si falló, volver a 0
data modify entity @s data.timer set value 0