execute if score #face ruby.vphys matches 0 unless function ruby.vphys:internal/terrain_collision/gen/seam_n0 run return 0
execute if score #face ruby.vphys matches 1 unless function ruby.vphys:internal/terrain_collision/gen/seam_n1 run return 0
execute if score #face ruby.vphys matches 2 unless function ruby.vphys:internal/terrain_collision/gen/seam_n2 run return 0
execute if score #face ruby.vphys matches 3 unless function ruby.vphys:internal/terrain_collision/gen/seam_n3 run return 0
execute if score #face ruby.vphys matches 4 unless function ruby.vphys:internal/terrain_collision/gen/seam_n4 run return 0
execute if score #face ruby.vphys matches 5 unless function ruby.vphys:internal/terrain_collision/gen/seam_n5 run return 0
data remove storage ruby.vphys:w cell2
execute store success score #hit2 ruby.vphys run function ruby.vphys:internal/terrain_lookup/get2 with storage ruby.vphys:w k2
execute if score #hit2 ruby.vphys matches 0 run return 0
data modify storage ruby.vphys:w bx2 set value []
data modify storage ruby.vphys:w bx2 append from storage ruby.vphys:w cell2.s[]
data modify storage ruby.vphys:w bx2 append from storage ruby.vphys:w cell2.u[]
execute unless data storage ruby.vphys:w bx2[0] run return 0
return run function ruby.vphys:internal/terrain_collision/seam_loop
