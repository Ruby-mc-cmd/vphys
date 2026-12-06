data modify storage ruby.vphys:w b2 set from storage ruby.vphys:w bx2[0]
execute if function ruby.vphys:internal/terrain_collision/gen/seam_inside run return run function ruby.vphys:internal/terrain_collision/seam_ext
data remove storage ruby.vphys:w bx2[0]
execute if data storage ruby.vphys:w bx2[0] run return run function ruby.vphys:internal/terrain_collision/seam_loop
return 0
