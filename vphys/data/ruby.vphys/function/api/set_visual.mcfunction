execute unless entity @s[type=#ruby.vphys:body,tag=ruby.vphys.obj] run return fail
data modify storage ruby.vphys:w a set value {}
$data modify storage ruby.vphys:w a merge value $(args)
execute store result storage ruby.vphys:w id.id int 1 run scoreboard players get @s ruby.vphys.id
function ruby.vphys:internal/object/storage_io/load with storage ruby.vphys:w id
execute if entity @s[type=minecraft:block_display] if data storage ruby.vphys:w o.vb run return run function ruby.vphys:internal/object/visual/set_block
execute unless entity @s[type=minecraft:item_display] run return fail
execute unless data storage ruby.vphys:w o.vs run data modify storage ruby.vphys:w o.vs set from storage ruby.vphys:w o.s
execute unless data storage ruby.vphys:w o.vo run data modify storage ruby.vphys:w o.vo set value {x:0.0f,y:0.0f,z:0.0f}
execute if data storage ruby.vphys:w a.scale run function ruby.vphys:internal/object/visual/scale
execute if data storage ruby.vphys:w a.offset run function ruby.vphys:internal/object/visual/offset
execute if data storage ruby.vphys:w a.item run function ruby.vphys:internal/object/visual/item
function ruby.vphys:internal/object/render
function ruby.vphys:internal/object/storage_io/save with storage ruby.vphys:w id
