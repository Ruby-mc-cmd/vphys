execute if score @s ruby.vphys.id = #ggi ruby.vphys run return 0
execute store result storage ruby.vphys:w id.id int 1 run scoreboard players get @s ruby.vphys.id
function ruby.vphys:internal/object/storage_io/load with storage ruby.vphys:w id
execute unless data storage ruby.vphys:w o.R run return 0
function ruby.vphys:internal/player_contact/gen/sat
function ruby.vphys:internal/player_contact/gen/minax
execute if score #pd ruby.vphys matches ..50 run return 0
function ruby.vphys:internal/player_contact/gen/normal
execute store result score #isc ruby.vphys run compute default float {type:"abs",input:{type:"add",inputs:[{type:"mul",inputs:[{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"o.v.x"},right:{type:"storage",storage:"ruby.vphys:w",path:"pv.x"}},{type:"storage",storage:"ruby.vphys:w",path:"pn.x"}]},{type:"mul",inputs:[{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"o.v.y"},right:{type:"storage",storage:"ruby.vphys:w",path:"pv.y"}},{type:"storage",storage:"ruby.vphys:w",path:"pn.y"}]},{type:"mul",inputs:[{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"o.v.z"},right:{type:"storage",storage:"ruby.vphys:w",path:"pv.z"}},{type:"storage",storage:"ruby.vphys:w",path:"pn.z"}]}]}} 2000
scoreboard players operation #t ruby.vphys = #imp_ev ruby.vphys
scoreboard players operation #t ruby.vphys /= #50 ruby.vphys
execute if score #isc ruby.vphys >= #t ruby.vphys run function ruby.vphys:internal/impact/set
execute if score #isc ruby.vphys >= #t ruby.vphys as @e[tag=ruby.vphys.pcur,limit=1] run function ruby.vphys:internal/impact/set
function ruby.vphys:internal/player_contact/gen/pass
execute if score #emob ruby.vphys matches 0 if score #pvl ruby.vphys matches 100.. if score #pdv ruby.vphys matches ..-1 run return 0
execute store result score #t ruby.vphys run data get storage ruby.vphys:w pn.y 1000
execute if score #emob ruby.vphys matches 0 if score #t ruby.vphys matches ..-500 run return 0
execute store result storage ruby.vphys:w pdep float 0.0001 run scoreboard players get #pd ruby.vphys
function ruby.vphys:internal/player_contact/gen/contact
function ruby.vphys:internal/terrain_collision/gen/inertia
function ruby.vphys:internal/player_contact/gen/push
execute if score #emob ruby.vphys matches 1 run function ruby.vphys:internal/entity_contact/react
execute if score #pjv ruby.vphys matches ..0 if score #pcv ruby.vphys matches ..9 run return 0
data modify storage ruby.vphys:w o.st set value 0
data modify storage ruby.vphys:w o.pp set value 1b
function ruby.vphys:internal/object/storage_io/save with storage ruby.vphys:w id
function ruby.vphys:internal/object/wake
