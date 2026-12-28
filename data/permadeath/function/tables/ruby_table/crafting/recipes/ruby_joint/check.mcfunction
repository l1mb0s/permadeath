execute if items block ~ ~ ~ container.10 * run return fail
data modify storage permadeath:temp tempRecipes set from storage permadeath:recipes ruby_table.ruby_joint
return run function permadeath:tables/ruby_table/crafting/match