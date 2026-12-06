execute store result score #r0 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.x"},right:{type:"storage",storage:"ruby.vphys:w",path:"b.a"}} 10000
execute store result score #r1 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"b.d"},right:{type:"storage",storage:"ruby.vphys:w",path:"f.x"}} 10000
execute store result score #r2 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.y"},right:{type:"storage",storage:"ruby.vphys:w",path:"b.b"}} 10000
execute store result score #r3 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"b.e"},right:{type:"storage",storage:"ruby.vphys:w",path:"f.y"}} 10000
execute store result score #r4 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.z"},right:{type:"storage",storage:"ruby.vphys:w",path:"b.c"}} 10000
execute store result score #r5 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"b.f"},right:{type:"storage",storage:"ruby.vphys:w",path:"f.z"}} 10000
execute if score #r0 ruby.vphys matches ..0 run return 0
execute if score #r1 ruby.vphys matches ..0 run return 0
execute if score #r2 ruby.vphys matches ..0 run return 0
execute if score #r3 ruby.vphys matches ..0 run return 0
execute if score #r4 ruby.vphys matches ..0 run return 0
execute if score #r5 ruby.vphys matches ..0 run return 0
scoreboard players operation #d0 ruby.vphys = #r0 ruby.vphys
scoreboard players operation #d1 ruby.vphys = #r1 ruby.vphys
scoreboard players operation #d2 ruby.vphys = #r2 ruby.vphys
scoreboard players operation #d3 ruby.vphys = #r3 ruby.vphys
scoreboard players operation #d4 ruby.vphys = #r4 ruby.vphys
scoreboard players operation #d5 ruby.vphys = #r5 ruby.vphys
execute if data storage ruby.vphys:w cell.o{xn:0b} run scoreboard players add #d0 ruby.vphys 10000
execute if data storage ruby.vphys:w cell.o{xp:0b} run scoreboard players add #d1 ruby.vphys 10000
execute if data storage ruby.vphys:w cell.o{yn:0b} run scoreboard players add #d2 ruby.vphys 10000
execute if data storage ruby.vphys:w cell.o{yp:0b} run scoreboard players add #d3 ruby.vphys 10000
execute if data storage ruby.vphys:w cell.o{zn:0b} run scoreboard players add #d4 ruby.vphys 10000
execute if data storage ruby.vphys:w cell.o{zp:0b} run scoreboard players add #d5 ruby.vphys 10000
execute if data storage ruby.vphys:w b{g:1b} run scoreboard players add #d2 ruby.vphys 10000
execute store result score #en0 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"b.a"},right:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.x"},right:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.x"},{type:"sub",left:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.y"},{type:"storage",storage:"ruby.vphys:w",path:"r.z"}]},right:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.z"},{type:"storage",storage:"ruby.vphys:w",path:"r.y"}]}}]}}} 10000
execute store result score #en1 ruby.vphys run compute default float {type:"sub",left:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.x"},right:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.x"},{type:"sub",left:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.y"},{type:"storage",storage:"ruby.vphys:w",path:"r.z"}]},right:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.z"},{type:"storage",storage:"ruby.vphys:w",path:"r.y"}]}}]}},right:{type:"storage",storage:"ruby.vphys:w",path:"b.d"}} 10000
execute store result score #en2 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"b.b"},right:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.y"},right:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.y"},{type:"sub",left:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.z"},{type:"storage",storage:"ruby.vphys:w",path:"r.x"}]},right:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.x"},{type:"storage",storage:"ruby.vphys:w",path:"r.z"}]}}]}}} 10000
execute store result score #en3 ruby.vphys run compute default float {type:"sub",left:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.y"},right:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.y"},{type:"sub",left:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.z"},{type:"storage",storage:"ruby.vphys:w",path:"r.x"}]},right:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.x"},{type:"storage",storage:"ruby.vphys:w",path:"r.z"}]}}]}},right:{type:"storage",storage:"ruby.vphys:w",path:"b.e"}} 10000
execute store result score #en4 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"b.c"},right:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.z"},right:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.z"},{type:"sub",left:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.x"},{type:"storage",storage:"ruby.vphys:w",path:"r.y"}]},right:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.y"},{type:"storage",storage:"ruby.vphys:w",path:"r.x"}]}}]}}} 10000
execute store result score #en5 ruby.vphys run compute default float {type:"sub",left:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.z"},right:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.z"},{type:"sub",left:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.x"},{type:"storage",storage:"ruby.vphys:w",path:"r.y"}]},right:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.y"},{type:"storage",storage:"ruby.vphys:w",path:"r.x"}]}}]}},right:{type:"storage",storage:"ruby.vphys:w",path:"b.f"}} 10000
scoreboard players set #enc ruby.vphys 0
execute if score #en0 ruby.vphys matches 0.. run scoreboard players add #enc ruby.vphys 1
execute if score #en1 ruby.vphys matches 0.. run scoreboard players add #enc ruby.vphys 1
execute if score #en2 ruby.vphys matches 0.. run scoreboard players add #enc ruby.vphys 1
execute if score #en3 ruby.vphys matches 0.. run scoreboard players add #enc ruby.vphys 1
execute if score #en4 ruby.vphys matches 0.. run scoreboard players add #enc ruby.vphys 1
execute if score #en5 ruby.vphys matches 0.. run scoreboard players add #enc ruby.vphys 1
execute if score #enc ruby.vphys matches 1.. if score #en0 ruby.vphys matches ..-1 run scoreboard players add #d0 ruby.vphys 5000
execute if score #enc ruby.vphys matches 1.. if score #en1 ruby.vphys matches ..-1 run scoreboard players add #d1 ruby.vphys 5000
execute if score #enc ruby.vphys matches 1.. if score #en2 ruby.vphys matches ..-1 run scoreboard players add #d2 ruby.vphys 5000
execute if score #enc ruby.vphys matches 1.. if score #en3 ruby.vphys matches ..-1 run scoreboard players add #d3 ruby.vphys 5000
execute if score #enc ruby.vphys matches 1.. if score #en4 ruby.vphys matches ..-1 run scoreboard players add #d4 ruby.vphys 5000
execute if score #enc ruby.vphys matches 1.. if score #en5 ruby.vphys matches ..-1 run scoreboard players add #d5 ruby.vphys 5000
execute if score #enc ruby.vphys matches 0 if score #r3 ruby.vphys matches ..2500 unless data storage ruby.vphys:w cell.o{yp:0b} run scoreboard players remove #d3 ruby.vphys 3000
execute if score #en3 ruby.vphys matches 0.. if score #r3 ruby.vphys matches ..2500 run scoreboard players remove #d3 ruby.vphys 3000
execute if score #enc ruby.vphys matches 1.. if score #vx ruby.vphys matches 30.. run scoreboard players add #d1 ruby.vphys 5000
execute if score #enc ruby.vphys matches 1.. if score #vx ruby.vphys matches ..-30 run scoreboard players add #d0 ruby.vphys 5000
execute if score #enc ruby.vphys matches 1.. if score #vy ruby.vphys matches 30.. run scoreboard players add #d3 ruby.vphys 5000
execute if score #enc ruby.vphys matches 1.. if score #vy ruby.vphys matches ..-30 run scoreboard players add #d2 ruby.vphys 5000
execute if score #enc ruby.vphys matches 1.. if score #vz ruby.vphys matches 30.. run scoreboard players add #d5 ruby.vphys 5000
execute if score #enc ruby.vphys matches 1.. if score #vz ruby.vphys matches ..-30 run scoreboard players add #d4 ruby.vphys 5000
execute store result score #cq0 ruby.vphys run compute default float {type:"sub",left:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.x"},right:{type:"storage",storage:"ruby.vphys:w",path:"r.x"}},right:{type:"storage",storage:"ruby.vphys:w",path:"b.a"}} 10000
execute store result score #cq1 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"b.d"},right:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.x"},right:{type:"storage",storage:"ruby.vphys:w",path:"r.x"}}} 10000
execute store result score #cq2 ruby.vphys run compute default float {type:"sub",left:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.y"},right:{type:"storage",storage:"ruby.vphys:w",path:"r.y"}},right:{type:"storage",storage:"ruby.vphys:w",path:"b.b"}} 10000
execute store result score #cq3 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"b.e"},right:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.y"},right:{type:"storage",storage:"ruby.vphys:w",path:"r.y"}}} 10000
execute store result score #cq4 ruby.vphys run compute default float {type:"sub",left:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.z"},right:{type:"storage",storage:"ruby.vphys:w",path:"r.z"}},right:{type:"storage",storage:"ruby.vphys:w",path:"b.c"}} 10000
execute store result score #cq5 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"b.f"},right:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"f.z"},right:{type:"storage",storage:"ruby.vphys:w",path:"r.z"}}} 10000
execute if score #cq0 ruby.vphys matches ..0 run scoreboard players add #d1 ruby.vphys 10000
execute if score #cq1 ruby.vphys matches ..0 run scoreboard players add #d0 ruby.vphys 10000
execute if score #cq2 ruby.vphys matches ..0 run scoreboard players add #d3 ruby.vphys 10000
execute if score #cq3 ruby.vphys matches ..0 run scoreboard players add #d2 ruby.vphys 10000
execute if score #cq4 ruby.vphys matches ..0 run scoreboard players add #d5 ruby.vphys 10000
execute if score #cq5 ruby.vphys matches ..0 run scoreboard players add #d4 ruby.vphys 10000
execute if data storage ruby.vphys:w o.stp run function ruby.vphys:internal/terrain_collision/gen/step
function ruby.vphys:internal/terrain_collision/pick_face
scoreboard players set #try ruby.vphys 0
scoreboard players set #sf1 ruby.vphys -1
scoreboard players set #sf2 ruby.vphys -1
function ruby.vphys:internal/terrain_collision/seam_try
execute if score #face ruby.vphys matches 0 run scoreboard players operation #depth ruby.vphys = #r0 ruby.vphys
execute if score #face ruby.vphys matches 1 run scoreboard players operation #depth ruby.vphys = #r1 ruby.vphys
execute if score #face ruby.vphys matches 2 run scoreboard players operation #depth ruby.vphys = #r2 ruby.vphys
execute if score #face ruby.vphys matches 3 run scoreboard players operation #depth ruby.vphys = #r3 ruby.vphys
execute if score #face ruby.vphys matches 4 run scoreboard players operation #depth ruby.vphys = #r4 ruby.vphys
execute if score #face ruby.vphys matches 5 run scoreboard players operation #depth ruby.vphys = #r5 ruby.vphys
execute if score #depth ruby.vphys matches 5000.. run function ruby.vphys:internal/terrain_collision/corner_escape
scoreboard players remove #depth ruby.vphys 10
execute if score #depth ruby.vphys matches ..-1 run scoreboard players set #depth ruby.vphys 0
execute if score #depth ruby.vphys matches 3501.. run scoreboard players set #depth ruby.vphys 3500
scoreboard players set #found ruby.vphys 1
data modify storage ruby.vphys:w c set value {}
data modify storage ruby.vphys:w c.r set from storage ruby.vphys:w r
data modify storage ruby.vphys:w c.l set from storage ruby.vphys:w l
data modify storage ruby.vphys:w c.k set from storage ruby.vphys:w k
execute store result storage ruby.vphys:w c.f int 1 run scoreboard players get #face ruby.vphys
data modify storage ruby.vphys:w contacts append from storage ruby.vphys:w c
execute if score #face ruby.vphys matches 0 run scoreboard players operation #c0 ruby.vphys > #depth ruby.vphys
execute if score #face ruby.vphys matches 1 run scoreboard players operation #c1 ruby.vphys > #depth ruby.vphys
execute if score #face ruby.vphys matches 2 run scoreboard players operation #c2 ruby.vphys > #depth ruby.vphys
execute if score #face ruby.vphys matches 3 run scoreboard players operation #c3 ruby.vphys > #depth ruby.vphys
execute if score #face ruby.vphys matches 4 run scoreboard players operation #c4 ruby.vphys > #depth ruby.vphys
execute if score #face ruby.vphys matches 5 run scoreboard players operation #c5 ruby.vphys > #depth ruby.vphys
