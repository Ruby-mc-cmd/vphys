execute positioned ~1 ~ ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players add #emw ruby.vphys 1024
execute positioned ~1 ~ ~ if entity @s[dx=0,dy=0,dz=0] run return run function ruby.vphys:internal/entity_contact/measure/w5
function ruby.vphys:internal/entity_contact/measure/w5
