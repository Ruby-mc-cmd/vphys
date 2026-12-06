data modify storage ruby.vphys:w xa set from storage ruby.vphys:config explode
$data modify storage ruby.vphys:w xa.power set value $(power)
$data modify storage ruby.vphys:w xa.r_obj set value $(r_obj)
$data modify storage ruby.vphys:w xa.r_player set value $(r_player)
function ruby.vphys:internal/explosion/queue
