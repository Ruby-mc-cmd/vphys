data modify storage ruby.vphys:w f.x set compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"Pw.x"},right:{type:"floor",input:{type:"storage",storage:"ruby.vphys:w",path:"Pw.x"}}}
data modify storage ruby.vphys:w f.y set compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"Pw.y"},right:{type:"floor",input:{type:"storage",storage:"ruby.vphys:w",path:"Pw.y"}}}
data modify storage ruby.vphys:w f.z set compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"Pw.z"},right:{type:"floor",input:{type:"storage",storage:"ruby.vphys:w",path:"Pw.z"}}}
data modify storage ruby.vphys:w bx set value []
data modify storage ruby.vphys:w bx append from storage ruby.vphys:w cell.s[]
data modify storage ruby.vphys:w bx append from storage ruby.vphys:w cell.u[]
scoreboard players set #found ruby.vphys 0
execute if data storage ruby.vphys:w bx[0] run function ruby.vphys:internal/terrain_collision/box_loop
