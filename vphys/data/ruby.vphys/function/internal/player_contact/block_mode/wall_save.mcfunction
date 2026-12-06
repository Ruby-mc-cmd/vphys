execute if score #pjv ruby.vphys matches ..0 if score #pcv ruby.vphys matches ..9 run return 0
data modify storage ruby.vphys:w o.st set value 0
data modify storage ruby.vphys:w o.pp set value 1b
function ruby.vphys:internal/object/storage_io/save with storage ruby.vphys:w id
function ruby.vphys:internal/object/wake
