data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.0f,c:0.0f,d:1.0f,e:1.0f,f:1.0f}],full:1b,o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute positioned ~-1 ~ ~ if block ~ ~ ~ #ruby.vphys:shape/full run data modify storage ruby.vphys:w sc.cell.o.xn set value 0b
execute positioned ~1 ~ ~ if block ~ ~ ~ #ruby.vphys:shape/full run data modify storage ruby.vphys:w sc.cell.o.xp set value 0b
execute positioned ~ ~-1 ~ if block ~ ~ ~ #ruby.vphys:shape/full run data modify storage ruby.vphys:w sc.cell.o.yn set value 0b
execute positioned ~ ~1 ~ if block ~ ~ ~ #ruby.vphys:shape/full run data modify storage ruby.vphys:w sc.cell.o.yp set value 0b
execute positioned ~ ~ ~-1 if block ~ ~ ~ #ruby.vphys:shape/full run data modify storage ruby.vphys:w sc.cell.o.zn set value 0b
execute positioned ~ ~ ~1 if block ~ ~ ~ #ruby.vphys:shape/full run data modify storage ruby.vphys:w sc.cell.o.zp set value 0b
