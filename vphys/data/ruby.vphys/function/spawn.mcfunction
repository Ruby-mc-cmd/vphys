$data modify storage ruby.vphys:w a set value {block:"$(block)",rot:$(rot),size:$(size),mass:$(mass),gravity:$(gravity),friction:$(friction),drag:$(drag)}
$execute positioned $(pos) summon minecraft:item_display run function ruby.vphys:internal/object/init
