scoreboard players remove #budget ruby.vphys 111
data remove storage ruby.vphys:w sc.cell
function ruby.vphys:internal/block_shape/get
execute unless data storage ruby.vphys:w sc.cell run return 0
execute if data storage ruby.vphys:w sc.cell.up run function ruby.vphys:internal/terrain_scan/up
function ruby.vphys:internal/terrain_scan/save with storage ruby.vphys:w sc
