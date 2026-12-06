data modify storage ruby.vphys:w a set value {item:{id:"minecraft:player_head",count:1},scale:1.0f,offset:[0.0f,0.25f,0.0f],rot:[0.0f,0.0f,0.0f],mass:4.0f,gravity:9.8f,friction:0.6f,drag:0.6f}
data modify storage ruby.vphys:w h set value {}
$data modify storage ruby.vphys:w h merge value $(args)
execute if data storage ruby.vphys:w h.name run data modify storage ruby.vphys:w a.item.components."minecraft:profile".name set from storage ruby.vphys:w h.name
execute unless data storage ruby.vphys:w h.name if entity @s[type=minecraft:player] run function ruby.vphys:internal/spawn/self_head
execute unless data storage ruby.vphys:w h.rot if entity @s run function ruby.vphys:internal/spawn/face
data modify storage ruby.vphys:w a merge from storage ruby.vphys:w h
data modify storage ruby.vphys:w sp.v set value [0.0f,0.0f,0.0f]
execute if data storage ruby.vphys:w a.scale[0] run function ruby.vphys:internal/spawn/vis3
execute unless data storage ruby.vphys:w a.scale[0] run function ruby.vphys:internal/spawn/vis1
data modify storage ruby.vphys:w a.scale set from storage ruby.vphys:w sp.v
execute unless data storage ruby.vphys:w h.size run function ruby.vphys:internal/spawn/head_size
function ruby.vphys:internal/spawn/go
