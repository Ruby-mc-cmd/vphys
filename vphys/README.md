# vphys

[日本語](README.ja.md)

A rigid-body physics engine made only with a datapack (Minecraft Java Edition 26.3).

Objects roll, tip over, stack, bounce off walls and get pushed by players, all without mods. For usage examples (throwable TNT, an R.E.P.O.-style grab beam and more), see the separate datapack `vphys-examples`.

- One object = one display entity. Position and velocity live in storage, and fractional math is done with `/compute`
- Terrain collision comes from scanning a region in advance and saving it to storage (stairs, fences and other shapes are kept as they are)
- Objects that come to rest go to sleep, so many resting objects stay cheap

## Installation

1. Download this repository and put it in your world's `datapacks` folder (the folder that contains `pack.mcmeta`)
2. **Reopen the world** (restart the server). The bundled PlayerMotion uses a custom enchantment, so `/reload` alone is not enough for some features
3. Set the physics region. There is no default, so nothing works until you scan once. The region is kept across `/reload`:

```mcfunction
# Make an 80 × 30 × 80 box around the player the physics region
execute at @p run function ruby.vphys:api/scan {from:"~-40 ~-10 ~-40",to:"~40 ~20 ~40"}
```

> On a server, set `allow-flight=true` in `server.properties`. While a player stands on an object, the client sees them floating in the air and would otherwise be kicked.

## Quick start

```mcfunction
# Spawn one gold block box in front of you
function ruby.vphys:spawn_item {args:{item:"minecraft:gold_block",size:0.5}}
# Drop 10 boxes from 3 blocks above your head
function ruby.vphys:debug/spawn_test
# Remove everything
function ruby.vphys:debug/clear
```

## Spawning objects

### spawn_item (any item model)

```mcfunction
function ruby.vphys:spawn_item {args:{item:"minecraft:diamond",size:0.4,scale:0.6,mass:2}}
function ruby.vphys:spawn_item {args:{item:"minecraft:iron_block",size:[1,0.5,1],pos:"~ ~3 ~",rot:[0,45,0]}}
```

Anything you leave out of `args` uses its default.

| Argument | Meaning | Default |
|---|---|---|
| `item` | Item shown. An ID or `{id, components}` | `"minecraft:stone"` |
| `block` | Show the block model itself (block_display). An ID or `{id, properties}` | none |
| `size` | Collision box `[x, y, z]` or one number (blocks, 0.05 to 4) | `0.5` |
| `scale` | Visual size | same as `size` |
| `offset` | Visual offset `[x, y, z]` | `[0, 0, 0]` |
| `pos` | Center position. `"~ ~ ~"`, `"^ ^ ^"` or absolute | in front of the executor, slightly above the feet |
| `rot` | Initial rotation `[x, y, z]` (degrees) | `[0, 0, 0]` |
| `mass` | Mass [kg] | `4` |
| `gravity` | Gravity [m/s²] | `9.8` |
| `friction` | Friction coefficient | `0.5` |
| `drag` | Air resistance | `0.6` |
| `restitution` | Bounciness (0 to 1; 1 keeps bouncing to the same height) | config `restitution` (0.25) |
| `vel` | Initial velocity `[x, y, z]` [m/s] | `[0, 0, 0]` |
| `spin` | Initial spin `[x, y, z]` [rad/s] | `[0, 0, 0]` |
| `tag` | One tag to add to the object | none |

Collision is always a box (`size`). It does not follow the model's shape, so pick a `size` that matches how the object looks.

```mcfunction
# A cake (block_display). The model is smaller than a block, so keep scale at 1
function ruby.vphys:spawn_item {args:{block:"minecraft:cake",size:[0.875,0.5,0.875],scale:1,mass:1}}
# A very bouncy ball
function ruby.vphys:spawn_item {args:{item:"minecraft:slime_block",size:0.4,mass:1,drag:0,friction:0.8,restitution:0.9}}
```

### spawn (block model, every argument required)

```mcfunction
function ruby.vphys:spawn {block:"minecraft:gold_block",pos:"~ ~2 ~",rot:[0,30,0],size:[0.8,0.5,0.6],mass:8,gravity:9.8,friction:0.5,drag:0.6}
```

### spawn_head (player head)

```mcfunction
function ruby.vphys:spawn_head {args:{name:"Notch"}}
function ruby.vphys:spawn_head {args:{name:"Notch",scale:2}}
```

Without `name` it is the head of the player who ran it. Other arguments are the same as `spawn_item`.

## Moving and reading objects (API)

Run these with `execute as <object> run function ...`. Objects have the tag `ruby.vphys.obj`.

| Function | What it does |
|---|---|
| `ruby.vphys:api/impulse {jx,jy,jz,rx,ry,rz}` | Apply impulse `j` [kg·m/s] at offset `r` [blocks] from the center |
| `ruby.vphys:api/set_velocity {x,y,z}` | Set velocity in [m/s] |
| `ruby.vphys:api/wake` | Wake a sleeping object |
| `ruby.vphys:api/get` | Copy its state to storage `ruby.vphys:out obj` |
| `ruby.vphys:api/remove` | Remove it without firing events |
| `ruby.vphys:api/set_visual {args:{scale,offset,item}}` | Change only the visual (collision stays the same) |

