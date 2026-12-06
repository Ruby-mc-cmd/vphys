execute unless data storage ruby.vphys:w o.vim run data modify storage ruby.vphys:w o.vim set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.s.x"},{type:"storage",storage:"ruby.vphys:w",path:"o.s.y"},{type:"storage",storage:"ruby.vphys:w",path:"o.s.z"},{type:"storage",storage:"ruby.vphys:w",path:"o.im"}]}
execute store result storage ruby.vphys:w fl.oy float 1 run data get storage ruby.vphys:map origin.y
execute store result storage ruby.vphys:w fl.ey float 0.0001 run data get entity @s Pos[1] 10000
data modify storage ruby.vphys:w fl.hy set compute default float {type:"max",inputs:[{type:"add",inputs:[{type:"mul",inputs:[{type:"abs",input:{type:"storage",storage:"ruby.vphys:w",path:"o.R.a10"}},{type:"storage",storage:"ruby.vphys:w",path:"o.h.x"}]},{type:"mul",inputs:[{type:"abs",input:{type:"storage",storage:"ruby.vphys:w",path:"o.R.a11"}},{type:"storage",storage:"ruby.vphys:w",path:"o.h.y"}]},{type:"mul",inputs:[{type:"abs",input:{type:"storage",storage:"ruby.vphys:w",path:"o.R.a12"}},{type:"storage",storage:"ruby.vphys:w",path:"o.h.z"}]}]},0.01f]}
data modify storage ruby.vphys:w fl.y0 set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.p.y"},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.hy"},-0.75f]}]}
data modify storage ruby.vphys:w fl.d0 set compute default float {type:"sub",left:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.y0"},{type:"storage",storage:"ruby.vphys:w",path:"fl.oy"}]},right:{type:"storage",storage:"ruby.vphys:w",path:"fl.ey"}}
execute store result storage ruby.vphys:w fl.d0 double 0.001 run data get storage ruby.vphys:w fl.d0 1000
data modify storage ruby.vphys:w fl.y1 set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.p.y"},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.hy"},-0.25f]}]}
data modify storage ruby.vphys:w fl.d1 set compute default float {type:"sub",left:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.y1"},{type:"storage",storage:"ruby.vphys:w",path:"fl.oy"}]},right:{type:"storage",storage:"ruby.vphys:w",path:"fl.ey"}}
execute store result storage ruby.vphys:w fl.d1 double 0.001 run data get storage ruby.vphys:w fl.d1 1000
data modify storage ruby.vphys:w fl.y2 set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.p.y"},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.hy"},0.25f]}]}
data modify storage ruby.vphys:w fl.d2 set compute default float {type:"sub",left:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.y2"},{type:"storage",storage:"ruby.vphys:w",path:"fl.oy"}]},right:{type:"storage",storage:"ruby.vphys:w",path:"fl.ey"}}
execute store result storage ruby.vphys:w fl.d2 double 0.001 run data get storage ruby.vphys:w fl.d2 1000
data modify storage ruby.vphys:w fl.y3 set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.p.y"},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.hy"},0.75f]}]}
data modify storage ruby.vphys:w fl.d3 set compute default float {type:"sub",left:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.y3"},{type:"storage",storage:"ruby.vphys:w",path:"fl.oy"}]},right:{type:"storage",storage:"ruby.vphys:w",path:"fl.ey"}}
execute store result storage ruby.vphys:w fl.d3 double 0.001 run data get storage ruby.vphys:w fl.d3 1000
scoreboard players set #fw ruby.vphys 0
scoreboard players set #fv ruby.vphys 0
scoreboard players set #fs ruby.vphys 0
scoreboard players set #fa ruby.vphys 0
scoreboard players set #fx ruby.vphys 0
scoreboard players set #fz ruby.vphys 0
scoreboard players set #fd ruby.vphys 0
function ruby.vphys:internal/fluid/sample with storage ruby.vphys:w fl
execute if score #fs ruby.vphys matches 0 run return 0
execute store result storage ruby.vphys:w fl.fh float 0.11111111 run scoreboard players get #fsh ruby.vphys
data modify storage ruby.vphys:w fl.sf set compute default float {type:"add",inputs:[{type:"floor",input:{type:"storage",storage:"ruby.vphys:w",path:"fl.ys"}},{type:"storage",storage:"ruby.vphys:w",path:"fl.fh"}]}
data modify storage ruby.vphys:w fl.f set compute default float {type:"min",inputs:[{type:"max",inputs:[{type:"div",left:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"fl.sf"},right:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"o.p.y"},right:{type:"storage",storage:"ruby.vphys:w",path:"fl.hy"}}},right:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.hy"},2.0f]}},0.0f]},1.0f]}
scoreboard players operation #t ruby.vphys = #fw ruby.vphys
scoreboard players operation #t ruby.vphys += #fv ruby.vphys
execute store result storage ruby.vphys:w fl.n float 1 run scoreboard players get #t ruby.vphys
execute if score #t ruby.vphys matches 0 run data modify storage ruby.vphys:w fl.n set value 1.0f
execute store result storage ruby.vphys:w fl.nv float 1 run scoreboard players get #fv ruby.vphys
data modify storage ruby.vphys:w fl.rho set compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:config",path:"water_density"},{type:"div",left:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"fl.n"},right:{type:"storage",storage:"ruby.vphys:w",path:"fl.nv"}},right:{type:"storage",storage:"ruby.vphys:w",path:"fl.n"}}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:config",path:"lava_density"},{type:"div",left:{type:"storage",storage:"ruby.vphys:w",path:"fl.nv"},right:{type:"storage",storage:"ruby.vphys:w",path:"fl.n"}}]}]}
data modify storage ruby.vphys:w fl.b set compute default float {type:"min",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.rho"},{type:"storage",storage:"ruby.vphys:w",path:"o.vim"},{type:"storage",storage:"ruby.vphys:w",path:"fl.f"}]},8.0f]}
data modify storage ruby.vphys:w o.v.y set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.y"},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.g"},{type:"storage",storage:"ruby.vphys:w",path:"fl.b"}]}]}
data modify storage ruby.vphys:w fl.dg set compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:config",path:"water_drag"},{type:"div",left:{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"fl.n"},right:{type:"storage",storage:"ruby.vphys:w",path:"fl.nv"}},right:{type:"storage",storage:"ruby.vphys:w",path:"fl.n"}}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:config",path:"lava_drag"},{type:"div",left:{type:"storage",storage:"ruby.vphys:w",path:"fl.nv"},right:{type:"storage",storage:"ruby.vphys:w",path:"fl.n"}}]}]}
data modify storage ruby.vphys:w fl.k set compute default float {type:"min",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.dg"},{type:"max",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.f"},{type:"storage",storage:"ruby.vphys:w",path:"fl.b"}]}]},0.5f]}
data modify storage ruby.vphys:w fl.k1 set compute default float {type:"sub",left:1.0f,right:{type:"storage",storage:"ruby.vphys:w",path:"fl.k"}}
data modify storage ruby.vphys:w o.v.x set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.x"},{type:"storage",storage:"ruby.vphys:w",path:"fl.k1"}]}
data modify storage ruby.vphys:w o.v.y set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.y"},{type:"storage",storage:"ruby.vphys:w",path:"fl.k1"}]}
data modify storage ruby.vphys:w o.v.z set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.z"},{type:"storage",storage:"ruby.vphys:w",path:"fl.k1"}]}
data modify storage ruby.vphys:w o.w.x set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.x"},{type:"storage",storage:"ruby.vphys:w",path:"fl.k1"}]}
data modify storage ruby.vphys:w o.w.y set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.y"},{type:"storage",storage:"ruby.vphys:w",path:"fl.k1"}]}
data modify storage ruby.vphys:w o.w.z set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.z"},{type:"storage",storage:"ruby.vphys:w",path:"fl.k1"}]}
execute if score #fx ruby.vphys matches 0 if score #fz ruby.vphys matches 0 if score #fd ruby.vphys matches 0 run return 0
scoreboard players set #flow ruby.vphys 1
execute store result storage ruby.vphys:w fl.fx float 1 run scoreboard players get #fx ruby.vphys
execute store result storage ruby.vphys:w fl.fz float 1 run scoreboard players get #fz ruby.vphys
data modify storage ruby.vphys:w fl.nn set compute default float {type:"max",inputs:[{type:"length",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.fx"},{type:"storage",storage:"ruby.vphys:w",path:"fl.fz"}]},0.001f]}
data modify storage ruby.vphys:w fl.a set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:config",path:"water_flow"},{type:"min",inputs:[{type:"max",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.f"},{type:"storage",storage:"ruby.vphys:w",path:"fl.b"}]},1.0f]},{type:"div",left:1.0f,right:{type:"storage",storage:"ruby.vphys:w",path:"fl.nn"}}]}
data modify storage ruby.vphys:w o.v.x set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.x"},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.fx"},{type:"storage",storage:"ruby.vphys:w",path:"fl.a"}]}]}
data modify storage ruby.vphys:w o.v.z set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.z"},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"fl.fz"},{type:"storage",storage:"ruby.vphys:w",path:"fl.a"}]}]}
execute if score #fd ruby.vphys matches 1 run data modify storage ruby.vphys:w o.v.y set compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"o.v.y"},right:{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:config",path:"water_flow"},{type:"storage",storage:"ruby.vphys:w",path:"fl.f"},2.0f]}}
