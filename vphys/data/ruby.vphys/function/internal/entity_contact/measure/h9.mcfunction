execute positioned ~ ~0.03125 ~ if entity @s[dx=0,dy=0,dz=0] run scoreboard players add #emh ruby.vphys 32
execute positioned ~ ~0.03125 ~ if entity @s[dx=0,dy=0,dz=0] run return run function ruby.vphys:internal/entity_contact/measure/h10
function ruby.vphys:internal/entity_contact/measure/h10