```mcfunction
# Launch the nearest object upward
execute as @n[tag=ruby.vphys.obj] run function ruby.vphys:api/impulse {jx:0,jy:40,jz:0,rx:0,ry:0,rz:0}
```

### Explosions

```mcfunction
# Explode 4 blocks ahead of your eyes
execute anchored eyes positioned ^ ^ ^4 run function ruby.vphys:api/explode {power:1.0,r_obj:6.0,r_player:4.0}
# Fine control (anything left out uses config explode)
execute positioned ~ ~ ~ run function ruby.vphys:api/explode_ex {args:{r_obj:5.0,r_player:0,fx:0b}}
```

## Terrain

Physics only sees terrain inside the scanned region. Everything outside counts as air.

| Function | What it does |
|---|---|
| `ruby.vphys:api/scan {from:"x y z",to:"x y z"}` | Set a new region and scan it (kept across `/reload`; the bottom and top are clamped to the world height) |
| `ruby.vphys:api/scan_area {from:"x y z",to:"x y z"}` | Rescan part of the region (after big terrain changes) |
| `ruby.vphys:api/update_block` | Rescan the one block at the execution position (after placing or breaking it) |
| `ruby.vphys:api/rescan` | Rescan the whole current region (also done on `/reload`) |
| `ruby.vphys:api/scan_info` | Show the current region and whether the scan has finished |

```mcfunction
# After placing a block
setblock 10 5 3 minecraft:stone
execute positioned 10 5 3 run function ruby.vphys:api/update_block
```

## Adding your own per-tick logic

Functions in the function tag `#ruby.vphys:pre_tick` run every tick, right before object physics (the grab beam in the examples runs here).

