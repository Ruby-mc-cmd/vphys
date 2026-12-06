execute store result storage ruby.vphys:w sp.s[0] float 0.0001 run data get storage ruby.vphys:w a.size 10000
data modify storage ruby.vphys:w sp.s[1] set from storage ruby.vphys:w sp.s[0]
data modify storage ruby.vphys:w sp.s[2] set from storage ruby.vphys:w sp.s[0]
