data modify storage ruby.vphys:w a set value {item:"minecraft:stone",rot:[0.0f,0.0f,0.0f],size:[0.5f,0.5f,0.5f],mass:4.0f,gravity:9.8f,friction:0.5f,drag:0.6f}
data modify storage ruby.vphys:w h set value {}
$data modify storage ruby.vphys:w h merge value $(args)
data modify storage ruby.vphys:w a merge from storage ruby.vphys:w h
execute if data storage ruby.vphys:w h.block run data modify storage ruby.vphys:w a.bvis set value 1b
function ruby.vphys:internal/spawn/go
