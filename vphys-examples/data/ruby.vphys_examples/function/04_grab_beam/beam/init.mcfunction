scoreboard objectives add range dummy
scoreboard objectives add ruby.vphys.gi dummy
scoreboard objectives add ruby.vphys.gu dummy
scoreboard objectives add ruby.vphys.pid dummy
scoreboard objectives add ruby.vphys.gl dummy
scoreboard objectives add ruby.vphys.gh dummy
scoreboard objectives add ruby.vphys.gf dummy
scoreboard objectives add ruby.vphys.gn dummy
scoreboard objectives add ruby.vphys.gt dummy
scoreboard objectives add ruby.vphys.ga dummy
scoreboard objectives add ruby.vphys.gw dummy
scoreboard players set #2500 ruby.vphys 2500
scoreboard players add #gnow ruby.vphys 0
scoreboard players add #pidn ruby.vphys 0
execute store result score #grr0 ruby.vphys run data get storage ruby.vphys_examples:config grab_reach 10000
execute store result score #grrp ruby.vphys run data get storage ruby.vphys_examples:config grab_reach_per_range 10000
execute store result score #grrm ruby.vphys run data get storage ruby.vphys_examples:config grab_range_max
execute if score #grr0 ruby.vphys matches 320001.. run scoreboard players set #grr0 ruby.vphys 320000
execute if score #grrp ruby.vphys matches ..-1 run scoreboard players set #grrp ruby.vphys 0
execute if score #grrp ruby.vphys matches 320001.. run scoreboard players set #grrp ruby.vphys 320000
execute if score #grrm ruby.vphys matches ..-1 run scoreboard players set #grrm ruby.vphys 0
execute if score #grrm ruby.vphys matches 101.. run scoreboard players set #grrm ruby.vphys 100
