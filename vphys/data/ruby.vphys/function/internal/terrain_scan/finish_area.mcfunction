scoreboard players set #scanning ruby.vphys 0
execute as @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,tag=ruby.vphys.sleep] run function ruby.vphys:internal/object/wake
function ruby.vphys:internal/terrain_scan/report
