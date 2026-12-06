execute unless function ruby.vphys:internal/object_collision/gen/sat run return 0
execute store result score #pny ruby.vphys run compute default float {type:"storage",storage:"ruby.vphys:w",path:"pn.y"} 1000
scoreboard players set #pmode ruby.vphys 0
execute if score #pny ruby.vphys matches 500.. run scoreboard players set #pmode ruby.vphys 1
execute if score #pny ruby.vphys matches ..-500 run scoreboard players set #pmode ruby.vphys 2
function ruby.vphys:internal/object_collision/gen/inertia_b
data modify storage ruby.vphys:w pva set from storage ruby.vphys:w o.v
data modify storage ruby.vphys:w pvb set from storage ruby.vphys:w ob.v
scoreboard players set #bwake ruby.vphys 0
scoreboard players set #pimp ruby.vphys 0
scoreboard players set #pcnt ruby.vphys 0
data modify storage ruby.vphys:w pcs set value {x:0.0f,y:0.0f,z:0.0f}
data modify storage ruby.vphys:w pcl set value []
execute if score #pmode ruby.vphys matches 1 run function ruby.vphys:internal/object_collision/manifold
execute if score #pmode ruby.vphys matches 0 run data modify storage ruby.vphys:w it set from storage ruby.vphys:w ppa
execute if score #pmode ruby.vphys matches 0 if data storage ruby.vphys:w it[0] run function ruby.vphys:internal/object_collision/pts_a
execute if score #pmode ruby.vphys matches 0 run data modify storage ruby.vphys:w it set from storage ruby.vphys:w ppb
execute if score #pmode ruby.vphys matches 0 if data storage ruby.vphys:w it[0] run function ruby.vphys:internal/object_collision/pts_b
execute if score #pmode ruby.vphys matches 2 run return run scoreboard players add #ocon ruby.vphys 1
scoreboard players set #pimpact ruby.vphys 0
scoreboard players set #pbnc ruby.vphys 0
execute if score #pcnt ruby.vphys matches 1.. run function ruby.vphys:internal/object_collision/gen/centroid
execute if score #pcnt ruby.vphys matches 1.. if score #pcar ruby.vphys matches 0 run function ruby.vphys:internal/object_collision/gen/contact
execute if score #pcnt ruby.vphys matches 1.. if score #pcar ruby.vphys matches 1 run function ruby.vphys:internal/object_collision/gen/contact_plat
execute if score #pimpact ruby.vphys matches 0 if score #pcar ruby.vphys matches 1 if score #pmode ruby.vphys matches 1 run function ruby.vphys:internal/object_collision/gen/plat_drag
execute if score #pimpact ruby.vphys matches 0 if score #pbnc ruby.vphys matches 0 if score #pcnt ruby.vphys matches 1.. run function ruby.vphys:internal/object_collision/rest
execute if score #pimpact ruby.vphys matches 0 if score #pcar ruby.vphys matches 1 if score #pmode ruby.vphys matches 1 run function ruby.vphys:internal/object_collision/flat
execute if score #pcnt ruby.vphys matches 0 run function ruby.vphys:internal/object_collision/edge_contact
data modify storage ruby.vphys:w pbn set from storage ruby.vphys:w pn
scoreboard players remove #pd ruby.vphys 40
execute if score #pd ruby.vphys matches ..-1 run scoreboard players set #pd ruby.vphys 0
scoreboard players add #ocon ruby.vphys 1
execute if score #pcar ruby.vphys matches 1 run scoreboard players operation #ks ruby.vphys = @s ruby.vphys.id
execute if score #pcar ruby.vphys matches 0 if data storage ruby.vphys:w ob.ks run function ruby.vphys:internal/object_collision/ks
execute if score #pcar ruby.vphys matches 1 run scoreboard players set #onc ruby.vphys 1
execute if score #pd ruby.vphys matches 2001.. run scoreboard players set #pd ruby.vphys 2000
execute store result storage ruby.vphys:w pdep float 0.0001 run scoreboard players get #pd ruby.vphys
execute if score #pimp ruby.vphys > #imp ruby.vphys run function ruby.vphys:internal/object_collision/impom
scoreboard players operation #imp ruby.vphys > #pimp ruby.vphys
scoreboard players set #bdead ruby.vphys 0
scoreboard players operation #bsave ruby.vphys = #pimpact ruby.vphys
execute if score #pimp ruby.vphys >= #imp_ev ruby.vphys run function ruby.vphys:internal/object_collision/impact_b
execute if score #bdead ruby.vphys matches 1 run return 0
execute if score #pimpact ruby.vphys matches 1 run data modify storage ruby.vphys:w ob.st set value 0
execute if score #bsave ruby.vphys matches 1 run function ruby.vphys:internal/object/storage_io/save_b with storage ruby.vphys:w idb
execute if score #bwake ruby.vphys matches 1 run function ruby.vphys:internal/object/wake
execute if score #pmode ruby.vphys matches 1 run scoreboard players operation #supid ruby.vphys = @s ruby.vphys.id
execute if score #pmode ruby.vphys matches 1 if score #pcar ruby.vphys matches 1 run return run function ruby.vphys:internal/object_collision/gen/correct_plat
execute if score #pmode ruby.vphys matches 1 run return run function ruby.vphys:internal/object_collision/gen/correct_static
execute if score #pcar ruby.vphys matches 1 run return run function ruby.vphys:internal/object_collision/gen/correct_plat
execute if entity @s[tag=!ruby.vphys.sleep] run function ruby.vphys:internal/object_collision/gen/correct_dyn
execute if entity @s[tag=ruby.vphys.sleep] run function ruby.vphys:internal/object_collision/gen/correct_static
