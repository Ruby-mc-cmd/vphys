execute store result score #hcx ruby.vphys run data get entity @s Pos[0] 10000
execute store result score #t ruby.vphys run compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a00"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.c.x"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a01"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.c.y"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a02"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.c.z"}]}]} 10000
scoreboard players operation #hcx ruby.vphys += #t ruby.vphys
execute store result score #hcy ruby.vphys run data get entity @s Pos[1] 10000
execute store result score #t ruby.vphys run compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a10"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.c.x"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a11"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.c.y"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a12"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.c.z"}]}]} 10000
scoreboard players operation #hcy ruby.vphys += #t ruby.vphys
execute store result score #hcz ruby.vphys run data get entity @s Pos[2] 10000
execute store result score #t ruby.vphys run compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a20"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.c.x"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a21"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.c.y"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a22"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.c.z"}]}]} 10000
scoreboard players operation #hcz ruby.vphys += #t ruby.vphys
execute store result score #hu0x ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a00"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.h.x"}]} 10000
execute store result score #hu0y ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a10"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.h.x"}]} 10000
execute store result score #hu0z ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a20"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.h.x"}]} 10000
execute store result score #hu1x ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a01"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.h.y"}]} 10000
execute store result score #hu1y ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a11"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.h.y"}]} 10000
execute store result score #hu1z ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a21"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.h.y"}]} 10000
execute store result score #hu2x ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a02"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.h.z"}]} 10000
execute store result score #hu2y ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a12"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.h.z"}]} 10000
execute store result score #hu2z ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a22"},{type:"storage",storage:"ruby.vphys:w",path:"hbb.h.z"}]} 10000
execute store result score #t ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"hbb.h.x"},2.0f]} 10000
scoreboard players operation #hn0 ruby.vphys = #t ruby.vphys
scoreboard players add #hn0 ruby.vphys 1999
scoreboard players set #t ruby.vphys 2000
scoreboard players operation #hn0 ruby.vphys /= #t ruby.vphys
scoreboard players add #hn0 ruby.vphys 1
scoreboard players operation #hm ruby.vphys = #hn0 ruby.vphys
scoreboard players remove #hm ruby.vphys 1
scoreboard players operation #hd0x ruby.vphys = #hu0x ruby.vphys
scoreboard players operation #hd0x ruby.vphys += #hu0x ruby.vphys
scoreboard players operation #hd0x ruby.vphys /= #hm ruby.vphys
scoreboard players operation #hd0y ruby.vphys = #hu0y ruby.vphys
scoreboard players operation #hd0y ruby.vphys += #hu0y ruby.vphys
scoreboard players operation #hd0y ruby.vphys /= #hm ruby.vphys
scoreboard players operation #hd0z ruby.vphys = #hu0z ruby.vphys
scoreboard players operation #hd0z ruby.vphys += #hu0z ruby.vphys
scoreboard players operation #hd0z ruby.vphys /= #hm ruby.vphys
execute store result score #t ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"hbb.h.y"},2.0f]} 10000
scoreboard players operation #hn1 ruby.vphys = #t ruby.vphys
scoreboard players add #hn1 ruby.vphys 1999
scoreboard players set #t ruby.vphys 2000
scoreboard players operation #hn1 ruby.vphys /= #t ruby.vphys
scoreboard players add #hn1 ruby.vphys 1
scoreboard players operation #hm ruby.vphys = #hn1 ruby.vphys
scoreboard players remove #hm ruby.vphys 1
scoreboard players operation #hd1x ruby.vphys = #hu1x ruby.vphys
scoreboard players operation #hd1x ruby.vphys += #hu1x ruby.vphys
scoreboard players operation #hd1x ruby.vphys /= #hm ruby.vphys
scoreboard players operation #hd1y ruby.vphys = #hu1y ruby.vphys
scoreboard players operation #hd1y ruby.vphys += #hu1y ruby.vphys
scoreboard players operation #hd1y ruby.vphys /= #hm ruby.vphys
scoreboard players operation #hd1z ruby.vphys = #hu1z ruby.vphys
scoreboard players operation #hd1z ruby.vphys += #hu1z ruby.vphys
scoreboard players operation #hd1z ruby.vphys /= #hm ruby.vphys
execute store result score #t ruby.vphys run compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"hbb.h.z"},2.0f]} 10000
scoreboard players operation #hn2 ruby.vphys = #t ruby.vphys
scoreboard players add #hn2 ruby.vphys 1999
scoreboard players set #t ruby.vphys 2000
scoreboard players operation #hn2 ruby.vphys /= #t ruby.vphys
scoreboard players add #hn2 ruby.vphys 1
scoreboard players operation #hm ruby.vphys = #hn2 ruby.vphys
scoreboard players remove #hm ruby.vphys 1
scoreboard players operation #hd2x ruby.vphys = #hu2x ruby.vphys
scoreboard players operation #hd2x ruby.vphys += #hu2x ruby.vphys
scoreboard players operation #hd2x ruby.vphys /= #hm ruby.vphys
scoreboard players operation #hd2y ruby.vphys = #hu2y ruby.vphys
scoreboard players operation #hd2y ruby.vphys += #hu2y ruby.vphys
scoreboard players operation #hd2y ruby.vphys /= #hm ruby.vphys
scoreboard players operation #hd2z ruby.vphys = #hu2z ruby.vphys
scoreboard players operation #hd2z ruby.vphys += #hu2z ruby.vphys
scoreboard players operation #hd2z ruby.vphys /= #hm ruby.vphys
scoreboard players operation #hpx ruby.vphys = #hcx ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu0x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu1x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu2x ruby.vphys
scoreboard players operation #hpy ruby.vphys = #hcy ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu0y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu1y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu2y ruby.vphys
scoreboard players operation #hpz ruby.vphys = #hcz ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu0z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu1z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu2z ruby.vphys
scoreboard players operation #hsx ruby.vphys = #hd0x ruby.vphys
scoreboard players operation #hsy ruby.vphys = #hd0y ruby.vphys
scoreboard players operation #hsz ruby.vphys = #hd0z ruby.vphys
scoreboard players operation #hbn ruby.vphys = #hn0 ruby.vphys
function ruby.vphys:debug/hb_line
scoreboard players operation #hpx ruby.vphys = #hcx ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu0x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu1x ruby.vphys
scoreboard players operation #hpx ruby.vphys += #hu2x ruby.vphys
scoreboard players operation #hpy ruby.vphys = #hcy ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu0y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu1y ruby.vphys
scoreboard players operation #hpy ruby.vphys += #hu2y ruby.vphys
scoreboard players operation #hpz ruby.vphys = #hcz ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu0z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu1z ruby.vphys
scoreboard players operation #hpz ruby.vphys += #hu2z ruby.vphys
scoreboard players operation #hsx ruby.vphys = #hd0x ruby.vphys
scoreboard players operation #hsy ruby.vphys = #hd0y ruby.vphys
scoreboard players operation #hsz ruby.vphys = #hd0z ruby.vphys
scoreboard players operation #hbn ruby.vphys = #hn0 ruby.vphys
function ruby.vphys:debug/hb_line
scoreboard players operation #hpx ruby.vphys = #hcx ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu0x ruby.vphys
scoreboard players operation #hpx ruby.vphys += #hu1x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu2x ruby.vphys
scoreboard players operation #hpy ruby.vphys = #hcy ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu0y ruby.vphys
scoreboard players operation #hpy ruby.vphys += #hu1y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu2y ruby.vphys
scoreboard players operation #hpz ruby.vphys = #hcz ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu0z ruby.vphys
scoreboard players operation #hpz ruby.vphys += #hu1z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu2z ruby.vphys
scoreboard players operation #hsx ruby.vphys = #hd0x ruby.vphys
scoreboard players operation #hsy ruby.vphys = #hd0y ruby.vphys
scoreboard players operation #hsz ruby.vphys = #hd0z ruby.vphys
scoreboard players operation #hbn ruby.vphys = #hn0 ruby.vphys
function ruby.vphys:debug/hb_line
scoreboard players operation #hpx ruby.vphys = #hcx ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu0x ruby.vphys
scoreboard players operation #hpx ruby.vphys += #hu1x ruby.vphys
scoreboard players operation #hpx ruby.vphys += #hu2x ruby.vphys
scoreboard players operation #hpy ruby.vphys = #hcy ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu0y ruby.vphys
scoreboard players operation #hpy ruby.vphys += #hu1y ruby.vphys
scoreboard players operation #hpy ruby.vphys += #hu2y ruby.vphys
scoreboard players operation #hpz ruby.vphys = #hcz ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu0z ruby.vphys
scoreboard players operation #hpz ruby.vphys += #hu1z ruby.vphys
scoreboard players operation #hpz ruby.vphys += #hu2z ruby.vphys
scoreboard players operation #hsx ruby.vphys = #hd0x ruby.vphys
scoreboard players operation #hsy ruby.vphys = #hd0y ruby.vphys
scoreboard players operation #hsz ruby.vphys = #hd0z ruby.vphys
scoreboard players operation #hbn ruby.vphys = #hn0 ruby.vphys
function ruby.vphys:debug/hb_line
scoreboard players operation #hpx ruby.vphys = #hcx ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu0x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu1x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu2x ruby.vphys
scoreboard players operation #hpy ruby.vphys = #hcy ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu0y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu1y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu2y ruby.vphys
scoreboard players operation #hpz ruby.vphys = #hcz ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu0z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu1z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu2z ruby.vphys
scoreboard players operation #hsx ruby.vphys = #hd1x ruby.vphys
scoreboard players operation #hsy ruby.vphys = #hd1y ruby.vphys
scoreboard players operation #hsz ruby.vphys = #hd1z ruby.vphys
scoreboard players operation #hbn ruby.vphys = #hn1 ruby.vphys
function ruby.vphys:debug/hb_line
scoreboard players operation #hpx ruby.vphys = #hcx ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu0x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu1x ruby.vphys
scoreboard players operation #hpx ruby.vphys += #hu2x ruby.vphys
scoreboard players operation #hpy ruby.vphys = #hcy ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu0y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu1y ruby.vphys
scoreboard players operation #hpy ruby.vphys += #hu2y ruby.vphys
scoreboard players operation #hpz ruby.vphys = #hcz ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu0z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu1z ruby.vphys
scoreboard players operation #hpz ruby.vphys += #hu2z ruby.vphys
scoreboard players operation #hsx ruby.vphys = #hd1x ruby.vphys
scoreboard players operation #hsy ruby.vphys = #hd1y ruby.vphys
scoreboard players operation #hsz ruby.vphys = #hd1z ruby.vphys
scoreboard players operation #hbn ruby.vphys = #hn1 ruby.vphys
function ruby.vphys:debug/hb_line
scoreboard players operation #hpx ruby.vphys = #hcx ruby.vphys
scoreboard players operation #hpx ruby.vphys += #hu0x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu1x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu2x ruby.vphys
scoreboard players operation #hpy ruby.vphys = #hcy ruby.vphys
scoreboard players operation #hpy ruby.vphys += #hu0y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu1y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu2y ruby.vphys
scoreboard players operation #hpz ruby.vphys = #hcz ruby.vphys
scoreboard players operation #hpz ruby.vphys += #hu0z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu1z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu2z ruby.vphys
scoreboard players operation #hsx ruby.vphys = #hd1x ruby.vphys
scoreboard players operation #hsy ruby.vphys = #hd1y ruby.vphys
scoreboard players operation #hsz ruby.vphys = #hd1z ruby.vphys
scoreboard players operation #hbn ruby.vphys = #hn1 ruby.vphys
function ruby.vphys:debug/hb_line
scoreboard players operation #hpx ruby.vphys = #hcx ruby.vphys
scoreboard players operation #hpx ruby.vphys += #hu0x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu1x ruby.vphys
scoreboard players operation #hpx ruby.vphys += #hu2x ruby.vphys
scoreboard players operation #hpy ruby.vphys = #hcy ruby.vphys
scoreboard players operation #hpy ruby.vphys += #hu0y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu1y ruby.vphys
scoreboard players operation #hpy ruby.vphys += #hu2y ruby.vphys
scoreboard players operation #hpz ruby.vphys = #hcz ruby.vphys
scoreboard players operation #hpz ruby.vphys += #hu0z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu1z ruby.vphys
scoreboard players operation #hpz ruby.vphys += #hu2z ruby.vphys
scoreboard players operation #hsx ruby.vphys = #hd1x ruby.vphys
scoreboard players operation #hsy ruby.vphys = #hd1y ruby.vphys
scoreboard players operation #hsz ruby.vphys = #hd1z ruby.vphys
scoreboard players operation #hbn ruby.vphys = #hn1 ruby.vphys
function ruby.vphys:debug/hb_line
scoreboard players operation #hpx ruby.vphys = #hcx ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu0x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu1x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu2x ruby.vphys
scoreboard players operation #hpy ruby.vphys = #hcy ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu0y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu1y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu2y ruby.vphys
scoreboard players operation #hpz ruby.vphys = #hcz ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu0z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu1z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu2z ruby.vphys
scoreboard players operation #hsx ruby.vphys = #hd2x ruby.vphys
scoreboard players operation #hsy ruby.vphys = #hd2y ruby.vphys
scoreboard players operation #hsz ruby.vphys = #hd2z ruby.vphys
scoreboard players operation #hbn ruby.vphys = #hn2 ruby.vphys
function ruby.vphys:debug/hb_line
scoreboard players operation #hpx ruby.vphys = #hcx ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu0x ruby.vphys
scoreboard players operation #hpx ruby.vphys += #hu1x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu2x ruby.vphys
scoreboard players operation #hpy ruby.vphys = #hcy ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu0y ruby.vphys
scoreboard players operation #hpy ruby.vphys += #hu1y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu2y ruby.vphys
scoreboard players operation #hpz ruby.vphys = #hcz ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu0z ruby.vphys
scoreboard players operation #hpz ruby.vphys += #hu1z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu2z ruby.vphys
scoreboard players operation #hsx ruby.vphys = #hd2x ruby.vphys
scoreboard players operation #hsy ruby.vphys = #hd2y ruby.vphys
scoreboard players operation #hsz ruby.vphys = #hd2z ruby.vphys
scoreboard players operation #hbn ruby.vphys = #hn2 ruby.vphys
function ruby.vphys:debug/hb_line
scoreboard players operation #hpx ruby.vphys = #hcx ruby.vphys
scoreboard players operation #hpx ruby.vphys += #hu0x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu1x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu2x ruby.vphys
scoreboard players operation #hpy ruby.vphys = #hcy ruby.vphys
scoreboard players operation #hpy ruby.vphys += #hu0y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu1y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu2y ruby.vphys
scoreboard players operation #hpz ruby.vphys = #hcz ruby.vphys
scoreboard players operation #hpz ruby.vphys += #hu0z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu1z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu2z ruby.vphys
scoreboard players operation #hsx ruby.vphys = #hd2x ruby.vphys
scoreboard players operation #hsy ruby.vphys = #hd2y ruby.vphys
scoreboard players operation #hsz ruby.vphys = #hd2z ruby.vphys
scoreboard players operation #hbn ruby.vphys = #hn2 ruby.vphys
function ruby.vphys:debug/hb_line
scoreboard players operation #hpx ruby.vphys = #hcx ruby.vphys
scoreboard players operation #hpx ruby.vphys += #hu0x ruby.vphys
scoreboard players operation #hpx ruby.vphys += #hu1x ruby.vphys
scoreboard players operation #hpx ruby.vphys -= #hu2x ruby.vphys
scoreboard players operation #hpy ruby.vphys = #hcy ruby.vphys
scoreboard players operation #hpy ruby.vphys += #hu0y ruby.vphys
scoreboard players operation #hpy ruby.vphys += #hu1y ruby.vphys
scoreboard players operation #hpy ruby.vphys -= #hu2y ruby.vphys
scoreboard players operation #hpz ruby.vphys = #hcz ruby.vphys
scoreboard players operation #hpz ruby.vphys += #hu0z ruby.vphys
scoreboard players operation #hpz ruby.vphys += #hu1z ruby.vphys
scoreboard players operation #hpz ruby.vphys -= #hu2z ruby.vphys
scoreboard players operation #hsx ruby.vphys = #hd2x ruby.vphys
scoreboard players operation #hsy ruby.vphys = #hd2y ruby.vphys
scoreboard players operation #hsz ruby.vphys = #hd2z ruby.vphys
scoreboard players operation #hbn ruby.vphys = #hn2 ruby.vphys
function ruby.vphys:debug/hb_line
