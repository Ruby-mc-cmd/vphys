data modify storage ruby.vphys:w b2 set from storage ruby.vphys:w sbx[0]
execute if function ruby.vphys:internal/terrain_collision/gen/seam_inside run return run function ruby.vphys:internal/terrain_collision/gen/step_add
data remove storage ruby.vphys:w sbx[0]
execute if data storage ruby.vphys:w sbx[0] run return run function ruby.vphys:internal/terrain_collision/step_find
return 0
