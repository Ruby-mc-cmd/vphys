scoreboard players operation #fcz ruby.vphys = #kcz1 ruby.vphys
function ruby.vphys:internal/terrain_scan/preload_z
scoreboard players add #fcx ruby.vphys 1
execute if score #fcx ruby.vphys <= #kcx2 ruby.vphys run function ruby.vphys:internal/terrain_scan/preload_x
