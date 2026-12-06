data modify storage ruby.vphys:w o.vs set value {x:1.0f,y:1.0f,z:1.0f}
execute unless data storage ruby.vphys:w a.scale run data modify storage ruby.vphys:w a.scale set from storage ruby.vphys:w a.size
execute if data storage ruby.vphys:w a.scale run function ruby.vphys:internal/object/visual/scale
data modify storage ruby.vphys:w o.vb set value {x:0.0f,y:0.0f,z:0.0f}
execute if data storage ruby.vphys:w a.offset run function ruby.vphys:internal/object/visual/offset_b
function ruby.vphys:internal/object/gen/block_vo
