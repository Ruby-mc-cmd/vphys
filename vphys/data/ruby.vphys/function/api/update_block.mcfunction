execute align xyz positioned ~0.5 ~0.5 ~0.5 summon minecraft:marker run function ruby.vphys:internal/api/update_marker
execute as @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,tag=ruby.vphys.sleep,distance=..6] run function ruby.vphys:internal/object/wake
