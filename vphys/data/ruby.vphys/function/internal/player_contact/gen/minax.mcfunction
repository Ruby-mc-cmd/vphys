scoreboard players operation #pd ruby.vphys = #po0 ruby.vphys
scoreboard players set #pa ruby.vphys 0
execute if score #po1 ruby.vphys < #pd ruby.vphys run scoreboard players set #pa ruby.vphys 1
scoreboard players operation #pd ruby.vphys < #po1 ruby.vphys
execute if score #po2 ruby.vphys < #pd ruby.vphys run scoreboard players set #pa ruby.vphys 2
scoreboard players operation #pd ruby.vphys < #po2 ruby.vphys
execute if score #po3 ruby.vphys < #pd ruby.vphys run scoreboard players set #pa ruby.vphys 3
scoreboard players operation #pd ruby.vphys < #po3 ruby.vphys
execute if score #po4 ruby.vphys < #pd ruby.vphys run scoreboard players set #pa ruby.vphys 4
scoreboard players operation #pd ruby.vphys < #po4 ruby.vphys
execute if score #po5 ruby.vphys < #pd ruby.vphys run scoreboard players set #pa ruby.vphys 5
scoreboard players operation #pd ruby.vphys < #po5 ruby.vphys
execute if score #pa ruby.vphys matches 0 store success score #psg ruby.vphys if score #ps0 ruby.vphys matches 0..
execute if score #pa ruby.vphys matches 1 store success score #psg ruby.vphys if score #ps1 ruby.vphys matches 0..
execute if score #pa ruby.vphys matches 2 store success score #psg ruby.vphys if score #ps2 ruby.vphys matches 0..
execute if score #pa ruby.vphys matches 3 store success score #psg ruby.vphys if score #ps3 ruby.vphys matches 0..
execute if score #pa ruby.vphys matches 4 store success score #psg ruby.vphys if score #ps4 ruby.vphys matches 0..
execute if score #pa ruby.vphys matches 5 store success score #psg ruby.vphys if score #ps5 ruby.vphys matches 0..
scoreboard players operation #pc ruby.vphys = #pa ruby.vphys
scoreboard players operation #pc ruby.vphys += #pa ruby.vphys
scoreboard players operation #pc ruby.vphys += #psg ruby.vphys
