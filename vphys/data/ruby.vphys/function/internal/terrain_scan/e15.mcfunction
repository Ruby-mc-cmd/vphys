scoreboard players remove #budget ruby.vphys 12
execute if block ~-1 ~ ~ #ruby.vphys:shape/full if block ~1 ~ ~ #ruby.vphys:shape/full if block ~ ~1 ~ #ruby.vphys:shape/full if block ~ ~ ~-1 #ruby.vphys:shape/full if block ~ ~ ~1 #ruby.vphys:shape/full run return run data modify storage ruby.vphys:w row[15] merge value {s:[{a:0.0f,b:0.0f,c:0.0f,d:1.0f,e:1.0f,f:1.0f}],full:1b,o:{xn:0b,xp:0b,yn:1b,yp:0b,zn:0b,zp:0b}}
data modify storage ruby.vphys:w row[15] merge value {s:[{a:0.0f,b:0.0f,c:0.0f,d:1.0f,e:1.0f,f:1.0f}],full:1b,o:{xn:0b,xp:0b,yn:0b,yp:0b,zn:0b,zp:0b}}
execute unless block ~-1 ~ ~ #ruby.vphys:shape/full run data modify storage ruby.vphys:w row[15].o.xn set value 1b
execute unless block ~1 ~ ~ #ruby.vphys:shape/full run data modify storage ruby.vphys:w row[15].o.xp set value 1b
execute unless block ~ ~-1 ~ #ruby.vphys:shape/full run data modify storage ruby.vphys:w row[15].o.yn set value 1b
execute unless block ~ ~1 ~ #ruby.vphys:shape/full run data modify storage ruby.vphys:w row[15].o.yp set value 1b
execute unless block ~ ~ ~-1 #ruby.vphys:shape/full run data modify storage ruby.vphys:w row[15].o.zn set value 1b
execute unless block ~ ~ ~1 #ruby.vphys:shape/full run data modify storage ruby.vphys:w row[15].o.zp set value 1b
