execute positioned ~ ~0.015625 ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players add #emh ruby.vphys 16
execute positioned ~ ~0.015625 ~ if entity @s[dx=0,dy=0,dz=0] run return run function ruby.vphys:internal/entity_contact/measure/h11
function ruby.vphys:internal/entity_contact/measure/h11
