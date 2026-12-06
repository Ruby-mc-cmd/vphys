execute if score #scanning ruby.vphys matches 2 run return run function ruby.vphys:internal/terrain_scan/chunk_scan_a
execute if score #cchk ruby.vphys matches 0 run function ruby.vphys:internal/terrain_scan/chunk_air
execute if score #pause ruby.vphys matches 1 run return 0
execute unless score #phase ruby.vphys matches 1 run return 0
function ruby.vphys:internal/terrain_scan/col_go
