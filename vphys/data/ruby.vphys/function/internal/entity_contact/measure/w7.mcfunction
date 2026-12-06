execute positioned ~0.125 ~ ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players add #emw ruby.vphys 128
execute positioned ~0.125 ~ ~ if entity @s[dx=0,dy=0,dz=0] run return run function ruby.vphys:internal/entity_contact/measure/w8
function ruby.vphys:internal/entity_contact/measure/w8
