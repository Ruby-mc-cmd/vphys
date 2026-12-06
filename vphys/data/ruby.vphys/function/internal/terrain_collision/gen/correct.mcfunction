data modify storage ruby.vphys:w o.p.x set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.p.x"},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"cor.x"},0.8f]}]}
data modify storage ruby.vphys:w o.p.y set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.p.y"},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"cor.y"},0.8f]}]}
data modify storage ruby.vphys:w o.p.z set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.p.z"},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"cor.z"},0.8f]}]}
data modify storage ruby.vphys:w o.w.x set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.x"},0.94f]}
data modify storage ruby.vphys:w o.w.y set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.y"},0.94f]}
data modify storage ruby.vphys:w o.w.z set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.z"},0.94f]}
