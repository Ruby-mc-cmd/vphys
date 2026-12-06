execute if score #scanning ruby.vphys matches 1 run return 0
execute unless data storage ruby.vphys:explode queue[0] run return 0
execute store result score #xbud ruby.vphys run data get storage ruby.vphys:explode queue
execute if score #xbud ruby.vphys matches 5.. run scoreboard players set #xbud ruby.vphys 4
function ruby.vphys:internal/explosion/next
