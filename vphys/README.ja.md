# vphys

[English](README.md)

データパックだけで動く剛体物理エンジンです（Minecraft Java Edition 26.3）。

物が転がる・傾く・積み重なる・壁で跳ね返る・プレイヤーに押される、を mod なしで動かせます。使い方の例（投げる TNT、R.E.P.O. 風のグラブビームなど）は、別のサンプルデータパック `vphys-examples` にまとめています。

- 物体 1 つ = display エンティティ 1 体。位置や速度は storage に持ち、小数の計算は `/compute` で行います
- 地形の当たり判定は、範囲をあらかじめスキャンして storage に保存します（階段・フェンスなどの形もそのまま）
- 落ち着いた物は処理を止めるので、止まっている物はたくさん置いても軽く動きます

## 導入

1. このリポジトリをダウンロードし、ワールドの `datapacks` フォルダに入れます（`pack.mcmeta` があるフォルダごと）
2. **ワールドを開き直します**（サーバーは再起動）。カスタムエンチャントを使うので、`/reload` だけでは一部の機能が動きません
3. 物理が動く範囲を決めます。既定の範囲はないので、一度スキャンするまでは何も動きません。範囲は `/reload` しても残ります

```mcfunction
# プレイヤーのまわり 80 × 30 × 80 を物理が動く範囲にする
execute at @p run function ruby.vphys:api/scan {from:"~-40 ~-10 ~-40",to:"~40 ~20 ~40"}
```

> サーバーで使うときは `server.properties` を `allow-flight=true` にしてください。物の上に立っている間、クライアントからは空中に浮いて見えるので、そのままだとキックされます。

## まず試す

```mcfunction
# 目の前に金ブロックの箱を 1 つ出す
function ruby.vphys:spawn_item {args:{item:"minecraft:gold_block",size:0.5}}
# 頭上 3 ブロックから 10 個落とす
function ruby.vphys:debug/spawn_test
# 全部消す
function ruby.vphys:debug/clear
```

## 物体を出す

### spawn_item（どんなアイテムの見た目でも）

```mcfunction
function ruby.vphys:spawn_item {args:{item:"minecraft:diamond",size:0.4,scale:0.6,mass:2}}
function ruby.vphys:spawn_item {args:{item:"minecraft:iron_block",size:[1,0.5,1],pos:"~ ~3 ~",rot:[0,45,0]}}
```

`args` に書かなかった値は既定値になります。

| 引数 | 内容 | 既定値 |
|---|---|---|
| `item` | 見た目のアイテム。ID か `{id, components}` | `"minecraft:stone"` |
| `block` | 見た目をブロックそのものの形（block_display）にする。ID か `{id, properties}` | なし |
| `size` | 当たり判定の箱 `[x, y, z]` か数 1 つ（ブロック。0.05〜4） | `0.5` |
| `scale` | 見た目の大きさ | `size` と同じ |
| `offset` | 見た目のずれ `[x, y, z]` | `[0, 0, 0]` |
| `pos` | 中心の位置。`"~ ~ ~"`・`"^ ^ ^"`・絶対座標 | 実行者の前方、足元の少し上 |
| `rot` | 最初の向き `[x, y, z]`（度） | `[0, 0, 0]` |
| `mass` | 重さ [kg] | `4` |
| `gravity` | 重力 [m/s²] | `9.8` |
| `friction` | 摩擦係数 | `0.5` |
| `drag` | 空気抵抗 | `0.6` |
| `restitution` | 反発係数（0〜1。1 なら同じ高さまで跳ね続ける） | 設定の `restitution`（0.25） |
| `vel` | 最初の速さ `[x, y, z]` [m/s] | `[0, 0, 0]` |
| `spin` | 最初の回転 `[x, y, z]` [rad/s] | `[0, 0, 0]` |
| `tag` | 物体に付けるタグ（1 つ） | なし |

当たり判定はいつも箱（`size`）です。見た目のモデルの形には合わせないので、見た目に合わせて `size` を決めてください。

```mcfunction
# ケーキの形 (block_display)。当たり判定をケーキの大きさに合わせる
function ruby.vphys:spawn_item {args:{block:"minecraft:cake",size:[0.875,0.5,0.875],mass:1}}
# よく跳ねるボール
function ruby.vphys:spawn_item {args:{item:"minecraft:slime_block",size:0.4,mass:1,drag:0,friction:0.8,restitution:0.9}}
```

### spawn（ブロックの見た目。引数はすべて必要）

