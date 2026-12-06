function ruby.vphys:internal/object/compound/gen/off
data modify storage ruby.vphys:w cbe.pts append from storage ruby.vphys:w cbl
data modify storage ruby.vphys:w cbu append from storage ruby.vphys:w cbl
data remove storage ruby.vphys:w cbp[0]
execute if data storage ruby.vphys:w cbp[0] run function ruby.vphys:internal/object/compound/off_loop
