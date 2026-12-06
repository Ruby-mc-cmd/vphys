data modify storage ruby.vphys:w xq.t.x set from storage ruby.vphys:w o.p.x
data modify storage ruby.vphys:w xq.t.y set from storage ruby.vphys:w o.p.y
data modify storage ruby.vphys:w xq.t.z set from storage ruby.vphys:w o.p.z
function ruby.vphys:internal/explosion/los
execute if score #xlc ruby.vphys matches 1 run return 0
data modify storage ruby.vphys:w xq.t.x set compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xq.cw.x"},0.9f]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.p.x"},0.1f]}]}
data modify storage ruby.vphys:w xq.t.y set compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xq.cw.y"},0.9f]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.p.y"},0.1f]}]}
data modify storage ruby.vphys:w xq.t.z set compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xq.cw.z"},0.9f]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.p.z"},0.1f]}]}
function ruby.vphys:internal/explosion/los
