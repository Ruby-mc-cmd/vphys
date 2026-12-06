execute positioned ~ ~0.0625 ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players add #emh ruby.vphys 64
execute positioned ~ ~0.0625 ~ if entity @s[dx=0,dy=0,dz=0] run return run function ruby.vphys:internal/entity_contact/measure/h9
function ruby.vphys:internal/entity_contact/measure/h9
