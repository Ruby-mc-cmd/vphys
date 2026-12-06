$execute if score #zero ruby.vphys matches $(obj) run return 0
$execute at @s unless entity @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,distance=..8,scores={ruby.vphys.id=$(obj)}] run return run function ruby.vphys:internal/object/wake
$execute at @s if entity @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,tag=!ruby.vphys.sleep,distance=..8,scores={ruby.vphys.id=$(obj)}] run function ruby.vphys:internal/object/wake
