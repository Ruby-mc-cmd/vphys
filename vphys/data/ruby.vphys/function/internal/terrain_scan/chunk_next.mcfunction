function ruby.vphys:internal/terrain_scan/chunk_unforce with storage ruby.vphys:w ck
scoreboard players add #kcz ruby.vphys 1
execute if score #kcz ruby.vphys <= #kcz2 ruby.vphys run return run function ruby.vphys:internal/terrain_scan/chunk_init
scoreboard players operation #kcz ruby.vphys = #kcz1 ruby.vphys
scoreboard players add #kcx ruby.vphys 1
execute if score #kcx ruby.vphys <= #kcx2 ruby.vphys run return run function ruby.vphys:internal/terrain_scan/chunk_init
function ruby.vphys:internal/terrain_scan/finish
