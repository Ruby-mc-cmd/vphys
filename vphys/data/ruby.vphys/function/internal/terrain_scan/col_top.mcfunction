scoreboard players operation #t ruby.vphys = #lye ruby.vphys
execute store result storage ruby.vphys:w sc.ly int 1 run scoreboard players add #t ruby.vphys 1
function ruby.vphys:internal/terrain_scan/col_top_m with storage ruby.vphys:w sc
function ruby.vphys:internal/terrain_scan/rowu_reset
