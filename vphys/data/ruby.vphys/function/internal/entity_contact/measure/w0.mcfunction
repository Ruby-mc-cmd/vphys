execute positioned ~16 ~ ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players add #emw ruby.vphys 16384
execute positioned ~16 ~ ~ if entity @s[dx=0,dy=0,dz=0] run return run function ruby.vphys:internal/entity_contact/measure/w1
function ruby.vphys:internal/entity_contact/measure/w1
