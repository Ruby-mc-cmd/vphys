scoreboard players operation #pc ruby.vphys = #pc0 ruby.vphys
scoreboard players operation #pd ruby.vphys = #pd0 ruby.vphys
execute if score #pc ruby.vphys matches 0..1 run scoreboard players set #pa ruby.vphys 0
execute if score #pc ruby.vphys matches 2..3 run scoreboard players set #pa ruby.vphys 1
execute if score #pc ruby.vphys matches 4..5 run scoreboard players set #pa ruby.vphys 2
execute if score #pc ruby.vphys matches 6..7 run scoreboard players set #pa ruby.vphys 3
execute if score #pc ruby.vphys matches 8..9 run scoreboard players set #pa ruby.vphys 4
execute if score #pc ruby.vphys matches 10..11 run scoreboard players set #pa ruby.vphys 5
