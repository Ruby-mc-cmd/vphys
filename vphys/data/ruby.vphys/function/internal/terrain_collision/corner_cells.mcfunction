data modify storage ruby.vphys:w k3 set from storage ruby.vphys:w cq[0].k
data remove storage ruby.vphys:w cell3
execute store success score #h3 ruby.vphys run function ruby.vphys:internal/terrain_lookup/get3 with storage ruby.vphys:w k3
execute if score #h3 ruby.vphys matches 1 run function ruby.vphys:internal/terrain_collision/corner_boxes
data remove storage ruby.vphys:w cq[0]
execute if data storage ruby.vphys:w cq[0] run function ruby.vphys:internal/terrain_collision/corner_cells
