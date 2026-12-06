execute if score #upend ruby.vphys matches 0 run return 0
data modify storage ruby.vphys:w row set from storage ruby.vphys:w rowu
function ruby.vphys:internal/terrain_scan/rowu_reset
return 1
