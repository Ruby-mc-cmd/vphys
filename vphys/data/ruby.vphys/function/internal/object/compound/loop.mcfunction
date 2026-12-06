data modify storage ruby.vphys:w cbe set value {pts:[]}
data modify storage ruby.vphys:w cbe.c set from storage ruby.vphys:w cbq[0].c
data modify storage ruby.vphys:w cbe.h set from storage ruby.vphys:w cbq[0].h
function ruby.vphys:internal/object/compound/gen/size
data modify storage ruby.vphys:w o.pts set value []
function ruby.vphys:internal/object/points/start
data modify storage ruby.vphys:w cbp set from storage ruby.vphys:w o.pts
execute if data storage ruby.vphys:w cbp[0] run function ruby.vphys:internal/object/compound/off_loop
data modify storage ruby.vphys:w o.cb append from storage ruby.vphys:w cbe
data remove storage ruby.vphys:w cbq[0]
execute if data storage ruby.vphys:w cbq[0] run function ruby.vphys:internal/object/compound/loop
