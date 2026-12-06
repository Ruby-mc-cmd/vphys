execute store result score #a ruby.vphys if entity @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,tag=!ruby.vphys.sleep]
execute store result score #b ruby.vphys if entity @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,tag=ruby.vphys.sleep]
tellraw @s [{"text":"[ruby.vphys] active: "},{"score":{"name":"#a","objective":"ruby.vphys"},"color":"yellow"},{"text":"  sleeping: "},{"score":{"name":"#b","objective":"ruby.vphys"},"color":"aqua"}]
