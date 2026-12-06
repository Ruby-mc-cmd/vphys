data modify storage ruby.vphys:w xq.t.x set from storage ruby.vphys:w pb.x
data modify storage ruby.vphys:w xq.t.y set from storage ruby.vphys:w pb.y
data modify storage ruby.vphys:w xq.t.z set from storage ruby.vphys:w pb.z
function ruby.vphys:internal/explosion/los
execute if score #xlc ruby.vphys matches 1 run return 0
data modify storage ruby.vphys:w xq.t.x set from storage ruby.vphys:w pb.x
data modify storage ruby.vphys:w xq.t.y set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pb.y"},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"ph.y"},0.8f]}]}
data modify storage ruby.vphys:w xq.t.z set from storage ruby.vphys:w pb.z
function ruby.vphys:internal/explosion/los
