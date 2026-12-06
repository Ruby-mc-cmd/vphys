execute store result score #t ruby.vphys run compute default float {type:"storage",storage:"ruby.vphys:w",path:"o.p.x"} 10000
scoreboard players operation #t ruby.vphys += #ox4 ruby.vphys
execute store result entity @s Pos[0] double 0.0001 run scoreboard players get #t ruby.vphys
execute store result score #t ruby.vphys run compute default float {type:"storage",storage:"ruby.vphys:w",path:"o.p.y"} 10000
scoreboard players operation #t ruby.vphys += #oy4 ruby.vphys
execute store result entity @s Pos[1] double 0.0001 run scoreboard players get #t ruby.vphys
execute store result score #t ruby.vphys run compute default float {type:"storage",storage:"ruby.vphys:w",path:"o.p.z"} 10000
scoreboard players operation #t ruby.vphys += #oz4 ruby.vphys
execute store result entity @s Pos[2] double 0.0001 run scoreboard players get #t ruby.vphys
execute if data storage ruby.vphys:w o.vp run return run function ruby.vphys:internal/object/render_parts
execute if data storage ruby.vphys:w o.vs run return run function ruby.vphys:internal/object/render_item
function ruby.vphys:internal/object/render_box
