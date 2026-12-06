execute if score #fpre ruby.vphys matches 1 run return 0
$execute store success score #wasforced ruby.vphys run forceload query $(x) $(z)
$execute if score #wasforced ruby.vphys matches 0 run forceload add $(x) $(z)
