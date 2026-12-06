execute if data storage ruby.vphys:w a.scale run function ruby.vphys:internal/object/visual/scale
execute if data storage ruby.vphys:w a.offset run function ruby.vphys:internal/object/visual/offset_b
execute if data storage ruby.vphys:w a.block run data modify entity @s block_state set from storage ruby.vphys:w a.block
function ruby.vphys:internal/object/gen/block_vo
function ruby.vphys:internal/object/render
function ruby.vphys:internal/object/storage_io/save with storage ruby.vphys:w id
