execute if score #phase ruby.vphys matches 0 run function ruby.vphys:internal/terrain_scan/chunk_load
execute if score #phase ruby.vphys matches 1 run function ruby.vphys:internal/terrain_scan/chunk_scan
execute if score #pause ruby.vphys matches 1 run return run function ruby.vphys:internal/terrain_scan/wait
execute if score #phase ruby.vphys matches 2 run function ruby.vphys:internal/terrain_scan/chunk_next
execute if score #scanning ruby.vphys matches 1.. if score #budget ruby.vphys matches 1.. run function ruby.vphys:internal/terrain_scan/work