If a player has the tag `ruby.vphys.grab` and the score `ruby.vphys.gi` holds an object's `ruby.vphys.id`, that player and that object don't collide (so an object held in hand doesn't hit the body).

## Contact with players

Players can push objects. With the bundled [PlayerMotion](https://github.com/Hirobao1/CustomEnchant_PlayerMotion), objects can also stop players and players can stand on objects. Change this with config `player_push`, `player_block` and `player_stand`.

## Contact with mobs and other entities

Entities other than players (mobs, minecarts, boats and so on) also collide with objects. Mobs push objects as they walk, objects push mobs back, and objects can rest on top of mobs.

- The hitbox is measured from the entity's real bounding box in 1/1024-block steps, so the `scale` attribute, babies and poses such as sneaking are all reflected. Each entity is re-measured once per second, and the result goes into the scores `ruby.vphys.ew` (half width) and `ruby.vphys.eh` (height), ×1024
- Entity types in `#ruby.vphys:no_contact` (items, arrows, displays, ...) and entities tagged `ruby.vphys.nocollide` don't collide
- Tune with config `entity_collide` (0 disables), `entity_push` (how hard mobs push) and `entity_mass` (mob mass when pushed)
- Mobs with `NoAI` don't move when pushed (objects still get pushed back)

Before removing the datapack, run `function ruby.vphys:api/player_reset` (it removes the attributes added to players).

## Events

These function tags run as the object. Data goes into storage `ruby.vphys:event`.

| Tag | When | `ruby.vphys:event` |
|---|---|---|
| `#ruby.vphys:on_impact` | A hit at or above config `impact_event` [m/s] | `id`, `impact` (hit speed) |
| `#ruby.vphys:on_break` | The object falls below the region and is removed | `id`, `cause` (`"fall"`) |

The default handlers (sound and particles) are `ruby.vphys:event/default_*`. Remove them from the tag to replace them with your own.

### Impact score `ruby.vphys.impact`

On the tick of a hit, the score `ruby.vphys.impact` holds the impact strength (hit speed [m/s] × 100). It is cleared on the next tick. If something is hit several times in one tick, it keeps the strongest.

| Who gets it | When |
|---|---|
| Objects | Hitting terrain, another object, a player or a mob; caught in an explosion; stepped on by a player |
| Players | Hit by an object, stepping on an object, thrown by an explosion |
| Mobs and other entities | Hit by an object |

Hits weaker than config `impact_event` (default 1 m/s) are not recorded.

```mcfunction
# Make objects that hit hard (5 m/s or more) glow
execute as @e[tag=ruby.vphys.obj,scores={ruby.vphys.impact=500..}] run effect give @s glowing 1
# Damage players hit by an object
execute as @a[scores={ruby.vphys.impact=800..}] run damage @s 2 minecraft:falling_block
```

> Objects spawned right in front of a player (`spawn_item` without `pos`, for example) don't report hits for their first 10 seconds.

## Liquids (buoyancy and flow)

Water and lava push objects up. An object floats if its mass ÷ volume (density) is lower than the liquid's, and sinks otherwise.

- Example: a 0.5-block box (0.125 m³) floats in water if it weighs less than 125 kg
- How deep it sits is computed from 4 heights along the object and the visible water surface (flowing water is lower)
- Speed and spin slow down in liquid (more in lava)
- Flowing water pushes objects toward where the water flows (the lower level). Falling water pushes them down
- Kelp, seagrass and bubble columns count as water

Tune with config `water_density` and `lava_density` (density), `water_drag` and `lava_drag` (slowdown), and `water_flow` (flow strength). Setting `water_density` to 0 turns off buoyancy in water.

## Configuration

Edit `data/ruby.vphys/function/config.mcfunction` and `/reload`. Main settings:

| Name | Meaning | Default |
|---|---|---|
| `restitution` | Default bounciness | `0.25` |
| `max_speed` | Max speed [blocks/tick] | `1.0` |
| `sleep_ticks` | Sleep after staying slow for this many ticks | `12` |
| `player_push` | Force players push objects with [N] (0 = can't push) | `600` |
| `explode` | Explosion defaults | |

## Debugging

| Function | What it does |
|---|---|
| `ruby.vphys:debug/spawn_test` | Drop 10 boxes from 3 blocks above your head |
| `ruby.vphys:debug/hitbox` | Show collision boxes with particles (toggle) |
| `ruby.vphys:debug/stats` | Show how many objects are active and sleeping |
| `ruby.vphys:debug/clear` | Remove every object |

## Performance

Measured in single player (your PC will differ).

- Active objects: dropping 0.5-block boxes into a small space all at once stayed at 20 TPS up to 60 to 70 boxes
- Resting objects: 1,000 of them took 21 to 27 ms per tick and stayed at 20 TPS
- Spawning many objects in one function can hit the command limit (`max_command_sequence_length`, default 65,536) and stop halfway. Spread large batches over several ticks (about 10 to 30 per tick)

## File layout

Only the functions directly in `ruby.vphys/function/` and in `api/`, `debug/` and `event/` are meant to be called. Don't call anything in `internal/` directly (names and behavior may change).

```
data/
├─ minecraft/tags/function/   load.json, tick.json (called by Minecraft)
├─ ruby.vphys/
│  ├─ function/
│  │  ├─ config.mcfunction       settings (edit freely)
│  │  ├─ load.mcfunction         setup on /reload
│  │  ├─ spawn*.mcfunction       spawn objects
│  │  ├─ api/                    move and read objects, terrain, explosions
│  │  ├─ debug/                  testing tools
│  │  ├─ event/                  default event handlers (sounds and so on)
│  │  ├─ tick/                   per-tick work
│  │  │  ├─ terrain_scan         advance the terrain scan a little each tick
│  │  │  ├─ explosion            run queued explosions
│  │  │  ├─ objects_even         physics for even ids, #ruby.vphys:pre_tick, player contact
│  │  │  ├─ objects_odd          physics for odd ids
│  │  │  └─ debug_draw           draw collision boxes
│  │  └─ internal/               internals
│  │     ├─ object/              one object (create, load/save, visuals, sleep, remove)
│  │     ├─ terrain_collision/   terrain collision and velocity/position correction
│  │     ├─ object_collision/    object vs object collision
│  │     ├─ terrain_scan/        read blocks in the region and save them to storage
│  │     ├─ terrain_lookup/      read one cell of saved terrain
│  │     ├─ block_shape/         find a block's collision shape
│  │     ├─ player_contact/      contact with players (block_mode stops them with PlayerMotion)
│  │     ├─ entity_contact/      contact with mobs and other entities (shares math with player_contact)
│  │     ├─ explosion/           explosions
│  │     ├─ fluid/               buoyancy and water flow
│  │     ├─ spawn/               details of spawning
│  │     ├─ api/                 the bodies of api/
│  │     └─ util/                helpers
│  │     (gen/ folders hold formulas generated with Python)
│  ├─ tags/                     events (on_impact, on_break), object entity types, non-colliding entity types, block shape groups
│  └─ predicate/                player input (jump, sneak and so on)
├─ p_motion/                    bundled PlayerMotion
```

## Limitations

- Collision is always a box. Object vs object checks skip edge-edge pairs
- Each side can be at most 4 blocks
- Terrain is checked with points spread over the object's surface. Thin bumps that fit between the points can be missed
- When the object underneath moves sideways, objects on top are not carried along
- In liquid there is no righting torque; spin only slows down
- Objects floating in water never touch the ground, so they don't sleep (they keep using commands meanwhile)
- Pouring water onto a sleeping object doesn't wake it (use `api/wake`)
- When a mob's size changes suddenly, the old size is used until the next measurement (up to 1 second)
- Objects can't be spawned outside the scanned region (chat says "This area has not been scanned."). Objects that fall `kill_depth` blocks below the region are removed
- Keep coordinates within ±214,748

## License

MIT License (`LICENSE`). Bundled works keep their own licenses (`THIRD_PARTY_NOTICES.md`).

## Credits

- [PlayerMotion](https://github.com/Hirobao1/CustomEnchant_PlayerMotion) (Hirobao, CC0): applies Motion to players (`data/p_motion/`)
- [mcdata](https://github.com/mcbookshelf/mcdata) from [Bookshelf](https://github.com/mcbookshelf/bookshelf) (MPL-2.0): block collision shape data
