execute store result score #prot ruby.vphys run data get storage ruby.vphys:w o.prot
execute if score #prot ruby.vphys matches 1.. run function ruby.vphys:internal/terrain_collision/prot_tick
execute store result score #kc ruby.vphys run data get storage ruby.vphys:w o.kc
scoreboard players set #ks ruby.vphys 0
function ruby.vphys:internal/terrain_collision/gen/forces
function ruby.vphys:internal/fluid/check
function ruby.vphys:internal/terrain_collision/gen/integrate
execute if data storage ruby.vphys:w o.upr run function ruby.vphys:internal/terrain_collision/upright
execute if data storage ruby.vphys:w o.stp run data modify storage ruby.vphys:w sth set from storage ruby.vphys:w o.stp
data modify storage ruby.vphys:w contacts set value []
scoreboard players set #c0 ruby.vphys 0
scoreboard players set #c1 ruby.vphys 0
scoreboard players set #c2 ruby.vphys 0
scoreboard players set #c3 ruby.vphys 0
scoreboard players set #c4 ruby.vphys 0
scoreboard players set #c5 ruby.vphys 0
scoreboard players set #imp ruby.vphys 0
data remove storage ruby.vphys:w impom
data remove storage ruby.vphys:w impov
data remove storage ruby.vphys:w impoi
data modify storage ruby.vphys:w it set from storage ruby.vphys:w o.pts
function ruby.vphys:internal/terrain_collision/points
scoreboard players set #feb ruby.vphys 0
execute if data storage ruby.vphys:w o.el if data storage ruby.vphys:w contacts[0] run function ruby.vphys:internal/terrain_collision/gen/el_pre
execute if data storage ruby.vphys:w contacts[0] run function ruby.vphys:internal/terrain_collision/resolve
execute if score #feb ruby.vphys matches 1 run function ruby.vphys:internal/terrain_collision/gen/el_post
scoreboard players set #ccon ruby.vphys 0
execute store result score #nc ruby.vphys if data storage ruby.vphys:w contacts[]
execute if score #nc ruby.vphys matches 1..2 unless data storage ruby.vphys:w o.cb run function ruby.vphys:internal/terrain_collision/corner_pass
scoreboard players set #ocon ruby.vphys 0
scoreboard players set #onc ruby.vphys 0
scoreboard players set #supid ruby.vphys 0
function ruby.vphys:internal/object_collision/scan
execute store result storage ruby.vphys:w o.ks int 1 run scoreboard players get #ks ruby.vphys
execute if score #imp ruby.vphys >= #imp_ev ruby.vphys run function ruby.vphys:internal/terrain_collision/impact_a
execute if data storage ruby.vphys:w o.upr run function ruby.vphys:internal/terrain_collision/gen/upr_w
function ruby.vphys:internal/terrain_collision/post
