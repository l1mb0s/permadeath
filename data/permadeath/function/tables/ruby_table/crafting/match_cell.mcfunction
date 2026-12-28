$execute if data storage permadeath:temp {cell:{id:"air"}} run return run execute unless items block ~ ~ ~ container.$(slot) *
$execute if items block ~ ~ ~ container.$(slot) $(id) run return 1
return fail