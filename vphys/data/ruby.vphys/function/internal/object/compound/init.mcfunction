data modify storage ruby.vphys:w cbq set from storage ruby.vphys:w a.cb
data modify storage ruby.vphys:w o.cb set value []
data modify storage ruby.vphys:w cbu set value []
data modify storage ruby.vphys:w cbs set from storage ruby.vphys:w o.s
data modify storage ruby.vphys:w cbh set from storage ruby.vphys:w o.h
function ruby.vphys:internal/object/compound/loop
data modify storage ruby.vphys:w o.s set from storage ruby.vphys:w cbs
data modify storage ruby.vphys:w o.h set from storage ruby.vphys:w cbh
data modify storage ruby.vphys:w o.pts set from storage ruby.vphys:w cbu
