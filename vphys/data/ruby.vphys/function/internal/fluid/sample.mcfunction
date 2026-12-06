$execute if score #fs ruby.vphys matches 0 positioned ~ ~$(d3) ~ if block ~ ~ ~ #ruby.vphys:liquid run function ruby.vphys:internal/fluid/top {y:"y3"}
$execute if score #fs ruby.vphys matches 0 positioned ~ ~$(d2) ~ if block ~ ~ ~ #ruby.vphys:liquid run function ruby.vphys:internal/fluid/top {y:"y2"}
$execute if score #fs ruby.vphys matches 0 positioned ~ ~$(d1) ~ if block ~ ~ ~ #ruby.vphys:liquid run function ruby.vphys:internal/fluid/top {y:"y1"}
$execute if score #fs ruby.vphys matches 0 positioned ~ ~$(d0) ~ if block ~ ~ ~ #ruby.vphys:liquid run function ruby.vphys:internal/fluid/top {y:"y0"}
$execute positioned ~ ~$(d0) ~ if block ~ ~ ~ minecraft:lava run scoreboard players add #fv ruby.vphys 1
$execute positioned ~ ~$(d1) ~ if block ~ ~ ~ minecraft:lava run scoreboard players add #fv ruby.vphys 1
$execute positioned ~ ~$(d2) ~ if block ~ ~ ~ minecraft:lava run scoreboard players add #fv ruby.vphys 1
$execute positioned ~ ~$(d3) ~ if block ~ ~ ~ minecraft:lava run scoreboard players add #fv ruby.vphys 1
$execute positioned ~ ~$(d0) ~ if block ~ ~ ~ minecraft:water run function ruby.vphys:internal/fluid/flow
$execute positioned ~ ~$(d0) ~ if block ~ ~ ~ #ruby.vphys:water run scoreboard players add #fw ruby.vphys 1
$execute positioned ~ ~$(d1) ~ if block ~ ~ ~ #ruby.vphys:water run scoreboard players add #fw ruby.vphys 1
$execute positioned ~ ~$(d2) ~ if block ~ ~ ~ #ruby.vphys:water run scoreboard players add #fw ruby.vphys 1
$execute positioned ~ ~$(d3) ~ if block ~ ~ ~ #ruby.vphys:water run scoreboard players add #fw ruby.vphys 1
