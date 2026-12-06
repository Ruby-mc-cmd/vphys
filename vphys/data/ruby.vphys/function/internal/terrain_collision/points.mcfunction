data modify storage ruby.vphys:w l set from storage ruby.vphys:w it[0]
function ruby.vphys:internal/terrain_collision/gen/point
data remove storage ruby.vphys:w it[0]
execute if data storage ruby.vphys:w it[0] run function ruby.vphys:internal/terrain_collision/points
