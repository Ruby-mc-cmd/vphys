scoreboard players operation #t ruby.vphys = #gs4 ruby.vphys
scoreboard players operation #t ruby.vphys /= #gn4 ruby.vphys
execute store result storage ruby.vphys:w gqa float 0.0001 run scoreboard players get #t ruby.vphys
execute store result score #q ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"gqa"},{type:"storage",storage:"ruby.vphys:w",path:"o.R.a20"}]} 10000
scoreboard players operation #q ruby.vphys > #gl40 ruby.vphys
scoreboard players operation #q ruby.vphys < #gh40 ruby.vphys
execute store result storage ruby.vphys:w gql.x float 0.0001 run scoreboard players get #q ruby.vphys
execute store result score #q ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"gqa"},{type:"storage",storage:"ruby.vphys:w",path:"o.R.a21"}]} 10000
scoreboard players operation #q ruby.vphys > #gl41 ruby.vphys
scoreboard players operation #q ruby.vphys < #gh41 ruby.vphys
execute store result storage ruby.vphys:w gql.y float 0.0001 run scoreboard players get #q ruby.vphys
execute store result score #q ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"gqa"},{type:"storage",storage:"ruby.vphys:w",path:"o.R.a22"}]} 10000
scoreboard players operation #q ruby.vphys > #gl42 ruby.vphys
scoreboard players operation #q ruby.vphys < #gh42 ruby.vphys
execute store result storage ruby.vphys:w gql.z float 0.0001 run scoreboard players get #q ruby.vphys
data modify storage ruby.vphys:w c.r.x set compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a00"},{type:"storage",storage:"ruby.vphys:w",path:"gql.x"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a01"},{type:"storage",storage:"ruby.vphys:w",path:"gql.y"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a02"},{type:"storage",storage:"ruby.vphys:w",path:"gql.z"}]}]}
data modify storage ruby.vphys:w c.r.y set compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a10"},{type:"storage",storage:"ruby.vphys:w",path:"gql.x"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a11"},{type:"storage",storage:"ruby.vphys:w",path:"gql.y"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a12"},{type:"storage",storage:"ruby.vphys:w",path:"gql.z"}]}]}
data modify storage ruby.vphys:w c.r.z set compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a20"},{type:"storage",storage:"ruby.vphys:w",path:"gql.x"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a21"},{type:"storage",storage:"ruby.vphys:w",path:"gql.y"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a22"},{type:"storage",storage:"ruby.vphys:w",path:"gql.z"}]}]}
function ruby.vphys:internal/terrain_collision/gen/contact/f4
