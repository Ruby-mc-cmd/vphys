scoreboard players set #pimpact ruby.vphys 1
data modify storage ruby.vphys:w vnn set compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"vr.x"},{type:"storage",storage:"ruby.vphys:w",path:"pn.x"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"vr.y"},{type:"storage",storage:"ruby.vphys:w",path:"pn.y"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"vr.z"},{type:"storage",storage:"ruby.vphys:w",path:"pn.z"}]}]}
function ruby.vphys:internal/object_collision/gen/imp_dyn
