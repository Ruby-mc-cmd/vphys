execute store result score #budget ruby.vphys run data get storage ruby.vphys:config scan_budget
scoreboard players set #pause ruby.vphys 0
function ruby.vphys:internal/terrain_scan/work
scoreboard players operation #pct ruby.vphys = #done ruby.vphys
scoreboard players set #k ruby.vphys 100
scoreboard players operation #pct ruby.vphys *= #k ruby.vphys
scoreboard players operation #pct ruby.vphys /= #total ruby.vphys
