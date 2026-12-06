execute if score #pc ruby.vphys matches 0 run scoreboard players operation #pd ruby.vphys = #po0 ruby.vphys
execute if score #pc ruby.vphys matches 0 if score #ps0 ruby.vphys matches 0.. run scoreboard players operation #t ruby.vphys = #ps0 ruby.vphys
execute if score #pc ruby.vphys matches 0 if score #ps0 ruby.vphys matches 0.. run function ruby.vphys:internal/player_contact/gen/flipd
execute if score #pc ruby.vphys matches 1 run scoreboard players operation #pd ruby.vphys = #po0 ruby.vphys
execute if score #pc ruby.vphys matches 1 if score #ps0 ruby.vphys matches ..-1 run scoreboard players operation #t ruby.vphys = #ps0 ruby.vphys
execute if score #pc ruby.vphys matches 1 if score #ps0 ruby.vphys matches ..-1 run function ruby.vphys:internal/player_contact/gen/flipd
execute if score #pc ruby.vphys matches 2 run scoreboard players operation #pd ruby.vphys = #po1 ruby.vphys
execute if score #pc ruby.vphys matches 2 if score #ps1 ruby.vphys matches 0.. run scoreboard players operation #t ruby.vphys = #ps1 ruby.vphys
execute if score #pc ruby.vphys matches 2 if score #ps1 ruby.vphys matches 0.. run function ruby.vphys:internal/player_contact/gen/flipd
execute if score #pc ruby.vphys matches 3 run scoreboard players operation #pd ruby.vphys = #po1 ruby.vphys
execute if score #pc ruby.vphys matches 3 if score #ps1 ruby.vphys matches ..-1 run scoreboard players operation #t ruby.vphys = #ps1 ruby.vphys
execute if score #pc ruby.vphys matches 3 if score #ps1 ruby.vphys matches ..-1 run function ruby.vphys:internal/player_contact/gen/flipd
execute if score #pc ruby.vphys matches 4 run scoreboard players operation #pd ruby.vphys = #po2 ruby.vphys
execute if score #pc ruby.vphys matches 4 if score #ps2 ruby.vphys matches 0.. run scoreboard players operation #t ruby.vphys = #ps2 ruby.vphys
execute if score #pc ruby.vphys matches 4 if score #ps2 ruby.vphys matches 0.. run function ruby.vphys:internal/player_contact/gen/flipd
execute if score #pc ruby.vphys matches 5 run scoreboard players operation #pd ruby.vphys = #po2 ruby.vphys
execute if score #pc ruby.vphys matches 5 if score #ps2 ruby.vphys matches ..-1 run scoreboard players operation #t ruby.vphys = #ps2 ruby.vphys
execute if score #pc ruby.vphys matches 5 if score #ps2 ruby.vphys matches ..-1 run function ruby.vphys:internal/player_contact/gen/flipd
execute if score #pc ruby.vphys matches 6 run scoreboard players operation #pd ruby.vphys = #po3 ruby.vphys
execute if score #pc ruby.vphys matches 6 if score #ps3 ruby.vphys matches 0.. run scoreboard players operation #t ruby.vphys = #ps3 ruby.vphys
execute if score #pc ruby.vphys matches 6 if score #ps3 ruby.vphys matches 0.. run function ruby.vphys:internal/player_contact/gen/flipd
execute if score #pc ruby.vphys matches 7 run scoreboard players operation #pd ruby.vphys = #po3 ruby.vphys
execute if score #pc ruby.vphys matches 7 if score #ps3 ruby.vphys matches ..-1 run scoreboard players operation #t ruby.vphys = #ps3 ruby.vphys
execute if score #pc ruby.vphys matches 7 if score #ps3 ruby.vphys matches ..-1 run function ruby.vphys:internal/player_contact/gen/flipd
execute if score #pc ruby.vphys matches 8 run scoreboard players operation #pd ruby.vphys = #po4 ruby.vphys
execute if score #pc ruby.vphys matches 8 if score #ps4 ruby.vphys matches 0.. run scoreboard players operation #t ruby.vphys = #ps4 ruby.vphys
execute if score #pc ruby.vphys matches 8 if score #ps4 ruby.vphys matches 0.. run function ruby.vphys:internal/player_contact/gen/flipd
execute if score #pc ruby.vphys matches 9 run scoreboard players operation #pd ruby.vphys = #po4 ruby.vphys
execute if score #pc ruby.vphys matches 9 if score #ps4 ruby.vphys matches ..-1 run scoreboard players operation #t ruby.vphys = #ps4 ruby.vphys
execute if score #pc ruby.vphys matches 9 if score #ps4 ruby.vphys matches ..-1 run function ruby.vphys:internal/player_contact/gen/flipd
execute if score #pc ruby.vphys matches 10 run scoreboard players operation #pd ruby.vphys = #po5 ruby.vphys
execute if score #pc ruby.vphys matches 10 if score #ps5 ruby.vphys matches 0.. run scoreboard players operation #t ruby.vphys = #ps5 ruby.vphys
execute if score #pc ruby.vphys matches 10 if score #ps5 ruby.vphys matches 0.. run function ruby.vphys:internal/player_contact/gen/flipd
execute if score #pc ruby.vphys matches 11 run scoreboard players operation #pd ruby.vphys = #po5 ruby.vphys
execute if score #pc ruby.vphys matches 11 if score #ps5 ruby.vphys matches ..-1 run scoreboard players operation #t ruby.vphys = #ps5 ruby.vphys
execute if score #pc ruby.vphys matches 11 if score #ps5 ruby.vphys matches ..-1 run function ruby.vphys:internal/player_contact/gen/flipd
execute if score #pc ruby.vphys matches 0 run scoreboard players set #pa ruby.vphys 0
execute if score #pc ruby.vphys matches 2 run scoreboard players set #pa ruby.vphys 1
execute if score #pc ruby.vphys matches 4 run scoreboard players set #pa ruby.vphys 2
execute if score #pc ruby.vphys matches 6 run scoreboard players set #pa ruby.vphys 3
execute if score #pc ruby.vphys matches 8 run scoreboard players set #pa ruby.vphys 4
execute if score #pc ruby.vphys matches 10 run scoreboard players set #pa ruby.vphys 5
execute if score #pc ruby.vphys matches 1 run scoreboard players set #pa ruby.vphys 0
execute if score #pc ruby.vphys matches 3 run scoreboard players set #pa ruby.vphys 1
execute if score #pc ruby.vphys matches 5 run scoreboard players set #pa ruby.vphys 2
execute if score #pc ruby.vphys matches 7 run scoreboard players set #pa ruby.vphys 3
execute if score #pc ruby.vphys matches 9 run scoreboard players set #pa ruby.vphys 4
execute if score #pc ruby.vphys matches 11 run scoreboard players set #pa ruby.vphys 5
