execute as @n[tag=ruby.vphys.obj] run function ruby.vphys:api/get
tellraw @s [{text:"mass ",color:"gray"},{storage:"ruby.vphys:out",nbt:"obj.m"},{text:" kg  size ",color:"gray"},{storage:"ruby.vphys:out",nbt:"obj.s"},{text:"  velocity ",color:"gray"},{storage:"ruby.vphys:out",nbt:"obj.v"}]
