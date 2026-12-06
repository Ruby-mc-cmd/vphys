scoreboard players set #pimpact ruby.vphys 1
execute if score #bdyn ruby.vphys matches 0 run scoreboard players set #bwake ruby.vphys 1
scoreboard players set #bdyn ruby.vphys 1
function ruby.vphys:internal/object_collision/rest_e
data modify storage ruby.vphys:w vnn set compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"vr.x"},{type:"storage",storage:"ruby.vphys:w",path:"pn.x"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"vr.y"},{type:"storage",storage:"ruby.vphys:w",path:"pn.y"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"vr.z"},{type:"storage",storage:"ruby.vphys:w",path:"pn.z"}]}]}
function ruby.vphys:internal/object_collision/gen/imp_dyn
