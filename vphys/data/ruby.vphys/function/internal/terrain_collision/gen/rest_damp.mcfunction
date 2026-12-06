data modify storage ruby.vphys:w o.v.x set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.x"},0.6f]}
data modify storage ruby.vphys:w o.v.y set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.y"},0.6f]}
data modify storage ruby.vphys:w o.v.z set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.z"},0.6f]}
data modify storage ruby.vphys:w o.w.x set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.x"},0.6f]}
data modify storage ruby.vphys:w o.w.y set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.y"},0.6f]}
data modify storage ruby.vphys:w o.w.z set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.z"},0.6f]}
execute store result score #vl ruby.vphys run compute default float {type:"length",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.x"},{type:"storage",storage:"ruby.vphys:w",path:"o.v.y"},{type:"storage",storage:"ruby.vphys:w",path:"o.v.z"}]} 10000
execute store result score #wl ruby.vphys run compute default float {type:"length",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.x"},{type:"storage",storage:"ruby.vphys:w",path:"o.w.y"},{type:"storage",storage:"ruby.vphys:w",path:"o.w.z"}]} 10000
