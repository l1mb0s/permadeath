#MESA DE HERRAMIENTAS
execute as @s[type=armor_stand,tag=tool_table] run function permadeath:tables/tool_table/convert
execute as @s[type=item_display,tag=tool_table] run function permadeath:tables/tool_table/tick

#MESA DE RUBÍ
execute as @s[type=armor_stand,tag=ruby_table] run function permadeath:tables/ruby_table/convert
execute as @s[type=item_display,tag=ruby_table] run function permadeath:tables/ruby_table/tick