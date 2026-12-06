execute positioned ~ ~16 ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players add #emh ruby.vphys 16384
execute positioned ~ ~16 ~ if entity @s[dx=0,dy=0,dz=0] run return run function ruby.vphys:internal/entity_contact/measure/h1
function ruby.vphys:internal/entity_contact/measure/h1
