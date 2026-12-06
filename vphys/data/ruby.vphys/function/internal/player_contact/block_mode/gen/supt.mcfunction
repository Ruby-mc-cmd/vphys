data modify storage ruby.vphys:w pl.e set compute default float {type:"div",left:{type:"storage",storage:"ruby.vphys:w",path:"pl.o"},right:{type:"max",inputs:[{type:"negate",input:{type:"storage",storage:"ruby.vphys:w",path:"pn.y"}},0.5f]}}
data modify storage ruby.vphys:w pl.t set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pl.e"},{type:"storage",storage:"ruby.vphys:w",path:"o.v.y"}]}
execute store result score #st1 ruby.vphys run compute default float {type:"storage",storage:"ruby.vphys:w",path:"pl.t"} 10000
execute store result score #gapf ruby.vphys run compute default float {type:"add",inputs:[{type:"negate",input:{type:"storage",storage:"ruby.vphys:w",path:"pl.e"}},{type:"storage",storage:"ruby.vphys:w",path:"pl.fp"}]} 10000
