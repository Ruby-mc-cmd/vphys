execute store result score #t ruby.vphys run compute default float {type:"length",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"ob.v.x"},{type:"storage",storage:"ruby.vphys:w",path:"ob.v.y"},{type:"storage",storage:"ruby.vphys:w",path:"ob.v.z"}]} 10000
execute if score #t ruby.vphys matches 300.. run return 1
return 0
