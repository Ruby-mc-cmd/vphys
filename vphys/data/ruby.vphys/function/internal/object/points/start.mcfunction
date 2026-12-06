execute store result score #nx ruby.vphys run compute default float {type:"negate",input:{type:"storage",storage:"ruby.vphys:w",path:"o.s.x"}} 1
scoreboard players operation #nx ruby.vphys *= #-1 ruby.vphys
scoreboard players add #nx ruby.vphys 1
execute if score #nx ruby.vphys matches ..1 run scoreboard players set #nx ruby.vphys 2
execute if score #nx ruby.vphys matches 6.. run scoreboard players set #nx ruby.vphys 5
scoreboard players operation #nxm ruby.vphys = #nx ruby.vphys
scoreboard players remove #nxm ruby.vphys 1
execute store result storage ruby.vphys:w g.nx float 1 run scoreboard players get #nxm ruby.vphys
execute store result score #ny ruby.vphys run compute default float {type:"negate",input:{type:"storage",storage:"ruby.vphys:w",path:"o.s.y"}} 1
scoreboard players operation #ny ruby.vphys *= #-1 ruby.vphys
scoreboard players add #ny ruby.vphys 1
execute if score #ny ruby.vphys matches ..1 run scoreboard players set #ny ruby.vphys 2
execute if score #ny ruby.vphys matches 6.. run scoreboard players set #ny ruby.vphys 5
scoreboard players operation #nym ruby.vphys = #ny ruby.vphys
scoreboard players remove #nym ruby.vphys 1
execute store result storage ruby.vphys:w g.ny float 1 run scoreboard players get #nym ruby.vphys
execute store result score #nz ruby.vphys run compute default float {type:"negate",input:{type:"storage",storage:"ruby.vphys:w",path:"o.s.z"}} 1
scoreboard players operation #nz ruby.vphys *= #-1 ruby.vphys
scoreboard players add #nz ruby.vphys 1
execute if score #nz ruby.vphys matches ..1 run scoreboard players set #nz ruby.vphys 2
execute if score #nz ruby.vphys matches 6.. run scoreboard players set #nz ruby.vphys 5
scoreboard players operation #nzm ruby.vphys = #nz ruby.vphys
scoreboard players remove #nzm ruby.vphys 1
execute store result storage ruby.vphys:w g.nz float 1 run scoreboard players get #nzm ruby.vphys
scoreboard players set #i ruby.vphys 0
function ruby.vphys:internal/object/points/i
