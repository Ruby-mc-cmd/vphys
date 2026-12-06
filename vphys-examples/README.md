# vphys-examples

[日本語](README.ja.md)

Playable examples built with [ruby.vphys](../vphys). Put this in `datapacks` **together with vphys**.

Run `/function ruby.vphys_examples:menu` in game to get a clickable menu. Each numbered folder is one example, and `.root` in it is the function the menu runs. Examples that need setup or per-tick work have their own `load` and `tick`, which the top-level `load.mcfunction` and `tick.mcfunction` call.

| Folder | Contents |
|---|---|
| `01_scan_area/` | Make an 80×30×80 box around you the physics region. Press this first |
| `02_clear/` | Remove every object |
| `03_throwable_tnt/` | **Throwable TNT**. Right-click to throw it where you look; it explodes after 3 seconds. Item-use detection (advancement), `vel`, `tag`, `api/explode`, `api/remove` |
| `04_grab_beam/` | **Grab beam** (R.E.P.O.-style). Hold right-click to grab, left-click to switch modes, F to push away. Hooks into `#ruby.vphys:pre_tick` |
| `05_fragile_glass/` | Glass that breaks on a hard hit (adds a function to `#ruby.vphys:on_impact`) |
| `06_block/` | Show a block model (`block`) |
| `07_item/` | Show an item model (`item`, `scale`) |
| `08_bouncy_ball/` | `restitution`, `friction`, `drag` |
| `09_your_head/` | `spawn_head` |
| `10_pot/` | Decorated pot (`item` with `components`) |
| `11_tower/` | Stack 8 boxes |
| `12_pyramid/` | A 4-3-2-1 pyramid |
| `13_dominoes/` | 3-block-tall dominoes pushed with `api/impulse` |
| `14_launch_nearest/` | Launch the nearest object (`api/impulse`) |
| `15_inspect_nearest/` | Read the nearest object's state (`api/get`) |
| `16_impact_damage/` | Damage from `ruby.vphys.impact`  |

`menu.mcfunction` opens the menu (`dialog/menu.json`), and `tick.mcfunction` calls each example's `tick`.

Objects can't be spawned outside the physics region (`ruby.vphys:api/scan`).

Press **[Scan area]** in the menu (`/function ruby.vphys_examples:01_scan_area/.root`) to make an 80×30×80 box around you the region.

> The grab beam uses a custom enchantment, so **reopen the world** after installing (with `/reload` alone, left-click won't work).

## License

MIT (LICENSE). The bundled [ruby.raycast](https://github.com/Ruby-mc-cmd/ruby.raycast) (CC0) is used for the grab beam's line-of-sight check (THIRD_PARTY_NOTICES.md).
