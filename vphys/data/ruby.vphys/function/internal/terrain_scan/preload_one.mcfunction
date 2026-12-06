$execute store success score #t ruby.vphys run forceload query $(x) $(z)
$execute if score #t ruby.vphys matches 0 run forceload add $(x) $(z)
execute if score #t ruby.vphys matches 0 run data modify storage ruby.vphys:map sfl append from storage ruby.vphys:w fq
