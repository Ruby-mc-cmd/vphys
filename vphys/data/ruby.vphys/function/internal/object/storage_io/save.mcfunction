$data modify storage ruby.vphys:w o.id set value $(id)
$data modify storage ruby.vphys:db o."$(id)" set from storage ruby.vphys:w o
