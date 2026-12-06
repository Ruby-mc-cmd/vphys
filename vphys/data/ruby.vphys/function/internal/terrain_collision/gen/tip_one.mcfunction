execute store result score #t ruby.vphys run compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"tpl[0].x"},{type:"storage",storage:"ruby.vphys:w",path:"o.R.a00"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"tpl[0].z"},{type:"storage",storage:"ruby.vphys:w",path:"o.R.a20"}]}]} 1000
scoreboard players operation #bl0 ruby.vphys < #t ruby.vphys
scoreboard players operation #bh0 ruby.vphys > #t ruby.vphys
execute store result score #t ruby.vphys run compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"tpl[0].x"},{type:"storage",storage:"ruby.vphys:w",path:"o.R.a01"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"tpl[0].z"},{type:"storage",storage:"ruby.vphys:w",path:"o.R.a21"}]}]} 1000
scoreboard players operation #bl1 ruby.vphys < #t ruby.vphys
scoreboard players operation #bh1 ruby.vphys > #t ruby.vphys
execute store result score #t ruby.vphys run compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"tpl[0].x"},{type:"storage",storage:"ruby.vphys:w",path:"o.R.a02"}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"tpl[0].z"},{type:"storage",storage:"ruby.vphys:w",path:"o.R.a22"}]}]} 1000
scoreboard players operation #bl2 ruby.vphys < #t ruby.vphys
scoreboard players operation #bh2 ruby.vphys > #t ruby.vphys
