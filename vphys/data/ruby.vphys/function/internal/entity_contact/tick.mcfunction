execute as @e[type=!#ruby.vphys:no_contact,tag=!ruby.vphys.nocollide] at @s if entity @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,distance=..6] run function ruby.vphys:internal/entity_contact/one
