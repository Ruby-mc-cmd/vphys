scoreboard players operation #total ruby.vphys = #ix2 ruby.vphys
scoreboard players operation #total ruby.vphys -= #ix1 ruby.vphys
scoreboard players add #total ruby.vphys 1
scoreboard players operation #a ruby.vphys = #iy2 ruby.vphys
scoreboard players operation #a ruby.vphys -= #iy1 ruby.vphys
scoreboard players add #a ruby.vphys 1
scoreboard players operation #total ruby.vphys *= #a ruby.vphys
scoreboard players operation #a ruby.vphys = #iz2 ruby.vphys
scoreboard players operation #a ruby.vphys -= #iz1 ruby.vphys
scoreboard players add #a ruby.vphys 1
scoreboard players operation #total ruby.vphys *= #a ruby.vphys
scoreboard players set #done ruby.vphys 0
scoreboard players operation #lye ruby.vphys = #iy2 ruby.vphys
scoreboard players operation #lye ruby.vphys -= #oy ruby.vphys
scoreboard players set #unknown ruby.vphys 0
scoreboard players set #skipped ruby.vphys 0
data modify storage ruby.vphys:map unknown set value []
data modify storage ruby.vphys:map skipped set value []
scoreboard players set #16 ruby.vphys 16
scoreboard players operation #kcx1 ruby.vphys = #ix1 ruby.vphys
scoreboard players operation #kcx1 ruby.vphys /= #16 ruby.vphys
scoreboard players operation #kcx2 ruby.vphys = #ix2 ruby.vphys
scoreboard players operation #kcx2 ruby.vphys /= #16 ruby.vphys
scoreboard players operation #kcz1 ruby.vphys = #iz1 ruby.vphys
scoreboard players operation #kcz1 ruby.vphys /= #16 ruby.vphys
scoreboard players operation #kcz2 ruby.vphys = #iz2 ruby.vphys
scoreboard players operation #kcz2 ruby.vphys /= #16 ruby.vphys
scoreboard players operation #chunks ruby.vphys = #kcx2 ruby.vphys
scoreboard players operation #chunks ruby.vphys -= #kcx1 ruby.vphys
scoreboard players add #chunks ruby.vphys 1
scoreboard players operation #a ruby.vphys = #kcz2 ruby.vphys
scoreboard players operation #a ruby.vphys -= #kcz1 ruby.vphys
scoreboard players add #a ruby.vphys 1
scoreboard players operation #chunks ruby.vphys *= #a ruby.vphys
scoreboard players operation #kcx ruby.vphys = #kcx1 ruby.vphys
scoreboard players operation #kcz ruby.vphys = #kcz1 ruby.vphys
function ruby.vphys:internal/terrain_scan/chunk_init
