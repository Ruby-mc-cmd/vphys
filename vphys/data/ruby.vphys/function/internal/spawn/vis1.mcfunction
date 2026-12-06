execute store result storage ruby.vphys:w sp.v[0] float 0.0001 run data get storage ruby.vphys:w a.scale 10000
data modify storage ruby.vphys:w sp.v[1] set from storage ruby.vphys:w sp.v[0]
data modify storage ruby.vphys:w sp.v[2] set from storage ruby.vphys:w sp.v[0]
