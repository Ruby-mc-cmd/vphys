execute positioned ~ ~0.0078125 ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players add #emh ruby.vphys 8
execute positioned ~ ~0.0078125 ~ if entity @s[dx=0,dy=0,dz=0] run return run function ruby.vphys:internal/entity_contact/measure/h12
function ruby.vphys:internal/entity_contact/measure/h12
