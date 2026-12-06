$execute unless data storage ruby.vphys:db s."$(id)" run return run function ruby.vphys:internal/object/wake
$execute if data storage ruby.vphys:db s."$(id)".obj run return run function ruby.vphys:internal/object/storage_io/probe_obj with storage ruby.vphys:db s."$(id)"
$data modify storage ruby.vphys:w sk set from storage ruby.vphys:db s."$(id)"
data remove storage ruby.vphys:w cell
function ruby.vphys:internal/terrain_lookup/get with storage ruby.vphys:w sk
execute unless data storage ruby.vphys:w cell.s unless data storage ruby.vphys:w cell.u run function ruby.vphys:internal/object/wake
