$execute unless data storage ruby.vphys:w sup[0] run return run data modify storage ruby.vphys:db s."$(id)" set value {obj:0}
$execute if data storage ruby.vphys:w sup[0].obj run return run data modify storage ruby.vphys:db s."$(id)" set from storage ruby.vphys:w sup[0]
$data modify storage ruby.vphys:db s."$(id)" set from storage ruby.vphys:w sup[0].k
