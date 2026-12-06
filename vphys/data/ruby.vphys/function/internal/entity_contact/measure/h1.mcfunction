execute positioned ~ ~8 ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players add #emh ruby.vphys 8192
execute positioned ~ ~8 ~ if entity @s[dx=0,dy=0,dz=0] run return run function ruby.vphys:internal/entity_contact/measure/h2
function ruby.vphys:internal/entity_contact/measure/h2
