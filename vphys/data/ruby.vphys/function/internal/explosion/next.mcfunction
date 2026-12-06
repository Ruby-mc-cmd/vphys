data modify storage ruby.vphys:w xp set from storage ruby.vphys:explode queue[0]
data remove storage ruby.vphys:explode queue[0]
function ruby.vphys:internal/explosion/at with storage ruby.vphys:w xp
scoreboard players remove #xbud ruby.vphys 1
execute if score #xbud ruby.vphys matches 1.. if data storage ruby.vphys:explode queue[0] run function ruby.vphys:internal/explosion/next
