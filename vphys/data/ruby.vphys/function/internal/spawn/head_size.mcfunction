data modify storage ruby.vphys:w a.size set value [0.0f,0.0f,0.0f]
execute store result storage ruby.vphys:w a.size[0] float 0.0001 run data get storage ruby.vphys:w sp.v[0] 5000
execute store result storage ruby.vphys:w a.size[1] float 0.0001 run data get storage ruby.vphys:w sp.v[1] 5000
execute store result storage ruby.vphys:w a.size[2] float 0.0001 run data get storage ruby.vphys:w sp.v[2] 5000
