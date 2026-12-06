execute store result storage ruby.vphys:w pcn float 1 run scoreboard players get #pcnt ruby.vphys
data modify storage ruby.vphys:w pc.x set compute default float {type:"div",left:{type:"storage",storage:"ruby.vphys:w",path:"pcs.x"},right:{type:"storage",storage:"ruby.vphys:w",path:"pcn"}}
data modify storage ruby.vphys:w pc.y set compute default float {type:"div",left:{type:"storage",storage:"ruby.vphys:w",path:"pcs.y"},right:{type:"storage",storage:"ruby.vphys:w",path:"pcn"}}
data modify storage ruby.vphys:w pc.z set compute default float {type:"div",left:{type:"storage",storage:"ruby.vphys:w",path:"pcs.z"},right:{type:"storage",storage:"ruby.vphys:w",path:"pcn"}}
