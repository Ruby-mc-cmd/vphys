execute unless score @s ruby.vphys.pid matches 1.. run function ruby.vphys_examples:04_grab_beam/beam/new_pid
function ruby.vphys_examples:04_grab_beam/beam/reach
execute anchored eyes positioned ^ ^ ^ anchored feet summon minecraft:marker run function ruby.vphys_examples:04_grab_beam/beam/read_eye
scoreboard players set #gbi ruby.vphys -1
scoreboard players operation #gbt ruby.vphys = #grr ruby.vphys
scoreboard players operation #t ruby.vphys = #rmax ruby.vphys
scoreboard players operation #t ruby.vphys *= #10 ruby.vphys
scoreboard players add #t ruby.vphys 20500
execute store result storage ruby.vphys:w gq.r float 0.0001 run scoreboard players get #t ruby.vphys
execute anchored eyes positioned ^ ^ ^2 anchored feet run function ruby.vphys_examples:04_grab_beam/beam/cand with storage ruby.vphys:w gq
execute if score #gbt ruby.vphys matches 40001.. anchored eyes positioned ^ ^ ^6 anchored feet run function ruby.vphys_examples:04_grab_beam/beam/cand with storage ruby.vphys:w gq
execute if score #gbt ruby.vphys matches 80001.. anchored eyes positioned ^ ^ ^10 anchored feet run function ruby.vphys_examples:04_grab_beam/beam/cand with storage ruby.vphys:w gq
execute if score #gbt ruby.vphys matches 120001.. anchored eyes positioned ^ ^ ^14 anchored feet run function ruby.vphys_examples:04_grab_beam/beam/cand with storage ruby.vphys:w gq
execute if score #gbt ruby.vphys matches 160001.. anchored eyes positioned ^ ^ ^18 anchored feet run function ruby.vphys_examples:04_grab_beam/beam/cand with storage ruby.vphys:w gq
execute if score #gbt ruby.vphys matches 200001.. anchored eyes positioned ^ ^ ^22 anchored feet run function ruby.vphys_examples:04_grab_beam/beam/cand with storage ruby.vphys:w gq
execute if score #gbt ruby.vphys matches 240001.. anchored eyes positioned ^ ^ ^26 anchored feet run function ruby.vphys_examples:04_grab_beam/beam/cand with storage ruby.vphys:w gq
execute if score #gbt ruby.vphys matches 280001.. anchored eyes positioned ^ ^ ^30 anchored feet run function ruby.vphys_examples:04_grab_beam/beam/cand with storage ruby.vphys:w gq
execute if score #gbi ruby.vphys matches -1 run return 0
scoreboard players operation #gls ruby.vphys = #gbt ruby.vphys
scoreboard players remove #gls ruby.vphys 1000
scoreboard players set #glc ruby.vphys 1
execute if score #gls ruby.vphys matches 1.. run function ruby.vphys_examples:04_grab_beam/beam/los
execute if score #glc ruby.vphys matches 0 run return 0
function ruby.vphys_examples:04_grab_beam/beam/start
