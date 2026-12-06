function ruby.vphys:internal/object_collision/gen/edge_point
scoreboard players set #pcnt ruby.vphys 1
data modify storage ruby.vphys:w pcl set value []
data modify storage ruby.vphys:w pcl append from storage ruby.vphys:w pc
data modify storage ruby.vphys:w pcs set from storage ruby.vphys:w pc
execute if score #pimpact ruby.vphys matches 0 if score #pcar ruby.vphys matches 0 run function ruby.vphys:internal/object_collision/gen/contact
execute if score #pimpact ruby.vphys matches 0 if score #pcar ruby.vphys matches 1 run function ruby.vphys:internal/object_collision/gen/contact_plat
execute if score #pimpact ruby.vphys matches 0 if score #pbnc ruby.vphys matches 0 run function ruby.vphys:internal/object_collision/rest
