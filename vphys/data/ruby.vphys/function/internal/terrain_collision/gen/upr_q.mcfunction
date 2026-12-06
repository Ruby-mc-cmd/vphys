data modify storage ruby.vphys:w up.s set compute default float {type:"div",left:{type:"storage",storage:"ruby.vphys:w",path:"o.R.a02"},right:{type:"max",inputs:[{type:"length",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a02"},{type:"storage",storage:"ruby.vphys:w",path:"o.R.a22"}]},0.000001f]}}
data modify storage ruby.vphys:w up.c set compute default float {type:"div",left:{type:"storage",storage:"ruby.vphys:w",path:"o.R.a22"},right:{type:"max",inputs:[{type:"length",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a02"},{type:"storage",storage:"ruby.vphys:w",path:"o.R.a22"}]},0.000001f]}}
execute store result score #t ruby.vphys run compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"up.c"},1.0f]} 100000
execute if score #t ruby.vphys matches ..0 run return run data modify storage ruby.vphys:w o.q set value {x:0.0f,y:1.0f,z:0.0f,w:0.0f}
data modify storage ruby.vphys:w up.l set compute default float {type:"length",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"up.s"},{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"up.c"},1.0f]}]}
data modify storage ruby.vphys:w o.q.x set value 0.0f
data modify storage ruby.vphys:w o.q.z set value 0.0f
data modify storage ruby.vphys:w o.q.y set compute default float {type:"div",left:{type:"storage",storage:"ruby.vphys:w",path:"up.s"},right:{type:"storage",storage:"ruby.vphys:w",path:"up.l"}}
data modify storage ruby.vphys:w o.q.w set compute default float {type:"div",left:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"up.c"},1.0f]},right:{type:"storage",storage:"ruby.vphys:w",path:"up.l"}}
