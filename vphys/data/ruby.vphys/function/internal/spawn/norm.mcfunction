data modify storage ruby.vphys:w sp.s set value [0.0f,0.0f,0.0f]
execute if data storage ruby.vphys:w a.size[0] run function ruby.vphys:internal/spawn/size3
execute unless data storage ruby.vphys:w a.size[0] run function ruby.vphys:internal/spawn/size1
data modify storage ruby.vphys:w a.size set from storage ruby.vphys:w sp.s