```mcfunction
function ruby.vphys:spawn {block:"minecraft:gold_block",pos:"~ ~2 ~",rot:[0,30,0],size:[0.8,0.5,0.6],mass:8,gravity:9.8,friction:0.5,drag:0.6}
```

### spawn_head（プレイヤーの頭）

```mcfunction
function ruby.vphys:spawn_head {args:{name:"Notch"}}
function ruby.vphys:spawn_head {args:{name:"Notch",scale:2}}
```

`name` を書かなければ実行したプレイヤー自身の頭です。ほかの引数は `spawn_item` と同じです。

## 物体を動かす・調べる（API）

`execute as <物体> run function ...` で実行します。物体にはタグ `ruby.vphys.obj` が付いています。

| 関数 | 内容 |
|---|---|
| `ruby.vphys:api/impulse {jx,jy,jz,rx,ry,rz}` | 撃力 `j` [kg·m/s] を、中心から `r` [ブロック] ずれた点に加える |
| `ruby.vphys:api/set_velocity {x,y,z}` | 速度を [m/s] で決める |
| `ruby.vphys:api/wake` | 止まっている物を動かし始める |
| `ruby.vphys:api/get` | 状態を storage `ruby.vphys:out obj` にコピーする |
| `ruby.vphys:api/remove` | イベントを出さずに消す |
| `ruby.vphys:api/set_visual {args:{scale,offset,item}}` | 見た目だけ変える（当たり判定はそのまま） |

```mcfunction
# いちばん近い物体を上に打ち上げる
execute as @n[tag=ruby.vphys.obj] run function ruby.vphys:api/impulse {jx:0,jy:40,jz:0,rx:0,ry:0,rz:0}
```

### 爆発

```mcfunction
# 視線の 4 ブロック先で爆発
execute anchored eyes positioned ^ ^ ^4 run function ruby.vphys:api/explode {power:1.0,r_obj:6.0,r_player:4.0}
# 細かく決める (書かなかった値は設定の explode)
execute positioned ~ ~ ~ run function ruby.vphys:api/explode_ex {args:{r_obj:5.0,r_player:0,fx:0b}}
```

## 地形

物理は、スキャンした範囲の地形しか見えません。範囲の外は空気として扱います。

| 関数 | 内容 |
|---|---|
| `ruby.vphys:api/scan {from:"x y z",to:"x y z"}` | 範囲を決めてスキャンし直す（`/reload` しても残る。上下はワールドの高さに収める） |
| `ruby.vphys:api/scan_area {from:"x y z",to:"x y z"}` | 範囲の一部だけ取り直す（地形を大きく変えたあと） |
| `ruby.vphys:api/update_block` | 実行位置のブロック 1 つを取り直す（置いた・壊したあと） |
| `ruby.vphys:api/rescan` | 今の範囲全体を取り直す（`/reload` のときも行う） |
| `ruby.vphys:api/scan_info` | 今の範囲とスキャンが終わったかを表示する |

```mcfunction
# ブロックを置いたあと
setblock 10 5 3 minecraft:stone
execute positioned 10 5 3 run function ruby.vphys:api/update_block
```

## 毎 tick の処理を足す

関数タグ `#ruby.vphys:pre_tick` に入れた関数は、物体の物理を計算する直前に毎 tick 呼ばれます（サンプルのグラブビームはここで動いています）。

プレイヤーにタグ `ruby.vphys.grab` を付け、スコア `ruby.vphys.gi` に物体の `ruby.vphys.id` を入れておくと、その物体とそのプレイヤーはぶつからなくなります（手で持っている物が体に当たらないようにするため）。

## プレイヤーとの接触

