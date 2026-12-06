execute store result storage ruby.vphys:w kf.x float 1 run data get storage ruby.vphys:w k3.x
execute store result storage ruby.vphys:w kf.y float 1 run data get storage ruby.vphys:w k3.y
execute store result storage ruby.vphys:w kf.z float 1 run data get storage ruby.vphys:w k3.z
data modify storage ruby.vphys:w bx3 set value []
data modify storage ruby.vphys:w bx3 append from storage ruby.vphys:w cell3.s[]
data modify storage ruby.vphys:w bx3 append from storage ruby.vphys:w cell3.u[]
execute if data storage ruby.vphys:w bx3[0] run function ruby.vphys:internal/terrain_collision/corner_box_loop
