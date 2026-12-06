data modify storage ruby.vphys:w o.h.x set from storage ruby.vphys:w cbe.h.x
data modify storage ruby.vphys:w o.h.y set from storage ruby.vphys:w cbe.h.y
data modify storage ruby.vphys:w o.h.z set from storage ruby.vphys:w cbe.h.z
data modify storage ruby.vphys:w o.s.x set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"cbe.h.x"},2.0f]}
data modify storage ruby.vphys:w o.s.y set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"cbe.h.y"},2.0f]}
data modify storage ruby.vphys:w o.s.z set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"cbe.h.z"},2.0f]}
