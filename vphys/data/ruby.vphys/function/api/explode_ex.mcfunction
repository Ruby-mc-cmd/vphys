data modify storage ruby.vphys:w xa set from storage ruby.vphys:config explode
$data modify storage ruby.vphys:w xa merge value $(args)
function ruby.vphys:internal/explosion/queue