プレイヤーは物体を押せます。同梱の [PlayerMotion](https://github.com/Hirobao1/CustomEnchant_PlayerMotion) を使って、物体がプレイヤーを止めたり、物体の上に乗ったりもできます。設定の `player_push`・`player_block`・`player_stand` で変えられます。

## モブなどとの接触

プレイヤー以外のエンティティ（モブ・トロッコ・ボートなど）も物体とぶつかります。モブが歩いて物を押し、物がぶつかるとモブが押し返され、物はモブの上に載ります。

- 当たり判定はそのエンティティ本来の箱を 1/1024 ブロック単位で測って使います。`scale` 属性・子供・しゃがみなどの姿勢もそのまま反映されます。測り直しは 1 体ずつ 1 秒ごとで、結果はスコア `ruby.vphys.ew`（幅の半分）・`ruby.vphys.eh`（高さ）に 1024 倍で入ります
- `#ruby.vphys:no_contact` の種類（アイテム・矢・display など）と、タグ `ruby.vphys.nocollide` を付けたエンティティはぶつかりません
- 設定の `entity_collide`（0 で無効）、`entity_push`（モブが押す力）、`entity_mass`（押されるときのモブの重さ）で調整できます
- `NoAI` のモブは押されても動きません（物は押し返されます）

データパックを外す前には `function ruby.vphys:api/player_reset` を実行してください（プレイヤーに付けた属性を外します）。

## イベント

物体を実行者として、次の関数タグが呼ばれます。データは storage `ruby.vphys:event` に入ります。

| タグ | いつ | `ruby.vphys:event` |
|---|---|---|
| `#ruby.vphys:on_impact` | 設定の `impact_event` [m/s] 以上でぶつかったとき | `id`, `impact`（ぶつかった速さ） |
| `#ruby.vphys:on_break` | 範囲の下へ落ちて消えるとき | `id`, `cause`（`"fall"`） |

既定の処理（音・パーティクル）は `ruby.vphys:event/default_*` です。タグから外せば自分の処理に差し替えられます。

### 衝撃のスコア `ruby.vphys.impact`

ぶつかった tick だけ、スコア `ruby.vphys.impact` に衝撃の強さ（ぶつかった速さ [m/s] × 100）が入ります。次の tick には消えます。同じ tick に何度もぶつかったときは、いちばん強い値です。

| 何に付くか | いつ |
|---|---|
| 物体 | 地形・ほかの物体・プレイヤー・モブにぶつかった、爆発を受けた、プレイヤーに踏まれた |
| プレイヤー | 物体がぶつかってきた、物体を踏んだ、爆発で飛ばされた |
| モブなど | 物体がぶつかってきた |

設定の `impact_event`（既定 1 m/s）より弱い衝突では付きません。

```mcfunction
# 強くぶつかった物体 (5 m/s 以上) を光らせる
execute as @e[tag=ruby.vphys.obj,scores={ruby.vphys.impact=500..}] run effect give @s glowing 1
# 物がぶつかってきたプレイヤーにダメージ
execute as @a[scores={ruby.vphys.impact=800..}] run damage @s 2 minecraft:falling_block
```

> プレイヤーの前に出した直後（位置を指定しない `spawn_item` など）の物体は、10 秒間は衝突を知らせません。


## 液体（浮力と水流）

水と溶岩の中では浮力がかかります。物の重さ ÷ 体積（密度）が液体より小さければ浮き、大きければ沈みます。

- 例：0.5 ブロックの箱（体積 0.125 m³）は、重さ 125 kg より軽ければ水に浮きます
- 沈んでいる割合は、物の縦の 4 か所と水面の高さから計算します
- 液体の中では速さと回転が弱まります（溶岩のほうが強く弱まります）
- 流れている水の中では、水の流れる向き（水位が低いほう）へ押されます。落ちてくる水の中では下へ押されます
- 昆布・海草・泡の柱も水として扱います

設定の `water_density`・`lava_density`（密度）、`water_drag`・`lava_drag`（弱まり方）、`water_flow`（水流の強さ）で調整できます。`water_density` を 0 にすると水の浮力がなくなります。

## 設定

`data/ruby.vphys/function/config.mcfunction` を書き換えて `/reload` します。主なもの：

| 名前 | 内容 | 既定値 |
|---|---|---|
| `restitution` | 反発係数の既定値 | `0.25` |
| `max_speed` | 速さの上限 [ブロック/tick] | `1.0` |
| `sleep_ticks` | この tick 数遅いままなら処理を止める | `12` |
| `player_push` | プレイヤーが物を押す力 [N]（0 で押せない） | `600` |
| `explode` | 爆発の既定値 | |

## デバッグ

| 関数 | 内容 |
|---|---|
| `ruby.vphys:debug/spawn_test` | 頭上 3 ブロックから 10 個落とす |
| `ruby.vphys:debug/hitbox` | 当たり判定の箱をパーティクルで表示する（ON / OFF） |
| `ruby.vphys:debug/stats` | 動いている物と止まっている物の数を表示する |
| `ruby.vphys:debug/clear` | 物体を全部消す |

## 負荷の目安

シングルプレイでの実測です（PC によって変わります）。

- 同時に動いている物：0.5 ブロックの箱を狭い所に同時に落として、60〜70 個まで 20 TPS を保ちました
- 止まっている物：1,000 個置いても 1 tick 21〜27 ms で、20 TPS を保ちました
- 1 つの関数でたくさん出すと、コマンド数の上限（`max_command_sequence_length`、既定 65,536）に当たって途中で止まります。多く出すときは数 tick に分けてください（1 回 10〜30 個くらい）

## ファイル構成

使う人が呼ぶのは、`ruby.vphys/function/` 直下と `api/`・`debug/`・`event/` だけです。`internal/` の中は直接呼ばないでください（名前や中身が変わることがあります）。

```
data/
├─ minecraft/tags/function/   load.json・tick.json（Minecraft が自動で呼ぶ関数）
├─ ruby.vphys/
│  ├─ function/
│  │  ├─ config.mcfunction       設定（書き換えてよい）
│  │  ├─ load.mcfunction         /reload のときの準備
│  │  ├─ spawn*.mcfunction       物体を出す
│  │  ├─ api/                    物体を動かす・調べる・地形・爆発
│  │  ├─ debug/                  テスト用
│  │  ├─ event/                  イベントの既定の処理（音など）
│  │  ├─ tick/                   毎 tick の処理
│  │  │  ├─ terrain_scan         地形スキャンを少しずつ進める
│  │  │  ├─ explosion            予約された爆発を処理する
│  │  │  ├─ objects_even         id が偶数の物体の物理・`#ruby.vphys:pre_tick`・プレイヤーとの接触
│  │  │  ├─ objects_odd          id が奇数の物体の物理
│  │  │  └─ debug_draw           当たり判定の表示
│  │  └─ internal/               中のしくみ
│  │     ├─ object/              物体 1 つの処理（作る・読み書き・見た目・止める・消す）
│  │     ├─ terrain_collision/   地形との当たり判定と、速度・位置の修正
│  │     ├─ object_collision/    物体どうしの当たり判定
│  │     ├─ terrain_scan/        範囲のブロックを調べて storage に保存する
│  │     ├─ terrain_lookup/      保存した地形から 1 マス取り出す
│  │     ├─ block_shape/         ブロックの当たり判定の形を調べる
│  │     ├─ player_contact/      プレイヤーとの接触（block_mode は PlayerMotion で止めるモード）
│  │     ├─ entity_contact/      モブなどとの接触（判定の計算は player_contact と共通）
│  │     ├─ explosion/           爆発
│  │     ├─ fluid/               液体の浮力と水流
│  │     ├─ spawn/               物体を出すときの細かい処理
│  │     ├─ api/                 api/ の中身
│  │     └─ util/                補助
│  │     （gen/ は Python で生成した計算式です）
│  ├─ tags/                     イベント（on_impact・on_break）、物体のエンティティの種類、ぶつからないエンティティの種類、ブロックの形のグループ
│  └─ predicate/                プレイヤーの入力（ジャンプ・スニークなど）
├─ p_motion/                    同梱の PlayerMotion
```

## 制限

- 当たり判定はいつも箱です。物どうしの判定では、辺と辺の組み合わせを省いています
- 大きさは各軸 4 ブロックまでです
- 地形とは、物の表面に並べた点で判定します。点と点の間に入る細い出っ張りは見逃すことがあります
- 下の物が横に動いても、上に載った物はいっしょに運ばれません
- 液体の中では回転を起こす力（傾きを戻す力）はかからず、回転が弱まるだけです
- 水に浮いて漂っている物は、地面に接していないので処理を止めません（その間はコマンドを使い続けます）
- 止まっている物の上に水を流しても、その物は動き出しません（`api/wake` で起こしてください）
- モブの大きさが急に変わったときは、次に測り直すまで（最大 1 秒）前の大きさで判定します
- スキャンした範囲の外では物体を出せません（チャットに「This area has not been scanned.」と出して止めます）。範囲の下端から `kill_depth` 以上落ちた物体は消えます
- 座標は ±214,748 以内で使ってください

## ライセンス

MIT License（`LICENSE`）。同梱しているものは、それぞれのライセンスです（`THIRD_PARTY_NOTICES.md`）。

## クレジット

- [PlayerMotion](https://github.com/Hirobao1/CustomEnchant_PlayerMotion)（Hirobao、CC0）：プレイヤーに Motion を与える（`data/p_motion/`）
- [Bookshelf](https://github.com/mcbookshelf/bookshelf) の [mcdata](https://github.com/mcbookshelf/mcdata)（MPL-2.0）：ブロックの当たり判定の形のデータ
