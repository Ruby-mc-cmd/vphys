function ruby.vphys:internal/object/visual/item
data modify entity @s item_display set value "none"
data modify storage ruby.vphys:w o.vs set from storage ruby.vphys:w o.s
execute if data storage ruby.vphys:w a.scale run function ruby.vphys:internal/object/visual/scale
data modify storage ruby.vphys:w o.vo set value {x:0.0f,y:0.0f,z:0.0f}
execute if data storage ruby.vphys:w a.offset run function ruby.vphys:internal/object/visual/offset
