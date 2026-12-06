data modify storage ruby.vphys:w vp.x set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.x"},{type:"sub",left:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.y"},{type:"storage",storage:"ruby.vphys:w",path:"c.r.z"}]},right:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.z"},{type:"storage",storage:"ruby.vphys:w",path:"c.r.y"}]}}]}
data modify storage ruby.vphys:w vp.y set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.y"},{type:"sub",left:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.z"},{type:"storage",storage:"ruby.vphys:w",path:"c.r.x"}]},right:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.x"},{type:"storage",storage:"ruby.vphys:w",path:"c.r.z"}]}}]}
data modify storage ruby.vphys:w vp.z set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.z"},{type:"sub",left:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.x"},{type:"storage",storage:"ruby.vphys:w",path:"c.r.y"}]},right:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.y"},{type:"storage",storage:"ruby.vphys:w",path:"c.r.x"}]}}]}
execute store result score #vn ruby.vphys run compute default float {type:"negate",input:{type:"storage",storage:"ruby.vphys:w",path:"vp.x"}} 100000
scoreboard players operation #nvn ruby.vphys = #vn ruby.vphys
scoreboard players operation #nvn ruby.vphys *= #-1 ruby.vphys
scoreboard players operation #imp ruby.vphys > #nvn ruby.vphys
execute store result score #t0 ruby.vphys run data get storage ruby.vphys:w c.l.x 10000
execute store result score #t1 ruby.vphys run data get storage ruby.vphys:w c.l.y 10000
execute store result score #t2 ruby.vphys run data get storage ruby.vphys:w c.l.z 10000
execute store result score #t3 ruby.vphys run data get storage ruby.vphys:w c.r.x 10000
execute if score #gn0 ruby.vphys matches 0 run function ruby.vphys:internal/terrain_collision/gen/acc_first/f0
scoreboard players operation #gl00 ruby.vphys < #t0 ruby.vphys
scoreboard players operation #gh00 ruby.vphys > #t0 ruby.vphys
scoreboard players operation #gl01 ruby.vphys < #t1 ruby.vphys
scoreboard players operation #gh01 ruby.vphys > #t1 ruby.vphys
scoreboard players operation #gl02 ruby.vphys < #t2 ruby.vphys
scoreboard players operation #gh02 ruby.vphys > #t2 ruby.vphys
scoreboard players operation #gs0 ruby.vphys += #t3 ruby.vphys
scoreboard players add #gn0 ruby.vphys 1
