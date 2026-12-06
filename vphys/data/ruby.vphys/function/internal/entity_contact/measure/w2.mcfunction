execute positioned ~4 ~ ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players add #emw ruby.vphys 4096
execute positioned ~4 ~ ~ if entity @s[dx=0,dy=0,dz=0] run return run function ruby.vphys:internal/entity_contact/measure/w3
function ruby.vphys:internal/entity_contact/measure/w3
