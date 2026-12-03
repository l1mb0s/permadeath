#si se rompio el bloque romper
execute unless block ~ ~ ~ minecraft:barrel{CustomName:"Mesa de herramientas"} run function permadeath:tables/tool_table/broken
execute unless block ~ ~ ~ minecraft:barrel{CustomName:"Mesa de herramientas"} run return 0

function permadeath:tables/tool_table/fill_slots