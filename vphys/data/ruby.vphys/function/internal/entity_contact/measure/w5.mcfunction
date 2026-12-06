execute positioned ~0.5 ~ ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players add #emw ruby.vphys 512
execute positioned ~0.5 ~ ~ if entity @s[dx=0,dy=0,dz=0] run return run function ruby.vphys:internal/entity_contact/measure/w6
function ruby.vphys:internal/entity_contact/measure/w6
