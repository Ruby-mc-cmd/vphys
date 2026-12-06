execute positioned ~0.25 ~ ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players add #emw ruby.vphys 256
execute positioned ~0.25 ~ ~ if entity @s[dx=0,dy=0,dz=0] run return run function ruby.vphys:internal/entity_contact/measure/w7
function ruby.vphys:internal/entity_contact/measure/w7
