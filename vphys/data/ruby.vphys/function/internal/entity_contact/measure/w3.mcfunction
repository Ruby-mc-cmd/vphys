execute positioned ~2 ~ ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players add #emw ruby.vphys 2048
execute positioned ~2 ~ ~ if entity @s[dx=0,dy=0,dz=0] run return run function ruby.vphys:internal/entity_contact/measure/w4
function ruby.vphys:internal/entity_contact/measure/w4
