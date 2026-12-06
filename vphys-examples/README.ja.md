# vphys-examples

[English](README.md)

[ruby.vphys](../vphys) を使って作った、実際に遊べる機能のサンプルです。**vphys と一緒に** `datapacks` に入れて使います。

ゲーム内で `/function ruby.vphys_examples:menu` を実行すると、クリックで試せるメニューが出ます。番号の付いたフォルダ 1 つが 1 つのサンプルで、中の `.root` がメニューから呼ばれる入口です。準備や毎 tick の処理が要るサンプルは、フォルダの中に `load` と `tick` を持っていて、いちばん上の `load.mcfunction`・`tick.mcfunction` から呼んでいます。

| フォルダ | 内容 |
|---|---|
| `01_scan_area/` | まわり 80×30×80 を物理の範囲にする。最初に押す |
| `02_clear/` | 物体を全部消す |
| `03_throwable_tnt/` | **投げる TNT**。右クリックで投げ、3 秒で爆発。使うアイテムの検出（advancement）、`vel`、`tag`、`api/explode`、`api/remove` |
| `04_grab_beam/` | **グラブビーム**（R.E.P.O. 風）。右クリック長押しでつかむ、左クリックで切り替え、F で押し出す。`#ruby.vphys:pre_tick` に処理を足す例 |
| `05_fragile_glass/` | 強くぶつかると割れるガラス（`#ruby.vphys:on_impact` に関数を足す） |
| `06_block/` | ブロックの見た目（`block`） |
| `07_item/` | アイテムの見た目（`item`、`scale`） |
| `08_bouncy_ball/` | `restitution`・`friction`・`drag` |
| `09_your_head/` | `spawn_head` |
| `10_pot/` | 模様付きの壺（`item` に `components`） |
| `11_tower/` | 箱を 8 段積む |
| `12_pyramid/` | 4-3-2-1 のピラミッド |
| `13_dominoes/` | 高さ 3 ブロックのドミノを `api/impulse` で倒す |
| `14_launch_nearest/` | 近くの物を打ち上げる（`api/impulse`） |
| `15_inspect_nearest/` | 近くの物の状態を読む（`api/get`） |
| `16_impact_damage/` | `ruby.vphys.impact` でダメージ |

`menu.mcfunction` はメニュー（`dialog/menu.json`）を開き、`tick.mcfunction` は各サンプルの `tick` を呼びます。

物理の範囲（`ruby.vphys:api/scan`）の外では物体を出せません。

メニューの **[Scan area]**（`/function ruby.vphys_examples:01_scan_area/.root`）を押すと、プレイヤーのまわり 80×30×80 が範囲になります。

> グラブビームはカスタムエンチャントを使うので、入れたあとは **ワールドを開き直して** ください（`/reload` だけでは左クリックが効きません）。

## ライセンス

MIT（LICENSE）。同梱の [ruby.raycast](https://github.com/Ruby-mc-cmd/ruby.raycast)（CC0）はグラブビームのさえぎり判定に使っています（THIRD_PARTY_NOTICES.md）。
