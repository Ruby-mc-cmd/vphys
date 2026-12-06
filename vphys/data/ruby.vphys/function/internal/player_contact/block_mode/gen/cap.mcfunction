data modify storage ruby.vphys:w pl.dl.x set compute default float {type:"min",inputs:[{type:"max",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pl.dl.x"},-0.9f]},0.9f]}
data modify storage ruby.vphys:w pl.dl.y set compute default float {type:"min",inputs:[{type:"max",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pl.dl.y"},-0.9f]},0.9f]}
data modify storage ruby.vphys:w pl.dl.z set compute default float {type:"min",inputs:[{type:"max",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pl.dl.z"},-0.9f]},0.9f]}
data modify storage ruby.vphys:w pl.tot.x set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pl.dl.x"},{type:"storage",storage:"ruby.vphys:w",path:"pl.ff.x"}]}
data modify storage ruby.vphys:w pl.tot.y set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pl.dl.y"},{type:"storage",storage:"ruby.vphys:w",path:"pl.ff.y"}]}
data modify storage ruby.vphys:w pl.tot.z set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pl.dl.z"},{type:"storage",storage:"ruby.vphys:w",path:"pl.ff.z"}]}
data modify storage ruby.vphys:w pl.k2 set value 0.0f
execute if score @s ruby.vphys.md matches 2 run data modify storage ruby.vphys:w pl.k2 set value 1.0f
data modify storage ruby.vphys:w pl.q1.x set from storage ruby.vphys:w pl.dl.x
data modify storage ruby.vphys:w pl.q1.y set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pl.k2"},{type:"storage",storage:"ruby.vphys:w",path:"pl.dl.y"}]}
data modify storage ruby.vphys:w pl.q1.z set from storage ruby.vphys:w pl.dl.z
data modify storage ruby.vphys:w pl.e2.x set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pl.v0.x"},{type:"storage",storage:"ruby.vphys:w",path:"pl.ff.x"}]}
data modify storage ruby.vphys:w pl.e2.y set compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"sub",left:1.0f,right:{type:"storage",storage:"ruby.vphys:w",path:"pl.k2"}},{type:"storage",storage:"ruby.vphys:w",path:"pl.v0.y"}]},{type:"storage",storage:"ruby.vphys:w",path:"pl.ff.y"}]}
data modify storage ruby.vphys:w pl.e2.z set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pl.v0.z"},{type:"storage",storage:"ruby.vphys:w",path:"pl.ff.z"}]}
