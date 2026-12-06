execute positioned ~0.0078125 ~ ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players add #emw ruby.vphys 8
execute positioned ~0.0078125 ~ ~ if entity @s[dx=0,dy=0,dz=0] run return run function ruby.vphys:internal/entity_contact/measure/w12
function ruby.vphys:internal/entity_contact/measure/w12
