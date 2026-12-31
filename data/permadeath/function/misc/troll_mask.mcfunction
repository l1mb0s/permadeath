#THIS IS PLAYERS ONLY
#default
item modify entity @s armor.head {type:"set_custom_model_data",strings:{values:["default"],mode:"replace_all"}}

#si esta agachado = concentrado
execute if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"flags":{is_sneaking:true}}} run item modify entity @s armor.head {type:"set_custom_model_data",strings:{values:["concentrated"],mode:"replace_all"}}

#si esta corrineiod = silly
execute if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"flags":{is_sprinting:true}}} run item modify entity @s armor.head {type:"set_custom_model_data",strings:{values:["silly"],mode:"replace_all"}}

#si le estan pegando = rage
execute as @s[nbt=!{HurtTime:0s}] run item modify entity @s armor.head {type:"set_custom_model_data",strings:{values:["raged"],mode:"replace_all"}}
