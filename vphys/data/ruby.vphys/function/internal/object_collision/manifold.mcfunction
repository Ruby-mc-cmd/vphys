function ruby.vphys:internal/object_collision/gen/manifold_axes
scoreboard players set #mi ruby.vphys 0
scoreboard players operation #mx ruby.vphys = #ma0 ruby.vphys
execute if score #ma1 ruby.vphys > #mx ruby.vphys run scoreboard players set #mi ruby.vphys 1
scoreboard players operation #mx ruby.vphys > #ma1 ruby.vphys
execute if score #ma2 ruby.vphys > #mx ruby.vphys run scoreboard players set #mi ruby.vphys 2
scoreboard players operation #mx ruby.vphys > #ma2 ruby.vphys
scoreboard players set #mk ruby.vphys 0
scoreboard players operation #mx ruby.vphys = #mb0 ruby.vphys
execute if score #mb1 ruby.vphys > #mx ruby.vphys run scoreboard players set #mk ruby.vphys 1
scoreboard players operation #mx ruby.vphys > #mb1 ruby.vphys
execute if score #mb2 ruby.vphys > #mx ruby.vphys run scoreboard players set #mk ruby.vphys 2
scoreboard players operation #mx ruby.vphys > #mb2 ruby.vphys
execute if score #mi ruby.vphys matches 0 if score #mk ruby.vphys matches 0 run function ruby.vphys:internal/object_collision/gen/mf00
execute if score #mi ruby.vphys matches 0 if score #mk ruby.vphys matches 1 run function ruby.vphys:internal/object_collision/gen/mf01
execute if score #mi ruby.vphys matches 0 if score #mk ruby.vphys matches 2 run function ruby.vphys:internal/object_collision/gen/mf02
execute if score #mi ruby.vphys matches 1 if score #mk ruby.vphys matches 0 run function ruby.vphys:internal/object_collision/gen/mf10
execute if score #mi ruby.vphys matches 1 if score #mk ruby.vphys matches 1 run function ruby.vphys:internal/object_collision/gen/mf11
execute if score #mi ruby.vphys matches 1 if score #mk ruby.vphys matches 2 run function ruby.vphys:internal/object_collision/gen/mf12
execute if score #mi ruby.vphys matches 2 if score #mk ruby.vphys matches 0 run function ruby.vphys:internal/object_collision/gen/mf20
execute if score #mi ruby.vphys matches 2 if score #mk ruby.vphys matches 1 run function ruby.vphys:internal/object_collision/gen/mf21
execute if score #mi ruby.vphys matches 2 if score #mk ruby.vphys matches 2 run function ruby.vphys:internal/object_collision/gen/mf22
