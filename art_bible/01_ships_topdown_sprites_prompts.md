# 01｜全游戏 43 型战舰 2D 俯视精灵与旗舰鉴赏大图生产提示词库

> **文档角色**：《沉渊航路（Sunken Meridian）》【舰船、武器与 VFX 美术总监】签发之 Codex 批量生产工业规范。  
> **前置红线依赖**：执行本文档前必须同步加载 [`00_art_direction_master_and_qa_rules.md`](./00_art_direction_master_and_qa_rules.md)。本文档所有 Prompt 均以 `00` 号总指导书为最高准则（尤其严格封杀三曜财团的传统旋转炮塔、黑黄工业条纹与生锈铁铆钉，严格封杀裂瞳教派的低俗粘腻肉块，严格封杀苍白回波的传统章鱼触手怪）。  
> **资产覆盖总计**：共 **43 型 2D 正交俯视战舰精灵**（完整涵盖玩家 3 初始护卫舰 + 拾荒海盗 1 型 + 铁幕 5 级 + 三曜 6 级含特装清算号与禁忌巴别号 + 守灯 5 级 + 自由航商 5 级 + 回声 5 级 + 裂瞳 5 级 + 检疫看守者 5 级含铁棺级“零号熔断器” + 苍白回波 3 梯度含时折猎手/潮汐纺锤；注：梯度 IV“未来镜像舰队”由引擎在运行时对玩家编队贴图叠加苍白结晶 Shader 动态生成，无需静态精灵），外加 **8 幅 16:9 电影级 3/4 顶级旗舰/Boss 百科鉴赏大图**。

---

## 一、2D 俯视精灵引擎技术红线与 Codex 管线参数

所有 43 型战舰的 2D 游戏精灵图必须无条件满足以下技术规范，供 Codex 批处理管线直接执行生成、抠图与降采样：

1. **强制朝向与零透视**：100% 严格 90° 正交垂直俯视（`Strictly orthographic 90-degree top-down vertical view`），舰首严格指向正上方（12 点钟方向 / `Y-` 轴），对称舰船绝对中轴对齐。
2. **全局唯一光向**：统一由**左上方 45° 投射的冷白色硬朗主光源**照亮金属/陶瓷/骨构浮雕细节，右下方仅留极弱冷蓝虚空反光，确保炮塔与多派系舰船同屏拼接时阴影方向 100% 一致。
3. **纯黑透明提取背景**：源图背景强制为纯净绝对死黑 `#000000`（`NO stars, NO nebula, NO fog, NO thruster bloom outside hull`），避免羽化光晕污染边缘 Alpha 通道。引擎推进尾焰与能量护盾由 `02` 文档的独立 VFX 贴图在运行时叠加。
4. **武器炮座预留规范**：需挂载独立可旋转炮塔的舰位（铁幕/航商/玩家/回声/守灯/裂瞳部分炮位），舰体表面必须绘制成干净的**嵌入式装甲圆槽/八边形凹槽**（`recessed empty turret sockets`）；三曜财团、检疫看守者及苍白回波绝不使用传统外露炮塔，改用无缝内置发射狭缝与平面晶镜窗口；铁幕脊轴磁轨炮等固定主炮直接绘制于舰体龙骨内部。
5. **严格像素比例尺与画布占比**：
   * 护卫舰（Frigate，120~240 m）：源图 `1024x1024` → 导出透明 PNG **`128x128` px**（船体占画布高度约 75%）
   * 驱逐舰（Destroyer，300~550 m）：源图 `1024x1024` → 导出透明 PNG **`256x256` px**（船体占画布高度约 80%）
   * 巡洋舰 / 重巡（Cruiser，700~1,500 m）：源图 `1024x1024` → 导出透明 PNG **`384x384` px**（船体占画布高度约 85%）
   * 无畏舰 / 战列舰 / 母舰 / 巴别号（Capital，1,600~5,500 m）：源图 `2048x2048` → 导出透明 PNG **`512x512` px**（船体占画布高度约 88%）
   * 旗舰 16:9 电影级百科鉴赏大图：直接输出 **`1920x1080` px**（PNG/JPG，不抠底）

---

## 二、全游戏 43 型战舰与 8 幅旗舰大图总览索引表

| 编号 | 所属势力 | 舰船中文名（英文名） | `asset_id` | 导出分辨率 | 优先级 | 16:9 大图 |
| :---: | :--- | :--- | :--- | :---: | :---: | :---: |
| 01 | 玩家初始 | 寻星号（Star-Seeker） | `ship_player_frigate_starseeker` | `128x128` | `P0` | — |
| 02 | 玩家初始 | 铆钉号（Rivet） | `ship_player_frigate_rivet` | `128x128` | `P0` | — |
| 03 | 玩家初始 | 灰隼号（Ash-Falcon） | `ship_player_frigate_ashfalcon` | `128x128` | `P0` | — |
| 04 | 拾荒海盗 | 锈牙改装艇（Rust-Fang Raider） | `ship_pirate_frigate_rustfang` | `128x128` | `P0` | — |
| 05 | 铁幕统合局 | 哨兵级护卫舰（Sentinel-Class） | `ship_iron_frigate_sentinel` | `128x128` | `P0` | — |
| 06 | 铁幕统合局 | 铁壁级驱逐舰（Bulwark-Class） | `ship_iron_destroyer_bulwark` | `256x256` | `P0` | — |
| 07 | 铁幕统合局 | 堡垒级巡洋舰（Citadel-Class） | `ship_iron_cruiser_citadel` | `384x384` | `P1` | — |
| 08 | 铁幕统合局 | 镇渊级重巡洋舰（Abyss-Warden） | `ship_iron_heavycruiser_abysswarden` | `384x384` | `P1` | — |
| 09 | 铁幕统合局 | 铁律级无畏主力舰（Iron-Law Class） | `ship_iron_dreadnought_iron_law` | `512x512` | `P1` | **有** |
| 10 | 三曜财团 | 棱镜级无人护卫舰（Prism-Class） | `ship_trihelix_frigate_prism` | `128x128` | `P0` | — |
| 11 | 三曜财团 | 折光级折隙驱逐舰（Refractor-Class） | `ship_trihelix_destroyer_refractor` | `256x256` | `P0` | — |
| 12 | 三曜财团 | 特装“清算号”精英驱逐（The Liquidator） | `ship_trihelix_boss_liquidator` | `256x256` | `P0` | — |
| 13 | 三曜财团 | 典律级巡洋舰（Axiom-Class） | `ship_trihelix_cruiser_axiom` | `384x384` | `P1` | — |
| 14 | 三曜财团 | 螺旋级无畏主力舰（Helix-Class） | `ship_trihelix_dreadnought_helix` | `512x512` | `P1` | **有** |
| 15 | 三曜财团 | 禁忌原型主力舰“巴别号”（The Babel） | `ship_trihelix_capital_babel` | `512x512` | `P1` | **有** |
| 16 | 守灯修会 | 提灯级护卫艇（Lantern-Class） | `ship_wick_frigate_lantern` | `128x128` | `P1` | — |
| 17 | 守灯修会 | 警钟级苦行驳船（Tocsin-Class） | `ship_wick_destroyer_tocsin` | `256x256` | `P0` | — |
| 18 | 守灯修会 | 燃烛级巡洋舰（Taper-Class） | `ship_wick_cruiser_taper` | `384x384` | `P1` | — |
| 19 | 守灯修会 | 守夜级重型巡洋舰（Vigil-Class） | `ship_wick_heavycruiser_vigil` | `384x384` | `P2` | — |
| 20 | 守灯修会 | 长明方舟级重铅母舰（Eternal-Ark） | `ship_wick_carrier_eternal_ark` | `512x512` | `P1` | **有** |
| 21 | 自由航商行会 | 骡马级武装商船（Mule-Class） | `ship_syndicate_frigate_mule` | `128x128` | `P0` | — |
| 22 | 自由航商行会 | 暗枭级走私护卫舰（Nightjar-Class） | `ship_syndicate_frigate_nightjar` | `128x128` | `P1` | — |
| 23 | 自由航商行会 | 铁镐级武装采矿驱逐舰（Pickaxe-Class） | `ship_syndicate_destroyer_pickaxe` | `256x256` | `P1` | — |
| 24 | 自由航商行会 | 商队级武装矿业巡洋舰（Caravan-Class） | `ship_syndicate_cruiser_caravan` | `384x384` | `P1` | — |
| 25 | 自由航商行会 | 金秤级武装巨型商船（Gilded-Scale） | `ship_syndicate_capital_gilded_scale` | `512x512` | `P2` | **有** |
| 26 | 回声研究院 | 星盘级探测护卫舰（Astrolabe-Class） | `ship_echo_frigate_astrolabe` | `128x128` | `P0` | — |
| 27 | 回声研究院 | 音叉级电子战驱逐舰（Tuning-Fork） | `ship_echo_destroyer_tuning_fork` | `256x256` | `P1` | — |
| 28 | 回声研究院 | 棱镜眼级异常打捞轻巡（Oculus-Prism） | `ship_echo_cruiser_oculus_prism` | `384x384` | `P2` | — |
| 29 | 回声研究院 | 经纬仪级移动信标重巡（Theodolite） | `ship_echo_heavycruiser_theodolite` | `384x384` | `P1` | — |
| 30 | 回声研究院 | 钟摆级深空科研母舰（Pendulum-Class） | `ship_echo_carrier_pendulum` | `512x512` | `P1` | **有** |
| 31 | 裂瞳教派 | 殉道冲撞艇（Martyr-Class） | `ship_splitpupil_frigate_martyr` | `128x128` | `P0` | — |
| 32 | 裂瞳教派 | 剥皮级近距撕裂驱逐舰（Flayer-Class） | `ship_splitpupil_destroyer_flayer` | `256x256` | `P1` | — |
| 33 | 裂瞳教派 | 泣膜级生物母巢轻巡（Weeping-Membrane） | `ship_splitpupil_cruiser_weeping_membrane` | `384x384` | `P2` | — |
| 34 | 裂瞳教派 | 裂睑级重型突击巡洋舰（Split-Lid） | `ship_splitpupil_heavycruiser_split_lid` | `384x384` | `P1` | — |
| 35 | 裂瞳教派 | 破盲级血肉机械无畏舰（Blind-Breaker） | `ship_splitpupil_dreadnought_blind_breaker` | `512x512` | `P1` | **有** |
| 36 | 检疫看守者 | 闸刀级无人截击护卫舰（Guillotine） | `ship_warden_frigate_guillotine` | `128x128` | `P1` | — |
| 37 | 检疫看守者 | 铅印级反相位驱逐舰（Lead-Seal） | `ship_warden_destroyer_lead_seal` | `256x256` | `P2` | — |
| 38 | 检疫看守者 | 火葬炉级检疫消毒巡洋舰（Cremator） | `ship_warden_cruiser_cremator` | `384x384` | `P2` | — |
| 39 | 检疫看守者 | 黑匣级壁垒封锁战列舰（Black-Box） | `ship_warden_battleship_black_box` | `512x512` | `P2` | — |
| 40 | 检疫看守者 | 铁棺级清道夫母舰“零号熔断器”（Iron-Coffin） | `ship_warden_capital_iron_coffin` | `512x512` | `P1` | **有** |
| 41 | 苍白回波 | 梯度 I：苍白回波·轻型残影（Pale Echo Wisp） | `ship_abyss_echo_wisp` | `128x128` | `P0` | — |
| 42 | 苍白回波 | 梯度 II：缝合幽灵船（Stitched Husk） | `ship_abyss_echo_stitched_husk` | `384x384` | `P1` | — |
| 43 | 苍白回波 | 梯度 III：时折猎手/潮汐纺锤（Tidal Spindle） | `ship_abyss_echo_tidal_spindle` | `384x384` | `P2` | — |

---

## 三、玩家初始护卫舰与拾荒海盗（`player_pirate`｜共 4 型）

### 01｜寻星号（Star-Seeker · 玩家测绘员开局护卫舰）
* **`asset_id`**：`ship_player_frigate_starseeker`
* **目标输出路径**：`assets/sprites/ships/player_pirate/ship_player_frigate_starseeker.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`128x128` px**（船体占画布高度 75%）
* **优先级**：`P0`（序章可选主角座舰）
* **设计锚点与炮座规范**：旧民用深空测绘艇底盘，略呈修长菱形仪控布局，主色氧化银灰 `#8C949E` 与风化浅陶白 `#C8C4B8` 拼装，舰首两侧延伸出两根精密仪器黄铜 `#A38A5C` 射电长臂天线与暗钴蓝测绘标线，背部嵌有 2 处小型 `recessed empty turret sockets`（前中、后背）与 1 个微型冷却光学球罩（冰蓝 `#78B7D0` 微光点）。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A weathered civilian deep-space survey frigate ("Star-Seeker", 160m class), slender symmetric diamond-hull chassis clad in matte off-white ceramic thermal tiles (#C8C4B8) and oxidized titanium-silver steel (#8C949E) with faded cobalt-blue metric calibration stripes and subtle micrometeorite scratches. Twin delicate oxidized brass (#A38A5C) parabolic sensor booms extend straight forward from the bow flanks, framing a dark recessed optical survey dome with tiny cold ice-blue (#78B7D0) status pinhole lights. Two clean circular recessed empty armored turret sockets flush-mounted on the dorsal deck, compact rear dual cold thruster nozzles completely unlit, authentic grounded hard sci-fi engineering wear, crisp specular metal edges.
```

---

### 02｜铆钉号（Rivet · 玩家退役炮手长开局护卫舰）
* **`asset_id`**：`ship_player_frigate_rivet`
* **目标输出路径**：`assets/sprites/ships/player_pirate/ship_player_frigate_rivet.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`128x128` px**（船体占画布高度 75%）
* **优先级**：`P0`（序章可选主角座舰）
* **设计锚点与炮座规范**：脱役翻修的粗犷重甲边防炮艇，造型短宽墩实如锤头，炮铜铁灰 `#3A3F44` 粗轧冷铆钢板 + 斑驳修补的暗铁红 `#7A2828` 旧军团条纹，舰首焊装厚重斜面防爆钢盾，前背左右对称预留 2 个中型圆凹槽炮座，中央背脊预留 1 个导弹挂井凹槽，全舰盲视窄缝舰桥透出极微弱琥珀色 `#D99326` 狭缝灯。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A rugged decommissioned heavy gunboat frigate ("Rivet", 175m class), squat boxy armored wedge hull built from thick cold-rolled gunmetal-grey steel slabs (#3A3F44) covered in heavy rivets, welded field-repair patches, and chipped faded dark crimson military stripes (#7A2828). A slanted solid bolted blast-deflector plow reinforces the blunt nose, with a deeply buried windowless armored command bridge showing only a hair-thin dim amber (#D99326) optic slit. Two symmetric medium circular recessed empty armored turret sockets flanking the forward shoulders and one central recessed missile bay hatch, heavy soot stains around armored vents, stubby triple unlit rear chemical engine bells, ultra-detailed gritty worn industrial steel.
```

---

### 03｜灰隼号（Ash-Falcon · 玩家铅盐走私贩开局护卫舰）
* **`asset_id`**：`ship_player_frigate_ashfalcon`
* **目标输出路径**：`assets/sprites/ships/player_pirate/ship_player_frigate_ashfalcon.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`128x128` px**（船体占画布高度 75%）
* **优先级**：`P0`（序章可选主角座舰）
* **设计锚点与炮座规范**：轻快修长的掠翼高速走私改装艇，采用工业焦灰棕 `#4A433D` 吸波暗涂装拼装磨损暗金 `#B58D3D` 边条与褪色海运蓝小货舱门，尾部配备夸张的超规格加长哑光双联低特征过载喷口，舰脊中轴预留 1 个前置轻型凹槽炮座与两侧隐蔽式折叠舱盖。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A fast, agile kitbashed smuggler frigate ("Ash-Falcon", 145m class), low-profile swept-wing dart silhouette coated in scorched matte industrial brown-grey (#4A433D) radar-damping plating patched with tarnished dull-gold trim (#B58D3D) and two flush-strapped faded maritime-blue belly cargo hatches. Slightly asymmetric starboard radiator vane and heat-shrouded oversized twin rear overdrive engine baffles (completely unlit nozzles). One clean forward-center circular recessed empty turret socket and twin concealed sliding hardpoint bay doors along the wing roots, realistic oil grime, chipped paint, and riveted utilitarian welds.
```

---

### 04｜锈牙改装艇（Rust-Fang Raider · 拾荒海盗护卫舰）
* **`asset_id`**：`ship_pirate_frigate_rustfang`
* **目标输出路径**：`assets/sprites/ships/player_pirate/ship_pirate_frigate_rustfang.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`128x128` px**（船体占画布高度 75%）
* **优先级**：`P0`（M0-1 序章教学首战敌舰）
* **设计锚点与炮座规范**：极度粗糙杂乱的废土拼装海盗掠夺艇，明显不对称骨架：由废弃小行星矿用拖船车头强行焊上生锈的废弃货柜铁板、裸露钢管桁架、锯齿状粗糙撞刺与不同色块二手废铁（锈红 `#8F4D2A`、脏黄 `#B89334`、焦黑废钢），舰背歪斜焊着 1 个简陋环形凹槽炮座。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A crude, aggressively asymmetric scrap-pirate raider frigate ("Rust-Fang", 125m class) hastily welded from a derelict asteroid tug chassis and mismatched salvaged hull plates. Exposed girder scaffolding, corroded rust-orange (#8F4D2A) and grimy charcoal scrap panels, jagged welded iron prow spikes, peeling faded dirty-yellow hazard paint scraps, external fuel drums strapped with metal bands, and heavy exhaust soot streaks. One rough off-center circular recessed empty turret socket welded atop the dorsal frame, mismatched twin unlit rear thruster bells, hyper-realistic decayed junkyard hard sci-fi metal textures.
```

---

## 四、铁幕统合局（`iron`｜5 级完整舰队）

> **派系铁律检查**：主色炮铜铁灰 `#3A3F44` + 褪色旧帝国暗红 `#7A2828` + 极细盲视缝琥珀 `#D99326`；**绝对无任何光学舷窗、绝无流线曲面、绝无华丽光盾**；重铆钉、厚阶梯叠层钢甲、防撞斜面挡板与大型实弹凹槽炮座。

### 05｜哨兵级护卫舰（Sentinel-Class Frigate）
* **`asset_id`**：`ship_iron_frigate_sentinel`
* **目标输出路径**：`assets/sprites/ships/iron/ship_iron_frigate_sentinel.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`128x128` px**（船体占画布高度 75%）
* **优先级**：`P0`（第一幕内环主力巡逻与拦截单位）
* **设计锚点与炮座规范**：短粗厚重的楔形铁块巡逻艇，舰首焊死整块倾斜厚钢防破片挡板，船肩喷涂褪色暗红识别斜带与探照灯暗盒，中脊正中预留 1 个大型圆凹槽炮座，两翼各预留 1 个小型点防凹槽。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Iron Directorate "Sentinel-Class" armored patrol frigate (180m class), compact brutalist boxy wedge hull built from thick matte gunmetal-grey cold-rolled lead-steel slabs (#3A3F44) studded with heavy rivets and crisp armor seams. A thick sloped solid steel blast shield crowns the blunt prow flanked by unlit shuttered floodlight housings; weathered faded dark crimson imperial stripes (#7A2828) and tiny white industrial hull stencil markings line the armored shoulders. Completely windowless blind fortress bridge with only a microscopic amber (#D99326) optic slit. One central medium circular recessed empty armored turret socket and two small flank point-defense recessed sockets, three chunky unlit armored rear engine vents, oppressive brutalist realism.
```

---

### 06｜铁壁级驱逐舰（Bulwark-Class Destroyer）
* **`asset_id`**：`ship_iron_destroyer_bulwark`
* **目标输出路径**：`assets/sprites/ships/iron/ship_iron_destroyer_bulwark.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`256x256` px**（船体占画布高度 80%）
* **优先级**：`P0`（第一幕 M1-2 核心强敌）
* **设计锚点与炮座规范**：标志性“重锤头”宽大扁平舰首，前端为三层叠压式重钢护盾挡板；宽肩左右对称设 2 个大型凹槽主炮座，中段并排镶嵌 4 组矩形垂直高爆导弹井暗盖，尾部收缩为四联工业装甲喷口。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Iron Directorate "Bulwark-Class" frontline heavy destroyer (420m class), unmistakable wide hammerhead brutalist battleship silhouette. Broad triple-layered bolted gunmetal-grey composite steel prow shield (#3A3F44) bearing battle pitting, weld scars, and weathered faded dark crimson imperial recognition bands (#7A2828). Completely windowless buried command citadel with narrow armored radiator louvers and a hairline dim amber sensor slit (#D99326). Two large symmetric circular recessed empty armored turret sockets positioned behind the wide bow armor, four recessed rectangular armored missile silo bay doors aligned across the mid-hull deck, two small rear flank point-defense sockets, and four heavy unlit armored thruster nozzles at the stern. Heavy authoritarian industrial steel texture, high micro-detail.
```

---

### 07｜堡垒级巡洋舰（Citadel-Class Cruiser）
* **`asset_id`**：`ship_iron_cruiser_citadel`
* **目标输出路径**：`assets/sprites/ships/iron/ship_iron_cruiser_citadel.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`384x384` px**（船体占画布高度 85%）
* **优先级**：`P1`（铁幕正规战线中坚）
* **设计锚点与炮座规范**：宛如一战铁甲无畏舰太空化的巨型阶梯状装甲箱体；舰背呈“品”字形阶梯式排布 3 座大型重炮凹槽（前二后一背负式），两侧长舷密布外挂反应装甲块、液压散热百叶与 6 个小型点防圆凹槽。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Iron Directorate "Citadel-Class" line-of-battle cruiser (950m class), monumental stepped armored fortress block devoid of any aerodynamic curves. Constructed of terraced dark gunmetal-grey riveted steel plates (#3A3F44), bolted reactive armor bricks along the broadsides, weathered faded crimson stripes (#7A2828), and microscopic white industrial stencil numbering. Zero optical windows anywhere, deep recessed blind bridge bunker with faint amber slit light (#D99326). Three large circular recessed empty heavy turret sockets arranged in a classic triangular superfiring battleship layout (two forward flanks, one elevated rear spine), flanked by six small recessed point-defense turret sockets and heavy armored blast bulkheads. Six massive unlit armored stern engine bells, intricate naval scale panel seams and propellant soot stains.
```

---

### 08｜镇渊级重巡洋舰（Abyss-Warden Heavy Cruiser）
* **`asset_id`**：`ship_iron_heavycruiser_abysswarden`
* **目标输出路径**：`assets/sprites/ships/iron/ship_iron_heavycruiser_abysswarden.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`384x384` px**（船体占画布高度 85%）
* **优先级**：`P1`（净世稽查署反异端/反裂瞳特化主力）
* **设计锚点与炮座规范**：较堡垒级更加狭长阴沉，通体涂覆更深沉的吸光铅黑防辐射涂料 `#282C30` 与醒目的净世稽查署暗红十字锁链徽记；舰首并排嵌入厚重双层铅封伸缩护板，中轴直列 2 座大型反折隙破片炮凹槽与 2 处侧舷重导弹凹槽，无任何光学穹顶。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Iron Directorate inquisitorial "Abyss-Warden" heavy anti-anomaly cruiser (1,280m class), elongated sinister angular brutalist warship sheathed in extra-thick dark matte lead-black anti-radiation slabs (#282C30) and riveted dark gunmetal steel (#3A3F44). Bold weathered dark crimson iron-gate and chain insignia (#7A2828) painted across the stern deck. Totally blind windowless fortress superstructure sealed beneath heavy retractable lead shutters with zero optical glass domes and a tiny dim amber telemetry slit (#D99326). Two heavy centerline circular recessed empty armored turret sockets, two recessed forward flank flak-mortar bays, and four small point-defense sockets, heavy external ammo-feed rails and bolted lead shielding seams, six unlit armored rear drive ports.
```

---

### 09｜铁律级无畏主力舰（Iron-Law Class Dreadnought）★ 旗舰
* **`asset_id`**：`ship_iron_dreadnought_iron_law`
* **目标输出路径**：`assets/sprites/ships/iron/ship_iron_dreadnought_iron_law.png`
* **源图 / 目标导出分辨率**：`2048x2048` → **`512x512` px**（船体占画布高度 88%）
* **优先级**：`P1`（铁幕最高旗舰与终局主战巨兽）
* **设计锚点与炮座规范**：全长 1,600+ 米的野兽派八边形钢铁山脉；**固定主武备直绘船体**：舰首正中贯穿前三分之二船体裂开一条漆黑深邃的**双联脊轴超重型磁轨巨炮炮槽**（内部清晰可见粗大冷钢双联电磁导轨与重型蓄能线圈）；两侧钢铁梯田甲板对称预留 **6 座大型主炮凹槽** + 12 组导弹井暗盖 + 8 座小型点防凹槽；尾部八座巨型无焰熄灭喷口。微细装甲接缝与极小照明点拉满千米级巨物尺度感。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Iron Directorate "Iron-Law Class" colossal brutalist dreadnought capital battleship (1,650m megascale). Monolithic heavy octagonal terraced fortress hull forged from thousands of micro-detailed gunmetal-grey riveted composite steel slabs (#3A3F44), dark charcoal substructure (#1E2124), and stark weathered faded dark crimson imperial stripes (#7A2828). Split straight down the front two-thirds of the central spine is a monumental dark recessed twin-barrel spinal kinetic railgun trench displaying twin massive fixed heavy steel accelerator rails and cooling coils built directly into the hull. Flanking the spinal trench on terraced battleship decks are six large symmetric circular recessed empty heavy turret sockets, twelve recessed armored missile silo hatches, and eight tiny point-defense sockets. Completely windowless buried armored command citadel with microscopic amber slit beacons (#D99326), eight colossal unlit armored rear engine housings, awe-inspiring true kilometer-scale greebles and soot weathering.
```

#### 【16:9 电影级 3/4 鉴赏 / 百科大图 Prompt】
* **`asset_id`**：`codex_ship_iron_dreadnought_iron_law`
* **目标输出路径**：`assets/illustrations/codex_ships/codex_ship_iron_dreadnought_iron_law.png`
* **导出分辨率**：`1920x1080` px｜**优先级**：`P1`

```text
Cinematic photorealistic hard sci-fi spaceship encyclopedia hero illustration, AAA film style of Dune, EVE Online, and The Expanse. The "Iron-Law Class" 1.65-kilometer brutalist dreadnought battleship of the Iron Directorate emerging menacingly in a dramatic 3/4 heroic wide shot from shadowy iron orbital drydock gantries above a dim industrial mining world. Monolithic octagonal gunmetal-grey (#3A3F44) riveted lead-steel armor monolith, zero optical windows, weathered faded dark crimson imperial stripes (#7A2828) and industrial stencil numbering. Down its massive bow yawns a recessed twin-barrel spinal kinetic railgun trench beginning to glow with violent fiery orange-white muzzle charge (#FF6B2B), flanked by terraced heavy twin ballistic turrets and broadside missile silos, while eight titanic rear chemical-fusion thrusters roar with blazing orange-red industrial exhaust plumes. Tiny boxy Sentinel frigates sweep harsh cold-white searchlights across drifting orbital ice vapor and sparks. Overwhelming megatonnage scale, 35mm cinema photography, volumetric rim lighting, 8k, --ar 16:9
```

---

## 五、三曜财团（`tri_helix`｜6 级含特装清算号与禁忌巴别号）

> **最高红线核验（必须严格遵守 `00` 号规范）**：主色无菌珍珠白纳米陶瓷 `#E4E8EC` + 镜面暗钛 `#20242A` + 内嵌极细电青能量缝 `#5CE6FF`（禁忌核心：紫金 `#6A2C91`/`#D4AF5A`）；**严禁出现任何传统旋转炮塔、严禁出现黑黄工业警示条纹、严禁出现粗糙铁铆钉或生锈废铁！** 所有武器出口全部表现为与流线陶瓷表面无缝齐平的嵌入式发射凹槽/光学窗。

### 10｜棱镜级无人护卫舰（Prism-Class Autonomous Frigate）
* **`asset_id`**：`ship_trihelix_frigate_prism`
* **目标输出路径**：`assets/sprites/ships/tri_helix/ship_trihelix_frigate_prism.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`128x128` px**（船体占画布高度 75%）
* **优先级**：`P0`（第一幕高频精英无人舰）
* **设计锚点与炮座规范**：锋利修长的白色刃状箭簇构型，极薄锐利双掠翼，彻底无驾驶舱视窗；无缝珍珠白陶瓷表面与镜面暗钛内骨架交界处透出极细电青微光线条，双翼前缘平整内嵌 2 处极小型圆形凹槽光学接口（无任何传统凸起炮塔）。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Tri-Helix Corp "Prism-Class" sleek autonomous reconnaissance frigate (155m class), razor-sharp symmetrical white-blade arrowhead silhouette with ultra-thin swept wings and zero crew cockpit windows. Sculpted seamlessly from sterile pearlescent white nano-ceramic composite armor (#E4E8EC) over dark mirror-polished titanium sub-chassis (#20242A), accented with razor-thin flush electric-cyan energy conduit lines (#5CE6FF) strictly contained inside hull grooves. Two flush smooth circular recessed empty emitter sockets seamlessly integrated into the sleek wing roots, zero rivets, zero rust, zero hazard stripes, zero traditional rotating gun turrets, ultra-clean sterile surgical precision, sleek unlit ion drive slits at the rear.
```

---

### 11｜折光级折隙驱逐舰（Refractor-Class Phase Destroyer）
* **`asset_id`**：`ship_trihelix_destroyer_refractor`
* **目标输出路径**：`assets/sprites/ships/tri_helix/ship_trihelix_destroyer_refractor.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`256x256` px**（船体占画布高度 80%）
* **优先级**：`P0`（第一幕后期高威胁折隙突击舰）
* **设计锚点与炮座规范**：优雅而充满冷酷科技感的非对称双体新月箭簇船壳，左右双弧形白陶瓷主壳体之间镂空，中央用镜面暗钛力学肋骨悬空锁定一枚黑曜石折射透镜晶体（透出微弱电青与极淡紫晶反光），双体前端各无缝内嵌 1 处中型平齐凹槽发射口。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Tri-Helix Corp "Refractor-Class" phase-blink assault destroyer (380m class), striking sleek asymmetric twin-hull crescent-arrowhead configuration crafted from seamless sterile pearlescent white ceramic armor (#E4E8EC) and polished mirror-dark titanium substructure (#20242A). Suspended within the central hollow gap between the twin streamlined hulls is a dark faceted obsidian phase-refraction lens ring with razor-thin contained electric-cyan (#5CE6FF) calibration seams. Two flush medium circular recessed empty energy-emitter sockets smoothly recessed into the forward nacelles, zero rivets, zero weathered rust, zero yellow-black hazard stripes, zero mechanical gun turrets, unlit precision ion vents at the stern, surgical luxury aerospace PBR materials.
```

---

### 12｜特装“清算号”精英驱逐舰（The Liquidator · 马库斯·克莱恩 Boss 旗舰）
* **`asset_id`**：`ship_trihelix_boss_liquidator`
* **目标输出路径**：`assets/sprites/ships/tri_helix/ship_trihelix_boss_liquidator.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`256x256` px**（船体占画布高度 82%）
* **优先级**：`P0`（第一幕 M1-4 关底核心 Boss）
* **设计锚点与炮座规范**：以折光级为蓝本深度黑化定制的资产回收部特装旗舰！舍弃常规珍珠白，改用高冷绝杀的**吸光镜面暗钛黑 `#191D23` + 局部银白拉丝陶瓷锋边 `#D0D6DC`**，双体后缘加装一对流畅的微型自动无人机弹射槽与三组内嵌平齐圆形凹槽，中央相位折射核心散发冰冷锐利的电青 `#5CE6FF` 与极细暗金 `#D4AF5A` 财团密级标线。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. "The Liquidator", custom elite corporate asset-recovery destroyer Boss (420m class, heavily modified Tri-Helix Refractor chassis). Predatory twin-blade stealth silhouette clad primarily in satin mirror-dark obsidian titanium (#191D23) with razor-crisp sterile pearl-white ceramic bevel trim (#D0D6DC) and ultra-fine muted corporate gold pinstripe inlays (#D4AF5A). Elongated swept stealth wingtips housing flush dorsal drone-launch bays, a recessed dark crystalline phase core glowing thinly with contained electric-cyan light (#5CE6FF) inside the hollow spine. Three flush recessed empty emitter sockets smoothly blended into the forward chassis, zero rivets, zero rust, zero industrial stripes, zero protruding turrets, cold lethal black-ops aerospace elegance.
```

---

### 13｜典律级巡洋舰（Axiom-Class Cruiser）
* **`asset_id`**：`ship_trihelix_cruiser_axiom`
* **目标输出路径**：`assets/sprites/ships/tri_helix/ship_trihelix_cruiser_axiom.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`384x384` px**（船体占画布高度 85%）
* **优先级**：`P1`（三曜商队与黑站防卫主力重盾巡洋舰）
* **设计锚点与炮座规范**：扁平修长、极度对称的宽菱形重盾流线船体，宛如一枚白色陶瓷与镜黑玻璃铸造的平滑星际盾徽；舰身表面沿菱形边线排布 6 处小型与 2 处大型平齐嵌入式圆形凹槽（用于挂载点防与等离子发射阵列），中轴内嵌一条散发极淡电青微光的“理智抑止场”线性发射槽。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Tri-Helix Corp "Axiom-Class" heavy shield escort cruiser (980m class), wide flat symmetrical diamond-lozenge hull with fluid curved edges crafted from flawless sterile pearlescent white nano-ceramic armor (#E4E8EC) inset over sleek mirror-dark titanium structural bands (#20242A). Twin flush longitudinal shield-projector trenches glow faintly with tight electric-cyan energy lines (#5CE6FF) inside recessed glass channels. Two large and six small ultra-clean flush circular recessed empty emitter sockets arranged with geometric mathematical symmetry across the flat white carapace, zero rivets, zero rust, zero yellow-black stripes, zero bulky gun turrets, four wide flat unlit rear ion thruster slits, ultra-clean high-tech scale panel lines.
```

---

### 14｜螺旋级无畏主力舰（Helix-Class Dreadnought）★ 旗舰
* **`asset_id`**：`ship_trihelix_dreadnought_helix`
* **目标输出路径**：`assets/sprites/ships/tri_helix/ship_trihelix_dreadnought_helix.png`
* **源图 / 目标导出分辨率**：`2048x2048` → **`512x512` px**（船体占画布高度 88%）
* **优先级**：`P1`（三曜常规主力舰与轨道威慑核心）
* **设计锚点与炮座规范**：全长 3,200 米的宽翼箭簇流线主力战舰；双翼展开如冷酷优雅的白陶瓷双镰刀，翼缘内侧嵌有多组无菌自动无人机发射槽；**标志性核心直绘**：舰体正中敞开的八边形镜黑钛合金精密约束笼内，封存着一颗深邃反光的**黑曜石八面体“共鸣核心”**，周围环绕纤细内敛的电青 `#5CE6FF` 与极微弱深渊紫 `#6A2C91` 约束环；洁白舰体表面对称分布 4 座大型 + 6 座中型平齐嵌入式发射器凹槽，尾部六联精细无焰离子推进矩阵。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Tri-Helix Corp "Helix-Class" flagship capital dreadnought (3,200m megascale), iconic broad-winged sleek arrowhead silhouette sculpted from immaculate sterile pearlescent white nano-ceramic composite plating (#E4E8EC) layered seamlessly over polished mirror-dark titanium inner ribs (#20242A). Centered within an octagonal recessed titanium containment cage in the ship's core sits a suspended glossy black obsidian octahedron resonance core encircled by ultra-fine contained electric-cyan (#5CE6FF) and faint deep-violet (#6A2C91) geometric containment rings. Flush recessed drone-bay launch strips along the inner wing edges, four large and six medium smooth flush circular recessed empty emitter sockets symmetrically embedded into the ceramic hull, six sleek unlit rear ion thruster banks, zero rivets, zero rust, zero industrial hazard stripes, zero traditional rotating cannon turrets, ultra-fine megastructure paneling.
```

#### 【16:9 电影级 3/4 鉴赏 / 百科大图 Prompt】
* **`asset_id`**：`codex_ship_trihelix_dreadnought_helix`
* **目标输出路径**：`assets/illustrations/codex_ships/codex_ship_trihelix_dreadnought_helix.png`
* **导出分辨率**：`1920x1080` px｜**优先级**：`P1`

```text
Cinematic photorealistic hard sci-fi flagship encyclopedia concept art, AAA style of EVE Online, Homeworld 3, and Dune. The "Helix-Class" 3.2-kilometer corporate dreadnought of Tri-Helix Corp gliding silently in a majestic 3/4 wide space shot above a pristine orbital mirror-ring station. Sweeping broad-winged streamlined arrowhead hull crafted from flawless sterile pearlescent white nano-ceramic armor (#E4E8EC) and mirror-polished dark titanium substructure (#20242A), completely devoid of traditional turrets, rivets, rust, or industrial hazard stripes. Inside its recessed central octagonal titanium rib-cage floats a cold glossy black obsidian octahedron resonance core humming with subtle deep-violet and gold telemetry filaments (#6A2C91, #D4AF5A). Shimmering translucent geometric hexagonal electric-cyan energy shield facets (#5CE6FF) flicker cleanly along its wingtips, surrounded by a disciplined cloud of tiny sleek white autonomous combat drones and six bright cyan ion drive beams at the stern. Cold surgical corporate megalomania, 70mm cinema lighting, ultra-fine ceramic specular realism, 8k, --ar 16:9
```

---

### 15｜禁忌原型主力舰“巴别号”（The Babel · 第二幕 Boss / 终极可打捞旗舰）★ 旗舰
* **`asset_id`**：`ship_trihelix_capital_babel`
* **目标输出路径**：`assets/sprites/ships/tri_helix/ship_trihelix_capital_babel.png`
* **源图 / 目标导出分辨率**：`2048x2048` → **`512x512` px**（船体占画布高度 88%）
* **优先级**：`P1`（贯穿第 2~4 幕的禁忌招牌造物，对标 Ziggurat）
* **设计锚点与炮座规范**：原本是一艘完美对称的三曜珍珠白流线旗舰，但在俯视视角下其洁白陶瓷装甲板块已被内部空间褶皱整齐撕裂、**沿几何断面微微向外悬浮分离**（保留清晰的黑色虚空间隙），显露出中央**三道违背透视逻辑的互锁黑曜石星环**与倒立棱晶梦核，裂缝深处透出内敛冷艳的深渊紫 `#6A2C91`、病态淡金 `#D4AF5A` 与幽蓝绿 `#2A7B76` 折射光泽；断裂的洁白外甲板块上保留 4 处平齐嵌入式大型凹槽（整船绝无传统铆钉与外露炮塔，亦无溢出船体轮廓的大片紫雾以免污染抠图）。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. "The Babel", unique forbidden experimental phase-capital dreadnought of Tri-Helix Corp (3,800m megascale). Originally a flawless streamlined pearlescent white nano-ceramic (#E4E8EC) and mirror-black titanium (#20242A) crescent-spearship, its pristine white armor plates are now cleanly fractured along geometric seams and floating slightly detached in suspended symmetry around a ruptured hollow heart. Inside the central abyssal cavity float three impossible interlocking matte-and-gloss black obsidian celestial rings encircling an inverted crystalline prism core emitting tightly contained deep-violet (#6A2C91), sickly pale-gold (#D4AF5A), and eerie deep teal (#2A7B76) internal prismatic refractions strictly inside the hull fissures—no external fog or glowing cloud bleeding into the black background. Four flush circular recessed empty emitter sockets set into the floating white armor plates, zero rivets, zero organic flesh, zero cartoon outlines, chilling sterile geometric cosmic horror.
```

#### 【16:9 电影级 3/4 鉴赏 / 百科大图 Prompt】
* **`asset_id`**：`codex_ship_trihelix_capital_babel`
* **目标输出路径**：`assets/illustrations/codex_ships/codex_ship_trihelix_capital_babel.png`
* **导出分辨率**：`1920x1080` px｜**优先级**：`P1`

```text
Cinematic photorealistic cosmic horror hard sci-fi hero illustration, AAA style of Arrival, Dune, Prometheus, and Homeworld 3. "The Babel", Tri-Helix Corp's unique forbidden 3.8-kilometer prototype phase dreadnought hovering silently inside the ruined gravitational drydock of a clandestine black-site station. Sleek sterile pearlescent white ceramic hull slabs (#E4E8EC) hover ominously detached in mid-vacuum around a ruptured dark mirror-titanium core (#20242A), held by invisible spatial tension. At its center rotate three impossible non-Euclidean interlocking black obsidian rings framing an inverted translucent prism dream-core that bends background starlight via realistic gravitational lensing, spilling delicate wisps of deep abyssal violet (#6A2C91), pale tarnished gold (#D4AF5A), and ghostly teal phase-mote swarms out through the geometric armor cracks. Zero tentacles, zero flesh, zero rusty junk—pure sterile surgical technology violated by cold higher-dimensional geometry. Breathtaking sublime dread, 70mm anamorphic cinema still, 8k, --ar 16:9
```

---

## 六、守灯修会（`wick`｜5 级无盾重铅舰队）

> **派系铁律检查**：主色氧化粗铅灰 `#55585C` + 风化古黄铜 `#9C7B42` + 暖琥珀防爆钠灯 `#E89F38`；**全系零能量护盾、零流线曲面、零自动无人机格纳库**；呈现旧民用矿船/粮船改焊米级厚重铅板的百衲衣质感，核心地标为船首/船脊的**实心铸造黄铜巨钟**与钝重防辐射铅撞角。

### 16｜提灯级护卫艇（Lantern-Class Escort Frigate）
* **`asset_id`**：`ship_wick_frigate_lantern`
* **目标输出路径**：`assets/sprites/ships/wick/ship_wick_frigate_lantern.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`128x128` px**（船体占画布高度 75%）
* **优先级**：`P1`（守灯修会基础近卫清道艇）
* **设计锚点与炮座规范**：老式轨道重型拖船改焊斜角实心铅板而成，敦实短钝；驾驶室覆有铁丝网格防爆笼，舰首加装粗钝铅盾撞角并悬吊一只小型风化黄铜醒钟，舰尾嵌入一盏隔着格栅透出暖琥珀光 `#E89F38` 的防爆矿灯；两侧肩膀预留 2 个小型凹槽炮座。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Order of the Wick "Lantern-Class" escort frigate (150m class), squat bulky retrofitted orbital tugboat encased in thick patched matte oxidized lead-grey radiation plates (#55585C) joined by crude thick weld seams and heavy rivets. A blunt slab-sided solid lead ramming prow mounts a small battle-pitted tarnished solid brass bell (#9C7B42) inside an open steel cage; a mesh-shielded industrial bridge housing and a recessed stern lantern bay show tiny warm amber sodium-lamp pinpoint glows (#E89F38) contained within the metal grates. Two small symmetric circular recessed empty armored turret sockets on the forward shoulders, stubby industrial unlit thruster bells and short exhaust pipes, zero energy shield emitters, zero sleek curves, grounded monastic industrial heaviness.
```

---

### 17｜警钟级苦行驳船（Tocsin-Class Ascetic Destroyer）
* **`asset_id`**：`ship_wick_destroyer_tocsin`
* **目标输出路径**：`assets/sprites/ships/wick/ship_wick_destroyer_tocsin.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`256x256` px**（船体占画布高度 80%）
* **优先级**：`P0`（第一幕 M1-3 马修斯修士及修会核心招牌战舰）
* **设计锚点与炮座规范**：全星区最具辨识度的“倒扣铁棺材”造型；船首为厚达两米的实心冷轧防爆铅撞角，撞角正后方耸立一座重钢露天钟架，正俯视可见一口遍布弹坑的**氧化黄铜巨型警钟与两侧液压撞锤**（也可保留 1 个大型声波钟凹槽兼容外挂，建议船首直绘固定铜钟，船身中后段对称留 2 个中型圆凹槽炮座 + 2 个小型点防凹槽）。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Order of the Wick "Tocsin-Class" ascetic armored destroyer barge (440m class), unmistakable rectangular industrial coffin silhouette heavily plated in overlapping patchwork slabs of thick oxidized dull lead-grey armor (#55585C), dusty brown weathering (#6B5E52), and coarse hand-welded seams. A massive blunt two-meter-thick solid lead ramming prow fronts an open riveted steel gantry cradle housing a prominently mounted, pitted solid tarnished-brass resonance bell (#9C7B42) flanked by heavy hydraulic striker rams. Two symmetric medium circular recessed empty turret sockets and two small point-defense sockets sit along the heavy lead spine; tiny caged portholes emit tight warm amber sodium light (#E89F38) without external bloom, squat unlit furnace exhaust ports at the stern, zero shields, zero sleek sci-fi tech.
```

---

### 18｜燃烛级巡洋舰（Taper-Class Cruiser）
* **`asset_id`**：`ship_wick_cruiser_taper`
* **目标输出路径**：`assets/sprites/ships/wick/ship_wick_cruiser_taper.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`384x384` px**（船体占画布高度 85%）
* **优先级**：`P1`（中环反生物/反裂瞳主力熔铅巡洋舰）
* **设计锚点与炮座规范**：旧帝国工业级矿石熔炼母船改建，修长厚重的长方柱体如一根铁制巨烛；中段裸露两座隔着重钢防爆栅栏隐约透出暗橙炉火 `#D9531E` 的工业电弧铅熔炉，两侧舷排布 4 座大型热熔铅臼炮凹槽，舰脊后段镶嵌一排教堂风琴管式的粗短耐高温散热烟囱与一口中型黄铜共振钟。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Order of the Wick "Taper-Class" smelter-barge heavy cruiser (920m class), massive elongated rectangular industrial foundry vessel welded beneath thick layered slabs of oxidized matte lead-grey armor (#55585C) and soot-stained steel girders. Mid-hull features two heavily grated recessed electric-arc lead smelter bays showing restrained deep furnace-orange internal heat glow (#D9531E) and warm amber service lights (#E89F38), paired with a central tarnished brass resonance bell (#9C7B42) and rows of organ-pipe-like stubby industrial radiator stacks. Four large circular recessed empty heavy mortar turret sockets lined along the port and starboard flanks, four small recessed close-defense sockets, heavy unlit furnace drive vents at the rear, zero shields, zero clean sci-fi surfaces.
```

---

### 19｜守夜级重型巡洋舰（Vigil-Class Heavy Cruiser）
* **`asset_id`**：`ship_wick_heavycruiser_vigil`
* **目标输出路径**：`assets/sprites/ships/wick/ship_wick_heavycruiser_vigil.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`384x384` px**（船体占画布高度 85%）
* **优先级**：`P2`（慈悲护航旗舰与全队减压重盾墙）
* **设计锚点与炮座规范**：极其宽厚稳重的双层箱式重铅护航战舰；船体两侧装有厚重的机械铰链式外挂防殉爆铅盾甲板，中央舰脊是一座宏伟的八角形露天钢梁**黄铜三联共振大钟舱**，钟舱前后对称预留 2 座大型与 4 座中型凹槽炮座，通体饰以素土褐灰耐磨涂装与暖琥珀防爆示廓灯点。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Order of the Wick "Vigil-Class" heavy escort cruiser (1,250m class), extraordinarily broad twin-hulled box fortress wrapped in massive hinged slab-sided blast-shield lead armor panels (#55585C) with weathered ash-brown monastic paint (#6B5E52) and heavy bolted weld beads. Dominating the exact dorsal center is an architectural octagonal heavy steel belfry frame housing three tightly grouped solid oxidized brass resonance bells (#9C7B42) with hydraulic strikers. Two large and four medium circular recessed empty turret sockets positioned fore and aft of the central bell chamber, recessed armored corridors softly dotted with tiny contained warm amber sodium lamps (#E89F38), six heavy unlit rear industrial drive ports, zero energy shields, solemn utilitarian cathedral-barge weight.
```

---

### 20｜长明方舟级重铅母舰（Eternal-Ark Class Heavy Lead Carrier）★ 旗舰
* **`asset_id`**：`ship_wick_carrier_eternal_ark`
* **目标输出路径**：`assets/sprites/ships/wick/ship_wick_carrier_eternal_ark.png`
* **源图 / 目标导出分辨率**：`2048x2048` → **`512x512` px**（船体占画布高度 88%）
* **优先级**：`P1`（守灯修会镇教旗舰与终局协防重铅巨兽）
* **设计锚点与炮座规范**：全长 1,850 米的沧桑重铅百衲衣巨型方舟！原殖民粮船骨架被数百万块冷轧氧化粗铅板层层叠焊至三米厚；**标志性奇观直绘船首**：贯穿舰首重钢拱门桁架下赫然悬吊着重达四百吨的**“长明大钟”巨型氧化黄铜钟顶与巨型机械撞锤**；船体两侧敞开式装甲甲板槽可见载人焊火清道艇弹射滑轨，格纳库内透出令人心安的极细暖琥珀钠灯光线 `#E89F38`；全舰对称预留 4 座大型 + 6 座中型凹槽炮座，尾部巨型老式聚变-蒸气散热阵列与八座无焰重推力喷口。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Order of the Wick "Eternal-Ark Class" monumental heavy lead-plated carrier flagship (1,850m megascale). A colossal ancient colony grain-carrier hull wrapped completely in overlapping three-meter-thick patchwork slabs of matte oxidized lead-grey radiation shielding (#55585C), thick welded seams, ash-brown dust weathering (#6B5E52), and zero sleek lines or energy shields. Spanning an immense riveted heavy steel bow gantry hangs the gargantuan 400-ton tarnished solid brass "Great Eternal Bell" (#9C7B42) with massive twin hydraulic striker beams clearly visible from above. Recessed armored flank hangar launch tracks for manned welding cutters emit deeply recessed pinpoint warm amber sodium-lamp light (#E89F38) strictly inside the structural bays. Four large and six medium circular recessed empty armored turret sockets distributed across the vast blocky lead decks, industrial church-organ radiator pipe clusters, eight colossal unlit stern thruster housings, immense lived-in historical industrial tonnage.
```

#### 【16:9 电影级 3/4 鉴赏 / 百科大图 Prompt】
* **`asset_id`**：`codex_ship_wick_carrier_eternal_ark`
* **目标输出路径**：`assets/illustrations/codex_ships/codex_ship_wick_carrier_eternal_ark.png`
* **导出分辨率**：`1920x1080` px｜**优先级**：`P1`

```text
Cinematic photorealistic dark hard sci-fi flagship encyclopedia concept art, AAA style of Dune, Alien, Dead Space, and Homeworld 3. The "Eternal-Ark", a colossal 1.85-kilometer retrofitted ancient colony grain-carrier transformed into the mobile industrial monastery flagship of the Order of the Wick, captured in a solemn dramatic 3/4 wide space shot drifting past a dim dying orange star and vast dust belts. Encased in patchwork layers of massively thick riveted matte lead-grey radiation slabs (#55585C) with rough industrial weld seams, weathered ash-brown paint (#6B5E52), and zero energy shields or sleek surfaces. Suspended prominently beneath a monumental riveted steel gantry arch at the blunt bow hangs a gargantuan 400-ton tarnished solid brass resonance bell (#9C7B42) scarred by micrometeorites and flanked by giant hydraulic rams. Recessed heavy iron flank bays glow warmly with comforting amber sodium-lamp light (#E89F38) like solitary cathedral candles in pitch-black space, launching rugged boxy manned lead-armored welding-cutters. Profound solemn human endurance, 35mm cinema lens realism, 8k, --ar 16:9
```

---

## 七、自由航商行会（`syndicate`｜5 级模块化拼装舰队）

> **派系铁律检查**：主色工业赭铜 `#7C5A3C` / 焦灰棕 `#4A433D` + 脏污暗金 `#B58D3D` + 廉价钠灯暖黄 `#F2C14E` / 警示暗橙 `#D95D39`；标志性**非对称模块化多挂架、彩色褪色工业波纹集装箱阵列（海运蓝 `#3B5B6E`/锈橙 `#C75E2A`/工业灰）、伪装暗炮折板与超规格大推力逃逸喷口**。

### 21｜骡马级武装商船（Mule-Class Armed Freighter）
* **`asset_id`**：`ship_syndicate_frigate_mule`
* **目标输出路径**：`assets/sprites/ships/syndicate/ship_syndicate_frigate_mule.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`128x128` px**（船体占画布高度 75%）
* **优先级**：`P0`（前期跑商与护航主干民用武装货舰）
* **设计锚点与炮座规范**：短宽敦实的民用双排集装箱托架，左右两侧外露钢梁上各挂 4 只褪色波纹货运集装箱（海运蓝、锈橙、旧灰混搭），前方铆接如卡车头般的工业驾驶舱（透出廉价暖黄钠灯窗 `#F2C14E`），脊梁前后预留 2 个小型凹槽炮座。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Gilded Syndicate "Mule-Class" armed commercial freighter frigate (190m class), chunky utilitarian twin-rack cargo hull built from weathered industrial ochre-bronze (#7C5A3C) and oil-stained brown-grey (#4A433D) steel girders. Strapped symmetrically along the port and starboard external cargo trusses are eight weathered corrugated shipping containers in mismatched faded maritime-blue (#3B5B6E), chipped rust-orange (#C75E2A), and scuffed industrial grey stamped with faded tarnished-gold guild numbers (#B58D3D). Blunt armored truck-like forward cab with tiny warm sodium-yellow viewport slits (#F2C14E), two clean small circular recessed empty turret sockets on the central spine, twin chunky unlit rear drive pods, lived-in merchant spacewear.
```

---

### 22｜暗枭级走私护卫舰（Nightjar-Class Stealth Smuggler）
* **`asset_id`**：`ship_syndicate_frigate_nightjar`
* **目标输出路径**：`assets/sprites/ships/syndicate/ship_syndicate_frigate_nightjar.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`128x128` px**（船体占画布高度 75%）
* **优先级**：`P1`（盲角黑市顶级低特征走私与高速伏击艇）
* **设计锚点与炮座规范**：由高速邮船在黑市非法魔改的扁平多面体吸波走私船；通体覆盖哑光暗碳灰与焦褐吸波板拼焊补丁，边缘留极细褪色暗金改装纹；尾部拉长并罩有显著的**低热特征百叶散热导流槽**，中轴隐藏式暗舱盖旁预留 2 个小型凹槽炮座。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Gilded Syndicate black-market "Nightjar-Class" stealth smuggler frigate (165m class), sleek low-slung faceted dart-wing hull illegally kitbashed from matte charcoal-brown radar-absorbent panels (#35312E), riveted salvage ochre-bronze repair patches (#7C5A3C), and worn tarnished-gold trim (#B58D3D). Features elongated shrouded stern thermal-baffle engine louvers (completely unlit) for low sensor signature, slightly asymmetric bolted belly-bay hatches, and tiny dim amber nav slits (#F2C14E). Two small flush circular recessed empty turret sockets concealed along the dark dorsal spine, gritty authentic outlaw aerospace wear.
```

---

### 23｜铁镐级武装采矿驱逐舰（Pickaxe-Class Armed Mining Destroyer）
* **`asset_id`**：`ship_syndicate_destroyer_pickaxe`
* **目标输出路径**：`assets/sprites/ships/syndicate/ship_syndicate_destroyer_pickaxe.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`256x256` px**（船体占画布高度 80%）
* **优先级**：`P1`（中环残骸打捞与近战拆甲主力）
* **设计锚点与炮座规范**：极具工业力量感的小行星深井爆破船改造体！舰首呈粗壮的**双钳形重载工业钻探护臂**，正中预留 1 座大型重武器凹槽（专配采矿割炬 W12），两肩各挂载成排矿石料斗与磁力打捞抓钩，两侧预留 2 个中型凹槽炮座与 4 具定向矿用炸药抛射筒。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Gilded Syndicate "Pickaxe-Class" armed heavy asteroid-mining destroyer (390m class), rugged industrial deep-bore vessel framed in heavy scraped ochre-bronze steel (#7C5A3C), exposed structural trusses, chipped safety rust-orange bumper stripes (#D95D39), and tarnished dirty-gold guild emblems (#B58D3D). Its broad bow splits into twin heavy reinforced hydraulic pincer-clamp arms framing one large central recessed empty turret socket for a mining plasma torch. Flanking mineral ore hoppers, magnetic salvage grapple winches, two medium circular recessed empty turret sockets, and four recessed seismic-charge launcher tubes line the dusty scarred hull; four oversized unlit industrial rear thrusters, heavy mineral grit and grease grime.
```

---

### 24｜商队级武装矿业巡洋舰（Caravan-Class Armed Mining Cruiser）
* **`asset_id`**：`ship_syndicate_cruiser_caravan`
* **目标输出路径**：`assets/sprites/ships/syndicate/ship_syndicate_cruiser_caravan.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`384x384` px**（船体占画布高度 85%）
* **优先级**：`P1`（武装押运与“伪装袭击巡洋舰”Q-Ship 核心）
* **设计锚点与炮座规范**：宽大稳重的长方体双脊重型工业矿船，两侧各整齐排列 3 个巨大的标准化重型泊槽（共 6 槽，交替锁载涂有暗金天平徽的工业铅盐储罐与可折叠波纹伪装装甲板），中脊连桥上布置 2 座大型 + 4 座中型圆凹槽炮座与大型轨道货柜电磁龙门吊。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Gilded Syndicate "Caravan-Class" modular armed mining cruiser (1,050m class), broad twin-spine industrial freighter-warship constructed from scratched ochre-bronze girders (#7C5A3C), dark grease-stained steel plating (#4A433D), and faded dirty-gold tilted-scales guild logos (#B58D3D). Arranged down both flanks are six colossal standardized modular cargo-and-weapon pod bays loaded with weathered corrugated containers in faded maritime blue (#3B5B6E) and rusted safety orange (#C75E2A) alongside hinged Q-ship concealed armor hatches. An industrial overhead gantry rail spans the central deck featuring two large and four medium circular recessed empty armored turret sockets, tiny warm sodium deck lights (#F2C14E), and six heavy unlit rear propulsion nozzles.
```

---

### 25｜金秤级武装巨型商船（Gilded-Scale Class Armed Super-Freighter）★ 旗舰
* **`asset_id`**：`ship_syndicate_capital_gilded_scale`
* **目标输出路径**：`assets/sprites/ships/syndicate/ship_syndicate_capital_gilded_scale.png`
* **源图 / 目标导出分辨率**：`2048x2048` → **`512x512` px**（船体占画布高度 88%）
* **优先级**：`P2`（自由航商最高移动交易所旗舰）
* **设计锚点与炮座规范**：全长 2,100 米的**极致不对称混搭商业奇迹**！**左舷（商贾之翼）**为密密麻麻上百只模块化微型波纹集装箱矩阵、两条带暖黄栈桥灯的外部小型商船停靠泊位、以及醒目的褪色暗金倾斜天平巨徽；**右舷（铁血之刃）**强行焊接着一整段从古战场拆来的旧帝国重巡装甲火炮甲板，对称预留 **4 座大型 + 6 座中型凹槽主炮座**；尾部配六座极其夸张的工业超规格多联过载逃逸主引擎喷口（熄灭无尾焰）。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Gilded Syndicate "Gilded-Scale Class" colossal asymmetric armed super-freighter flagship (2,100m megascale). Masterpiece of gritty pragmatic kitbashing: the massive port flank forms a dense multi-tiered industrial grid of dozens of miniature weathered corrugated shipping containers in faded blue (#3B5B6E), rust orange (#C75E2A), ochre-bronze (#7C5A3C), and industrial grey strapped inside exposed steel girder trusses, lined with tiny warm sodium-yellow docking gantries (#F2C14E) and a huge chipped tarnished-gold tilted-scales guild emblem (#B58D3D). Welded asymmetrically onto the entire starboard flank is a salvaged heavy armored gunmetal-grey imperial cruiser gun-deck housing four large and six medium circular recessed empty heavy turret sockets plus concealed missile hatches. Six colossal oversized retrofitted overdrive escape engine housings dominate the stern (completely unlit), mind-blowing multi-kilometer industrial scale detail.
```

#### 【16:9 电影级 3/4 鉴赏 / 百科大图 Prompt】
* **`asset_id`**：`codex_ship_syndicate_capital_gilded_scale`
* **目标输出路径**：`assets/illustrations/codex_ships/codex_ship_syndicate_capital_gilded_scale.png`
* **导出分辨率**：`1920x1080` px｜**优先级**：`P2`

```text
Cinematic photorealistic hard sci-fi flagship encyclopedia illustration, AAA style of The Expanse, EVE Online, Homeworld 3, and Alien. The "Gilded-Scale", a monumental 2.1-kilometer wildly asymmetric kitbashed armed super-freighter flagship of the Gilded Syndicate cruising in a sweeping 3/4 space shot past an orange-lit asteroid mining belt. On its sprawling port side stack hundreds of weathered modular shipping containers in faded maritime blue, rusted safety orange, and ochre-bronze locked into exposed girder trusses, glowing with warm amber docking-gantry beacons and a weathered tarnished-gold tilted-scales mercantile emblem. Brutally welded along its starboard flank sits a salvaged armored dark-steel imperial warship gun-deck bristling with heavy twin ballistic turrets and open missile bays. Six monstrous oversized overdrive engines flare intensely at the stern while jettisoned decoy cargo-mine crates drift behind in golden-orange asteroid dust. Authentic lived-in commercial space opera grit, 35mm cinema still, 8k, --ar 16:9
```

---

## 八、回声研究院（`echo`｜5 级深空精密科研舰队）

> **派系铁律检查**：主色氧化银灰 `#8C949E` + 工业米白隔热瓦 `#C8C4B8` + 仪器黄铜 `#A38A5C` + 深钴测绘蓝识别标线 `#2D5D8A` + 仪表面板冰蓝 `#78B7D0` / 频谱白光 `#DDECF5`；造型呈现**同心天文陀螺仪圆环、精密长臂光学传感器阵列、折叠抛物面射电天线与可闭合重铅防护百叶窗**，绝非笨重铁块或野蛮战舰。

### 26｜星盘级探测护卫舰（Astrolabe-Class Survey Frigate）
* **`asset_id`**：`ship_echo_frigate_astrolabe`
* **目标输出路径**：`assets/sprites/ships/echo/ship_echo_frigate_astrolabe.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`128x128` px**（船体占画布高度 75%）
* **优先级**：`P0`（第一幕回声研究院标志性高频科研侦察舰）
* **设计锚点与炮座规范**：轻盈精巧的天文星盘俯视轮廓！舰体中段环绕一道极富辨识度的**氧化黄铜精密测绘外环 `#A38A5C`**，前伸纤细光学镜筒与可折叠网状抛物面射电碟，米白隔热瓦船身上饰有深钴蓝经纬刻度与 2 处小型电子战凹槽座。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Echo Institute "Astrolabe-Class" deep-space scientific survey frigate (150m class), delicate precision orbital observatory silhouette rather than a brute warship. Slender matte off-white ceramic thermal-tile central hull (#C8C4B8) and oxidized silver-titanium structural frame (#8C949E) encircled horizontally by a crisp concentric oxidized brass astrolabe gyroscopic ring (#A38A5C) with deep cobalt-blue metric degree ticks (#2D5D8A). A fine forward optical telescope boom and twin compact parabolic mesh radio dishes point UP beside pinpoint contained ice-blue sensor lenses (#78B7D0). Two clean small circular recessed empty instrument-turret sockets on the inner ring mounts, twin slim unlit rear ion vents.
```

---

### 27｜音叉级电子战驱逐舰（Tuning-Fork-Class EW Destroyer）
* **`asset_id`**：`ship_echo_destroyer_tuning_fork`
* **目标输出路径**：`assets/sprites/ships/echo/ship_echo_destroyer_tuning_fork.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`256x256` px**（船体占画布高度 80%）
* **优先级**：`P1`（全游戏顶级反折隙/反看守者电子战控场驱逐舰）
* **设计锚点与炮座规范**：极其鲜明的**巨大分叉双音叉电磁谐振舰首**！两根修长平行的氧化银灰-黄铜绕线共振臂向前直伸，臂间内壁嵌满细密铜制电磁线圈与冰蓝谐振校准缝（无外部溢出光晕），后段米白隔热船身覆盖重铅保护百叶，并对称预留 3 个小型/中型电子战凹槽炮座。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Echo Institute "Tuning-Fork-Class" specialized electronic warfare destroyer (370m class), unmistakable twin-pronged precision tuning-fork silhouette pointing straight UP. Two long parallel oxidized silver-titanium resonance prongs (#8C949E) tightly wound with fine oxidized brass electromagnetic induction coils (#A38A5C) and inner hairline contained ice-blue calibration strips (#78B7D0). The compact rear engineering core features matte off-white shuttle-style ceramic tiles (#C8C4B8), deep cobalt-blue academic stripes (#2D5D8A), retractable ribbed lead radiation shutters, two medium and one small circular recessed empty emitter sockets, and three neat unlit stern thrusters. High-precision deep-space scientific instrumentation realism.
```

---

### 28｜棱镜眼级异常打捞与封存轻巡（Oculus-Prism-Class Containment Light Cruiser）
* **`asset_id`**：`ship_echo_cruiser_oculus_prism`
* **目标输出路径**：`assets/sprites/ships/echo/ship_echo_cruiser_oculus_prism.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`384x384` px**（船体占画布高度 85%）
* **优先级**：`P2`（中环禁忌样本无损回收与牵引滞留专用轻巡）
* **设计锚点与炮座规范**：舰体中段是一个醒目的**圆柱形重铅隔离封存核心舱**（四周以黄铜与钛钢阻尼减震桁架悬吊固定），舰首前伸四组折叠收拢态工业引力捕获长臂，外缘米白装甲带深钴蓝双环徽记，对称预留 2 座中型与 4 座小型凹槽炮座。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Echo Institute "Oculus-Prism-Class" anomaly salvage and containment light cruiser (760m class). Precision scientific hull of matte off-white thermal tiles (#C8C4B8), oxidized silver-titanium trusswork (#8C949E), and cobalt-blue research stripes (#2D5D8A) framing a central circular heavily riveted lead-shielded containment vault suspended inside oxidized brass shock-damping rings (#A38A5C). Four articulated folding graviton-capture manipulator arms extend neatly forward from the bow around a dark recessed optical glass spectrometer aperture with tiny pinpoint ice-blue lights (#78B7D0). Two medium and four small circular recessed empty turret sockets on the flank outriggers, four unlit rear engine bells.
```

---

### 29｜经纬仪级移动信标重巡洋舰（Theodolite-Class Beacon Heavy Cruiser）
* **`asset_id`**：`ship_echo_heavycruiser_theodolite`
* **目标输出路径**：`assets/sprites/ships/echo/ship_echo_heavycruiser_theodolite.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`384x384` px**（船体占画布高度 85%）
* **优先级**：`P1`（外环远征必备防恐慌、防 UI 欺骗的移动理性信标重巡）
* **设计锚点与炮座规范**：优雅庄严的十字轴经纬仪轮廓！船体中央矗立一座精密层叠的**微型认知信标塔顶**（同心黄铜反射碗与多棱光学透镜塔，核心透出极净频谱白光 `#DDECF5` 与冰蓝微点），两侧伸展覆盖重铅百叶挡板的稳定翼臂，前后对称预留 2 座大型 + 4 座中型凹槽炮座。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Echo Institute "Theodolite-Class" mobile cognitive-beacon heavy cruiser (1,180m class), refined cruciform astronomical instrument silhouette. Centered atop the long matte off-white ceramic (#C8C4B8) and silver-titanium (#8C949E) hull sits an intricate circular multi-tiered miniature cognitive beacon array crafted from concentric oxidized brass reflectors (#A38A5C) and dark multi-faceted glass prisms emitting tiny contained crisp spectral-white (#DDECF5) and ice-blue (#78B7D0) focal pinpoints. Twin wide lateral stabilizer booms clad in louvered lead shielding and deep cobalt-blue scale markings (#2D5D8A) house two large and four medium circular recessed empty emitter sockets, six neat unlit stern thrusters, sublime realistic observatory engineering.
```

---

### 30｜钟摆级深空科研母舰（Pendulum-Class Research Carrier）★ 旗舰
* **`asset_id`**：`ship_echo_carrier_pendulum`
* **目标输出路径**：`assets/sprites/ships/echo/ship_echo_carrier_pendulum.png`
* **源图 / 目标导出分辨率**：`2048x2048` → **`512x512` px**（船体占画布高度 88%）
* **优先级**：`P1`（回声研究院镇院旗舰，全星区仅存姊妹舰“哥白尼号”与“伽利略号”）
* **设计锚点与炮座规范**：全长 2,600 米的移动深空天文台母舰！标志性视觉核心是环绕中轴的**巨型氧化黄铜与钛铝同心配重陀螺大环 `#A38A5C`**；细长主龙骨由数千块微小隔热米白陶瓷瓦与重铅可关闭百叶拼接，舰首伸展巨型折叠射电干涉阵列，主环两侧对称布置 4 座“校标”无人机停泊弹射槽（槽内隐约透出频谱白与冰蓝指示光），全舰对称预留 2 座大型 + 6 座中型凹槽仪器炮座。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. An Echo Institute "Pendulum-Class" monumental deep-space scientific research carrier flagship (2,600m megascale). Engineered like a colossal precision orbital observatory rather than a war machine: a slender kilometer-scale spine clad in thousands of fine matte off-white thermal ceramic tiles (#C8C4B8), oxidized silver-titanium armor (#8C949E), and deep cobalt-blue calibration lines (#2D5D8A) encircled by an iconic enormous concentric oxidized brass-and-titanium gyroscopic counterweight ring (#A38A5C). Folded parabolic deep-space interferometer dishes and retractable lead observation louvers guard the forward optics deck; four recessed illuminated drone-launch bays with tiny contained ice-blue (#78B7D0) and spectral-white (#DDECF5) strip lights flank the midship. Two large and six medium circular recessed empty instrument turret sockets, eight slim unlit rear ion vents, breathtaking astronomical scale detail.
```

#### 【16:9 电影级 3/4 鉴赏 / 百科大图 Prompt】
* **`asset_id`**：`codex_ship_echo_carrier_pendulum`
* **目标输出路径**：`assets/illustrations/codex_ships/codex_ship_echo_carrier_pendulum.png`
* **导出分辨率**：`1920x1080` px｜**优先级**：`P1`

```text
Cinematic photorealistic hard sci-fi flagship encyclopedia illustration, AAA style of Interstellar, Dune, The Expanse, and EVE Online. The "Pendulum-Class" 2.6-kilometer deep-space scientific research carrier flagship of the Echo Institute drifting serenely in a sweeping 3/4 wide space shot beside a pale dying yellow star. Designed as a sublime orbital astronomical instrument rather than a brutalist warship: matte off-white shuttle-grade ceramic thermal hull tiles weathered with cosmic dust, an immense rotating oxidized brass-and-titanium gyroscopic counterweight ring encircling its central spine, heavy retractable leaded shutters protecting massive optical telescope arrays, unfolded parabolic deep-space radio dishes, and crisp deep cobalt-blue calibration scales. Four tiny sleek unmanned brass-and-white calibration drones deploy from illuminated bays alongside delicate translucent cyan sensor scanning planes and warm amber observation dome lights. Awe-inspiring rational scientific scale against vast cosmic darkness, 70mm cinema lens, 8k, --ar 16:9
```

---

## 九、裂瞳教派（`split_pupil`｜5 级干燥生物机械舰队）

> **最高红线核验（必须严格遵守 `00` 号规范）**：主色锈蚀剥裂旧工业铅灰 `#3E3C3B` + **干燥光滑惨白钙化骨 `#D2CCB8`** + 漆黑钢缆状生物肌腱 + 病态生物幽绿荧光膜 `#6FE3A6`（自爆艇过载暗红 `#E03E2D`）；**彻底杜绝廉价血浆烂肉、恶心粉红软体章鱼触手与滑稽卡通大眼珠！** 呈现 H.R. 吉格尔 × 《蔑视》的冰冷、干燥、神圣而令人窒息的**工业废铁被惨白骨构沿中轴如眼睑般暴力纵裂撑开**的雕塑压迫感。

### 31｜殉道冲撞艇（Martyr-Class Ram-Cutter Frigate）
* **`asset_id`**：`ship_splitpupil_frigate_martyr`
* **目标输出路径**：`assets/sprites/ships/split_pupil/ship_splitpupil_frigate_martyr.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`128x128` px**（船体占画布高度 75%）
* **优先级**：`P0`（第一幕 M1-2 首遇高危自爆突击护卫舰）
* **设计锚点与炮座规范**：报废矿用拖船残骸被尖锐骨刺从内部撑爆改造而成！舰首延伸出一柄极其锋利、如长矛般的**惨白钙化骨刺撞角 `#D2CCB8`**，两侧翻卷裂开的暗锈旧铁壳 `#3E3C3B` 缝隙里绷紧着漆黑钢缆肌腱，船腹正中纵裂开口深嵌一颗隐现过载暗红 `#E03E2D` 与幽绿 `#6FE3A6` 脉冲脉络的高爆骨核（无外部炮塔）。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Split-Pupil Cult "Martyr-Class" biomechanical high-explosive ramming cutter frigate (145m class), aesthetic of H.R. Giger and Scorn—strictly dry sculpted bone and rusted metal, ZERO bloody flesh or slimy tentacles. A salvaged corroded dark rusted-iron mining tug hull (#3E3C3B) violently split lengthwise down its centerline by razor-sharp, smooth dry porcelain-pale calcified bone spears (#D2CCB8) forming a deadly lance-like ramming prow, lashed with taut matte-black braided cable-like tendons. Deep inside the central split bone-rib cage sits a tightly contained unstable bio-core pulsing dimly with overload dark crimson (#E03E2D) and cold pale-mint bioluminescent veins (#6FE3A6), zero external turrets, twin scorched unlit rear thrusters.
```

---

### 32｜剥皮级近距撕裂驱逐舰（Flayer-Class Destroyer）
* **`asset_id`**：`ship_splitpupil_destroyer_flayer`
* **目标输出路径**：`assets/sprites/ships/split_pupil/ship_splitpupil_destroyer_flayer.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`256x256` px**（船体占画布高度 80%）
* **优先级**：`P1`（近战钢缆牵引与高频尖啸撕裂驱逐舰）
* **设计锚点与炮座规范**：舰首如一对张开的惨白机械-骨质巨型钳颚指上，颚间中轴预留 1 座大型骨构裂解炮凹槽（适配 W15）；船身由剥落锈蚀的旧修会铅甲与对称生长的惨白钙化肋骨交错咬合，肋间绷紧极薄半透明病态幽绿生物灯膜 `#6FE3A6`，两翼各嵌 1 个小型凹槽。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Split-Pupil Cult "Flayer-Class" close-range biomechanical assault destroyer (360m class), aesthetic of H.R. Giger and Scorn—cold, dry, sterile sculpted bone and riveted scrap iron, ZERO wet gore or cartoon tentacles. Its predatory prow splits open into twin curved ivory-pale calcified bone-and-titanium mandibles (#D2CCB8) pointing straight UP, cradling one large central recessed empty biomechanical socket. The rusted flaking lead-grey hull (#3E3C3B) is pried apart by symmetrical white skeletal spine ribs bound by matte-black steel-cable tendons, with thin taut translucent pale-mint bioluminescent membranes (#6FE3A6) stretched strictly inside the rib gaps. Two small flank recessed empty sockets, jagged scorched unlit rear drive vents.
```

---

### 33｜泣膜级生物母巢轻巡（Weeping-Membrane-Class Bio-Carrier Light Cruiser）
* **`asset_id`**：`ship_splitpupil_cruiser_weeping_membrane`
* **目标输出路径**：`assets/sprites/ships/split_pupil/ship_splitpupil_cruiser_weeping_membrane.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`384x384` px**（船体占画布高度 85%）
* **优先级**：`P2`（持续孵化“苍白骨翼”蜂群与共鸣孢子雾的生物轻母舰）
* **设计锚点与炮座规范**：宛如一截被撑破的古老运矿船黑铁龙骨，中段对称鼓起三对宛如风干蝉翼与苍白灯笼膜般的**半透明幽绿生物孵化膜囊 `#6FE3A6`**，外侧由干燥惨白骨肋牢牢箍住（清晰可见微缩殉道骨翼蜂群的挂载骨架），前肩对称预留 2 个中型凹槽炮座。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Split-Pupil Cult "Weeping-Membrane-Class" biomechanical drone-carrier light cruiser (820m class), aesthetic of H.R. Giger and Scorn—clean dry fossil-like elegance, ZERO sloppy gore. A shattered dark rusted-iron ore-carrier keel (#3E3C3B) widened by sweeping dry porcelain-white calcified ribcage cradles (#D2CCB8) holding three symmetrical pairs of taut, paper-thin semi-translucent pale-mint bioluminescent incubation membranes (#6FE3A6) rigidly confined within the dark skeletal arches. Dark cable-like biological tendons strap external bone launch racks for martyr pods along the flanks, two medium forward recessed empty sockets, four unlit scorched stern drive exhausts.
```

---

### 34｜裂睑级重型突击巡洋舰（Split-Lid-Class Assault Heavy Cruiser）
* **`asset_id`**：`ship_splitpupil_heavycruiser_split_lid`
* **目标输出路径**：`assets/sprites/ships/split_pupil/ship_splitpupil_heavycruiser_split_lid.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`384x384` px**（船体占画布高度 85%）
* **优先级**：`P1`（塞拉菲娜·莫尔“破布号”同级，裂瞳教派中坚主力重巡）
* **设计锚点与炮座规范**：极其令人战栗的高级建筑异化构型！整个舰体前中段沿中轴像**被金属撑开器强行纵裂掀开的双层眼睑**（绝不是画一只肉眼珠，而是用翻卷的锈蚀旧铅钢板 + 惨白干燥双弧骨弓构建出极具隐喻性的狭长纵裂裂隙），裂隙深处直绘一颗内敛发光的**破盲凝视晶核固定射线口**（幽绿混惨白 `#6FE3A6`/`#E6F2EB`）；两侧骨肋甲板预留 2 座大型 + 4 座小型凹槽炮座。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Split-Pupil Cult "Split-Lid-Class" heavy biomechanical assault cruiser (1,150m class), aesthetic of H.R. Giger, Scorn, and Dead Space—strictly cold dry calcified bone and weathered iron, ZERO goofy cartoon eyeballs or wet red blood. Heavy rusted dark-lead warship plating (#3E3C3B) torn lengthwise along the forward hull centerline like parted architectural iron-and-bone eyelids framed by sweeping ivory-white calcified bone arches (#D2CCB8) and matte-black braided tendons. Recessed deeply inside the longitudinal cleft sits a fixed pale-mint and ghostly porcelain-white neural resonance beam aperture (#6FE3A6, #E6F2EB) strictly contained within the hull. Two large and four small circular recessed empty biomechanical turret sockets sit along the flank ribs, six unlit rugged iron rear thrusters.
```

---

### 35｜破盲级血肉机械无畏舰“无睑福音号”（Blind-Breaker Class Dreadnought）★ 旗舰
* **`asset_id`**：`ship_splitpupil_dreadnought_blind_breaker`
* **目标输出路径**：`assets/sprites/ships/split_pupil/ship_splitpupil_dreadnought_blind_breaker.png`
* **源图 / 目标导出分辨率**：`2048x2048` → **`512x512` px**（船体占画布高度 88%）
* **优先级**：`P1`（卡西乌斯·维尔坐镇旗舰、裂瞳最高神圣巨物）
* **设计锚点与炮座规范**：全长 2,300 米的震撼暗黑哥特生物机械大教堂！清晰可辨其前身是 `S.C. 112` 劫走的守灯修会巨型重铅方舟，如今黑铁教堂船身从内部被**十二对宏伟如象牙拱顶的巨型惨白干燥钙化肋骨 `#D2CCB8`** 沿中轴彻底暴力撑裂！舰首裂口犹如无睑裂瞳的抽象几何骨铁巨门，中央深陷一颗冷绿幽光的苍白神经灯核；两侧外翻骨肋上密布漆黑钢缆肌腱、微缩殉道冲撞艇外挂骨架、以及 4 座大型 + 6 座中型凹槽炮座。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Split-Pupil Cult "Blind-Breaker / Split-Pupil Class" colossal biomechanical capital dreadnought ("The Lidless Gospel", 2,300m megascale), pinnacle aesthetic of H.R. Giger and Scorn—strictly dry porcelain-white bone sculpture and battered iron, ZERO wet gore or cartoon tentacles. Originally a monumental dark rusted-iron and riveted lead monastic ark (#3E3C3B), its entire kilometer-long armored hull has been split open lengthwise down the spine by twelve monumental symmetrical pairs of dry ivory-pale calcified cathedral-like skeletal ribs (#D2CCB8) bound by taut matte-black braided cable-tendons and titanium bolts. Stretched taut inside the recessed dorsal rib gaps are thin translucent pale-mint bioluminescent membranes (#6FE3A6), converging on a deeply recessed pale-jade neural resonance heart inside the parted lidless prow cleft. External bone racks along the flanks, four large and six medium circular recessed empty turret sockets, eight colossal unlit oxidized iron stern engines, chilling sacred biomechanical megascale.
```

#### 【16:9 电影级 3/4 鉴赏 / 百科大图 Prompt】
* **`asset_id`**：`codex_ship_splitpupil_dreadnought_blind_breaker`
* **目标输出路径**：`assets/illustrations/codex_ships/codex_ship_splitpupil_dreadnought_blind_breaker.png`
* **导出分辨率**：`1920x1080` px｜**优先级**：`P1`

```text
Cinematic photorealistic dark biomechanical sci-fi dreadnought encyclopedia illustration, AAA style of H.R. Giger, Scorn, EVE Online, and Dead Space. The "Blind-Breaker Class" 2.3-kilometer biomechanical capital flagship ("The Lidless Gospel") of The Split-Pupil Cult emerging in an imposing 3/4 heroic wide shot from the crimson dust shadow of a dying red giant star. Originally a brutalist dark rusted-iron and lead-plated monastic ark, now split lengthwise from within by twelve monumental cathedral-vault arches of dry, smooth porcelain-pale calcified bone ribs (#D2CCB8) and taut matte-black cable-like fibrous tendons fused cleanly with riveted gunmetal steel (#3E3C3B). Its immense bow splits apart like an architectural lidless iron-and-bone cleft housing a deeply recessed, softly pulsing pale-mint neural resonance core (#6FE3A6). Thin translucent bioluminescent membranes stretched between the dorsal bone spires catch stark crimson rim-light from the dying star while tiny jagged bone-tipped Martyr ramming cutters escort its flanks. Zero cheap blood gore, zero goofy eyeballs—cold, ancient, terrifying sacred horror, 70mm cinema still, 8k, --ar 16:9
```

---

## 十、检疫看守者（`wardens`｜5 级绝对哑光纯黑机械舰队）

> **派系铁律与抠图防坑红线**：主色绝对哑光吸波碳黑 `#141619` + 冷钨钢 `#4A525A` + 激光扫描猩红 `#D62828` / 高压冷白 `#EBF5FF`；极度冷酷对称的六边形/斜棱刃/断头台/钢棺工业几何，**绝对无窗、零人类生活痕迹、零装饰曲面、无外露传统旋转炮塔**（武器完全内藏于冷钨机械滑盖狭缝中）。  
> **Codex 边缘防吞色关键**：由于船体呈哑光碳黑且背景为 `#000000`，所有 Prompt 必须强制加入**“crisp top-left specular metallic cold tungsten bevel highlights (`#4A525A` / `#7C8794`) along every outer armor silhouette edge”**，确保船体最外缘清晰明亮、绝不与纯黑背景融为一体，便于自动化脚本 100% 精准提取透明 Alpha 边缘！

### 36｜闸刀级无人截击护卫舰（Guillotine-Class Autonomous Interceptor）
* **`asset_id`**：`ship_warden_frigate_guillotine`
* **目标输出路径**：`assets/sprites/ships/wardens/ship_warden_frigate_guillotine.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`128x128` px**（船体占画布高度 75%）
* **优先级**：`P1`（第三幕外环检疫封锁高频无人截击主力）
* **设计锚点与炮座规范**：极度锋利冷峻的斜切钨钢断头台刀刃剪影！由整块哑光吸波碳黑复合装甲切割而成，周边斜削出明晰锐利的冷钨钢倒角高光棱边，刀脊正中嵌入一条极细暗猩红 `#D62828` 跳点断路扫描狭缝与一对内藏磁轨暗口（零外露炮塔）。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Quarantine Wardens "Guillotine-Class" autonomous unmanned interceptor frigate (155m class). Ruthlessly symmetrical angular chisel-blade geometry forged from ultra-matte radar-absorbent carbon-black composite slabs (#141619) with razor-crisp beveled cold tungsten-steel outer edges (#4A525A, #7C8794) strongly catching top-left directional highlight to keep the full silhouette sharply separated from the pitch-black background. Totally windowless, zero curves, faint weathered ancient imperial serial code stenciled in dark grey, one hairline recessed crimson laser calibration slit (#D62828) across the flat chisel nose, flush seamless weapon ports, zero human life-support features, unlit silent electromagnetic drive slots.
```

---

### 37｜铅印级反相位驱逐舰（Lead-Seal-Class Anti-Phase Destroyer）
* **`asset_id`**：`ship_warden_destroyer_lead_seal`
* **目标输出路径**：`assets/sprites/ships/wardens/ship_warden_destroyer_lead_seal.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`256x256` px**（船体占画布高度 80%）
* **优先级**：`P2`（三曜折隙舰与“巴别号”头号克星）
* **设计锚点与炮座规范**：扁平厚重的六边形双层黑铅钨板夹心构型，宛如一枚冷酷沉重的帝国漆黑铅封火漆印！外框六道锐利冷钨钢折边夹住中央六边形高能现实锚定力场发射栅，缝隙透出极克制的高压冷白 `#EBF5FF` 与猩红校准细线，无外露炮塔。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Quarantine Wardens "Lead-Seal-Class" anti-phase containment destroyer (400m class). Heavy flat symmetrical double-layered hexagonal monolith silhouette resembling an ominous black industrial lead seal, machined from matte carbon-black stealth tungsten plating (#141619) with sharp metallic cold tungsten-grey chamfered rim highlights (#4A525A, #7C8794) clearly defining every perimeter edge against the pure black void. Recessed dead-center is a hexagonal shuttered anti-phase damping grid showing pinpoint contained cold high-voltage white (#EBF5FF) and razor-thin crimson laser telemetry seams (#D62828). Completely windowless, flush armored sliding weapon slits, zero protruding gun turrets, zero organic curves.
```

---

### 38｜火葬炉级检疫消毒巡洋舰（Cremator-Class Sterilization Cruiser）
* **`asset_id`**：`ship_warden_cruiser_cremator`
* **目标输出路径**：`assets/sprites/ships/wardens/ship_warden_cruiser_cremator.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`384x384` px**（船体占画布高度 85%）
* **优先级**：`P2`（反裂瞳再生骨甲热熔消毒重巡）
* **设计锚点与炮座规范**：冰冷压抑的修长矩形黑钢工业焚化炉几何体！完全平行直边与倒角冷钨边框，舰首沿中轴藏有一道双开滑动式暗猩红热熔粒子发射长槽（槽底深埋高密度聚光栅与克制猩红冷光 `#D62828`），舰体侧面蚀刻暗灰原初帝国黑铅条例编码 `BL-00` 与六组散热片格栅。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Quarantine Wardens "Cremator-Class" autonomous sterilization cruiser (1,020m class). Cold merciless monolithic elongated rectangular steel incinerator-furnace geometry constructed from matte radar-absorbent carbon-black composite blocks (#141619) framed by sharply lit cold tungsten-steel bevel armor rails (#4A525A, #7C8794) catching crisp top-left directional light along the full outer outline. Recessed down the forward centerline is a sliding armored thermal-purge emitter trench glowing faintly deep inside with tight laser-crimson calibration bars (#D62828), flanked by stark mechanical heat-sink fins, subtle weathered imperial alphanumeric stencil codes, zero optical windows, zero traditional external turrets, silent unlit electromagnetic stern slots.
```

---

### 39｜黑匣级壁垒封锁战列舰（Black-Box-Class Containment Battleship）
* **`asset_id`**：`ship_warden_battleship_black_box`
* **目标输出路径**：`assets/sprites/ships/wardens/ship_warden_battleship_black_box.png`
* **源图 / 目标导出分辨率**：`2048x2048` → **`512x512` px**（船体占画布高度 88%）
* **优先级**：`P2`（外环检疫之壁重型纯黑机械方尖碑战列舰）
* **设计锚点与炮座规范**：全长 1,900 米的绝对厚重黑钢方尖碑壁垒！呈庄严压抑的重型梯形六角块状构型，通体无任何弧线；冷钨钢深切装甲板缝把巨舰切割为严格模块化阵列，前端整齐密布六条内置固定重型电磁轨炮暗槽，中脊四周嵌有四组可闭合的高压冷白 `#EBF5FF` 绝对棱盾发生器节点与猩红扫描阵。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A Quarantine Wardens "Black-Box-Class" automated containment battleship (1,900m megascale). A terrifyingly stoic monolithic trapezoidal-hexagonal black obelisk fortress built from ultra-matte carbon-black composite armor slabs (#141619) articulated by deep geometric panel trenches and sharply illuminated cold tungsten-grey beveled frame edges (#4A525A, #7C8794) ensuring unmistakable crisp outer edge separation against #000000. Six parallel recessed internal heavy railgun launch troughs cut cleanly into the blunt forward block, paired with four flush geometric cold-white polygonal shield projector nodes (#EBF5FF) and tiny sharp crimson scanning slits (#D62828). Zero windows, zero human scale features, zero external rotating turrets, monumental silent utilitarian menace.
```

---

### 40｜铁棺级自动化清道夫母舰“零号熔断器”（Iron-Coffin Class Purge Carrier "Fuse-Zero"）★ 终极机械 Boss 旗舰
* **`asset_id`**：`ship_warden_capital_iron_coffin`
* **目标输出路径**：`assets/sprites/ships/wardens/ship_warden_capital_iron_coffin.png`
* **源图 / 目标导出分辨率**：`2048x2048` → **`512x512` px**（船体占画布高度 88%）
* **优先级**：`P1`（断路器-Ω 旗舰，第三/四幕终极机械巨碑 Boss）
* **设计锚点与炮座规范**：全长 3,500 米、毫无多余曲线的巨型纯黑棱柱星际棺椁！精确呈现其三阶段 Boss 战机械结构特征：① 四角对称环列 **4 块略微分离浮动的独立几何“黑铅盾板模块”**（四角冷钨倒角边缘清晰锐利）；② 巨棺中轴贯穿一条精准的十字形平移展开导轨缝，缝隙最深处隐现惨白 `#EBF5FF` 与猩红 `#D62828` 反物质热熔奇点炮内腔微光；③ 侧翼分布闸刀无人截击机滑槽口与细微沧桑的原初帝国检疫编号 `BLACK-LEAD-00`（整舰零弧线、零视窗、零外露传统炮塔）。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. "Fuse-Zero", the Quarantine Wardens "Iron-Coffin-Class" colossal automated purge carrier Boss (3,500m megascale). An utterly merciless, strictly symmetrical monolithic rectangular-prism and chamfered steel sarcophagus warship devoid of any organic curve or crew window. Constructed from thousands of interlocking matte carbon-black stealth composite blocks (#141619) with stark metallic cold tungsten-steel beveled edges (#4A525A, #7C8794) catching sharp top-left cold light so the entire megastructure silhouette pops cleanly off the #000000 background. Positioned symmetrically at the four outer hull corners are four slightly detached geometric black-tungsten monolith shield-plate modules; a monumental cruciform sliding armor seam divides the main sarcophagus deck, dimly revealing deep-recessed contained high-voltage cold-white (#EBF5FF) and razor-thin crimson laser purge-core slits (#D62828) without external light spill. Recessed drone launch chutes, weathered ancient dark-grey serial stamps, awe-inspiring sterile machine megascale.
```

#### 【16:9 电影级 3/4 鉴赏 / 百科大图 Prompt】
* **`asset_id`**：`codex_ship_warden_capital_iron_coffin`
* **目标输出路径**：`assets/illustrations/codex_ships/codex_ship_warden_capital_iron_coffin.png`
* **导出分辨率**：`1920x1080` px｜**优先级**：`P1`

```text
Cinematic photorealistic hard sci-fi megastructure Boss encyclopedia illustration, AAA film style of Dune, Blade Runner 2049, Arrival, and EVE Online. At the pitch-black boundary of a quarantined star sector hovers "Fuse-Zero", the 3.5-kilometer "Iron-Coffin-Class" Automated Purge Carrier of The Quarantine Wardens, shown in a chilling monumental 3/4 wide space shot. A ruthlessly geometric monolithic matte carbon-black rectangular prism and angled tungsten-steel sarcophagus warship (#141619, #4A525A) with zero curves, zero windows, and faint weathered ancient imperial serial numbers. Thin razor-sharp crimson laser calibration slits (#D62828) glow deep along its armored sliding hull seams while four detached floating black monolith shield modules project crisp translucent cold-white polygonal hard-light barriers (#EBF5FF) around its flanks. Disciplined swarms of tiny pitch-black Guillotine blade-drones pour silently from recessed ventral chutes against distant cold starlight. Cold, merciless, tragic utilitarian majesty, 70mm IMAX photorealism, 8k, --ar 16:9
```

---

## 十一、苍白回波 / 深渊异常（`abyss`｜3 梯度独立非人造物）

> **最高红线核验（必须严格遵守 `00` 号规范）**：主色苍白死雾 `#CBD2D9` + 镜面黑曜石 `#0B0910` + 深渊紫 `#5C2E91` / 病态淡金 `#E6C875`；**绝对禁止画成传统长满章鱼触手、大眼珠与尖牙的克苏鲁肉块大怪兽！** 呈现违背透视的非欧几里得黑曜石几何、水银镜尘、悬浮断裂重影、时空双曝光残像与倒悬晶锥结构。  
> **精灵抠图规范**：严格要求所有残影碎片与晶棱结构保持明确锐利边缘，禁止大面积弥漫整个画布的半透明紫白烟雾，确保在 `#000000` 纯黑底上干净导出透明 PNG（动态引力透镜扭曲与拖尾残影在引擎中由 `02` 文档的 `V07` 与 `V12` Shader 叠加实现）。  
> *注：梯度 IV【未来镜像舰队】不在静态精灵清单内，由游戏引擎直接复用玩家参战舰船的 Sprite 并叠加运行时苍白结晶裂纹与静态噪点 Shader 动态生成。*

### 41｜梯度 I：苍白回波·轻型残影（Pale Echo - Wisp）
* **`asset_id`**：`ship_abyss_echo_wisp`
* **目标输出路径**：`assets/sprites/ships/abyss/ship_abyss_echo_wisp.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`128x128` px**（主体占画布高度 75%）
* **优先级**：`P0`（第一幕 M1-3 首遇非人深渊异常体）
* **设计锚点与炮座规范**：一艘两百年前失踪于超空间的古老小型护卫舰被时空冻结后的“信息琥珀”！整体轮廓如双重曝光失焦的老银盐照片般微微纵向错位重影，半数船壳化为冰冷苍白水银镜尘 `#CBD2D9` 与碎裂透明黑曜石晶面 `#0B0910`，内部晶棱闪烁微弱深渊紫 `#5C2E91` 与病态淡金 `#E6C875` 折射丝（无炮座、无外部弥漫雾团）。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. A "Pale Echo - Wisp" Tier-I abyssal spacetime anomaly (160m class)—NOT a biological monster, ZERO tentacles, ZERO flesh. The ghostly crystallized afterimage of a centuries-old lost frigate caught in an eleven-second time loop: fractured hull fragments of pale matte silver-white mercury dust (#CBD2D9) and sharp glassy black-obsidian shards (#0B0910) hovering in slightly offset double-exposure horizontal ghost-echoes pointing straight UP. Hairline internal facets glint with cold deep abyssal violet (#5C2E91) and pale tarnished gold (#E6C875) prismatic refraction strictly contained within the crisp fractured geometric silhouette, eerie clinical cosmic horror.
```

---

### 42｜梯度 II：缝合幽灵船（The Stitched Husk）
* **`asset_id`**：`ship_abyss_echo_stitched_husk`
* **目标输出路径**：`assets/sprites/ships/abyss/ship_abyss_echo_stitched_husk.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`384x384` px**（主体占画布高度 85%）
* **优先级**：`P1`（中环/外环边缘令人细思极恐的畸变拼装巡洋体）
* **设计锚点与炮座规范**：由三截来自不同年代、不同派系的失踪沉船残骸（左半截风化暗灰铁幕驱逐舰钢甲 + 右半截破碎珍珠白三曜客轮曲壳 + 尾部扭曲氧化黄铜旧帝国引擎）被**违背重力的苍白半透明尖锐结晶体与镜面黑曜石裂纹脉络**强行悬空粘合拼接而成的恐怖高维拼图！接缝缝隙内敛透出深渊紫 `#5C2E91` 与苍白死雾 `#CBD2D9` 水银反光（完全无生物血肉，纯机械残骸与非欧晶体的冰冷错位拼合）。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. "The Stitched Husk", a Tier-II abyssal spatial-fusion anomaly cruiser (880m class)—strictly inorganic wreckage and alien crystal geometry, ZERO flesh, ZERO tentacles. A haunting asymmetrical patchwork of three mismatched centuries-old derelict ship halves—the jagged gunmetal riveted bow of an Iron Directorate warship, the sleek shattered white ceramic starboard wing of a Tri-Helix liner, and weathered brass antique stern engines—forced together and suspended slightly apart by razor-sharp jagged veins of pale frosty glass-white temporal crystals (#CBD2D9) and glossy black-obsidian fracture shards (#0B0910). Contained deep-violet (#5C2E91) and sickly pale-gold (#E6C875) prismatic shimmer glints inside the spatial fault seams, crisp edges against pitch black.
```

---

### 43｜梯度 III：时折猎手 / 潮汐纺锤（Chrono-Fold Leviathan / Tidal Spindle）
* **`asset_id`**：`ship_abyss_echo_tidal_spindle`
* **目标输出路径**：`assets/sprites/ships/abyss/ship_abyss_echo_tidal_spindle.png`
* **源图 / 目标导出分辨率**：`1024x1024` → **`384x384` px**（主体占画布高度 85%）
* **优先级**：`P2`（外环苍白潮汐星域终极非人高维时间折痕体）
* **设计锚点与炮座规范**：**彻底脱离人类飞船形态！** 以“潮汐纺锤 × 四维时间折痕”为核心设计语言：纵贯画面中心是一枚两端极度尖锐、如时空纺锤般修长对称的**悬浮倒悬黑曜石与磨砂苍白玻璃晶锥阵列**，外围缠绕三道违背正常透视规律、彼此错位互锁的**水银白与镜面黑曜石非欧星环**；星环周围静默悬浮着十余块被逆转引力捕获的极微小金属碎片与冰晶尖片，核心棱面深藏深渊紫 `#5C2E91` 与病态淡金 `#E6C875` 高维折射光刃（零触手、零生物感、零外溢模糊云雾）。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, recessed empty turret sockets where applicable, NO cartoon outlines. "Chrono-Fold Leviathan / Tidal Spindle", a Tier-III higher-dimensional abyssal temporal-fold anomaly (1,200m scale)—completely non-biological, ZERO tentacles, ZERO eyes, ZERO human ship hull. An awe-inspiring, terrifyingly cold non-Euclidean geometric spindle structure aligned straight UP: an elongated razor-pointed vertical axis of nested inverted frosted pale-silver crystal cones (#CBD2D9) and mirror-black obsidian polyhedra (#0B0910), encircled by three impossible interlocking fractured metallic-mercury and obsidian celestial rings defying normal perspective. Tiny frozen debris slivers orbit cleanly within the crisp geometric bounds; razor-sharp internal crystal facets glint with refined deep abyssal violet (#5C2E91) and pale tarnished gold (#E6C875) high-dimensional refraction strictly inside the sharp silhouette, sublime Arrival-and-Interstellar-grade cosmic horror.
```

---

## 十二、按派系定制的精确 Negative Prompt 速查表（Codex 必配防串味防火墙）

Codex 批量调用生图引擎时，必须先叠加**全局基础负向词**，再根据舰船所属派系自动拼接对应的**派系隔离负向词**，彻底杜绝任何风格漂移与串味！

### 1. 全局通用 2D 游戏精灵基础负向词（全部 43 型精灵必加）
```text
cartoon, comic, anime, manga, cel shading, thick black outlines, hand-drawn sketch, painterly brushstrokes, plastic toy gloss, 3/4 view, angled perspective, isometric tilt, side profile, pointing sideways, pointing down, starry background, nebula, space fog, clouds, outer glow halo, thruster flame, engine exhaust plumes, laser beams firing, lens flare, motion blur, bokeh, cropped edges, text, watermark, UI, HUD, low resolution, blurry
```
*(注：生成 **8 幅 16:9 电影级 3/4 鉴赏大图** 时，请移除上方基础词中的 `3/4 view, angled perspective, starry background, nebula, thruster flame, engine exhaust plumes`，保留去卡通、去低质与下方的派系隔离负向词！)*

### 2. 八大势力专属防串味 Negative Prompt 对照表

| 势力目录 | 专属防串味 Negative Prompt（与基础词拼接使用） | 重点防范的 QA 废稿雷区 |
| :--- | :--- | :--- |
| **`player_pirate`** | `sleek luxury white sci-fi, chrome spaceship, glowing fantasy magic, neon rainbow cyberpunk, organic flesh, tentacles, alien crystal` | 防止玩家初始船被画成廉价塑料玩具或三曜土豪白船 |
| **`iron`** | `sleek aerodynamic curves, smooth white ceramic, pearlescent finish, glowing cyan energy shields, glass cockpit windows, neon cyberpunk lights, organic bone, rust junkyard scrap` | **铁幕死线**：严防出现未来流线曲面、玻璃驾驶舱舷窗与华丽霓虹能量盾 |
| **`tri_helix`** | `traditional WWII rotating gun turrets, exposed metal cannon barrels, yellow-black hazard stripes, rivets, rust, grime, weathered peeling paint, bulky boxy battleship, dirty industrial metal, warm orange fire, organic flesh` | **三曜最高红线**：100% 封杀传统旋转炮塔、黑黄工业警示条纹、粗糙铁铆钉与生锈废铁 |
| **`wick`** | `energy shields, glowing blue holograms, sleek futuristic white curves, clean luxury chrome, autonomous sleek drones, neon cyberpunk, laser cannons, organic tentacles` | **守灯死线**：全系严禁出现任何蓝青能量护盾、高科技流线外壳与无人炫光机 |
| **`syndicate`** | `pristine clean white minimalism, symmetrical sleek luxury yacht, seamless alien tech, glowing fantasy runes, organic flesh, gothic cathedral bone` | **航商死线**：严防过度干净对称或丢掉工业集装箱拼装烟火气 |
| **`echo`** | `bulky heavy battleship gun turrets, rusty pirate scrap, brutalist dark iron fortress, aggressive spiked weapons, glowing purple magic, organic bone, neon pink cyberpunk` | **回声死线**：防止科研观测台退化成普通炮舰或赛博废土船 |
| **`split_pupil`** | `messy red blood splatter, wet slimy flesh, rotting zombie meat, pink cartoon octopus tentacles, goofy giant cartoon eyeball, bright neon toxic green slime, clean sleek white sci-fi, cute alien` | **裂瞳最高红线**：彻底封杀血肉糊屏、软体章鱼触手、滑稽大眼珠与低俗毒液绿 |
| **`wardens`** | `curved organic shapes, cockpit windows, warm yellow lights, rust, rivets, human markings, bright colorful paint, sleek white ceramic, flesh, tentacles, messy debris, completely pitch-black invisible silhouette without edge highlights` | **看守者死线**：防出现人类舷窗/曲线，并防碳黑轮廓被纯黑背景吃掉导致无法抠图 |
| **`abyss`** | `octopus tentacles, squid monster, giant teeth, mouth, cartoon eyeball beast, slimy biological alien, bulky industrial gun ship, fuzzy cloudy blur filling whole canvas, fantasy purple magic circle` | **深渊最高红线**：100% 封杀克苏鲁软体触手大怪兽与糊满画布无法抠图的散雾 |

---

## 十三、Codex 自动化生产统计与切图后处理检查点

### 1. 资产数量与优先级分布汇总（`01` 文档）
* **2D 俯视战舰精灵（43 型）**：
  * **`P0`（14 型，序章与第一幕核心闭环必出）**：寻星号、铆钉号、灰隼号、锈牙改装艇、哨兵级、铁壁级、棱镜级、折光级、清算号（Boss）、警钟级、骡马级、星盘级、殉道冲撞艇、苍白回波·轻型残影。
  * **`P1`（21 型，中环扩张、主力旗舰与二三幕主线核心）**：堡垒级、镇渊级、铁律级、典律级、螺旋级、巴别号、提灯级、燃烛级、长明方舟级、暗枭级、铁镐级、商队级、音叉级、经纬仪级、钟摆级、剥皮级、裂睑级、破盲级、闸刀级、铁棺级“零号熔断器”、缝合幽灵船。
  * **`P2`（8 型，中后期全谱系深度补全）**：守夜级、金秤级、棱镜眼级、泣膜级、铅印级、火葬炉级、黑匣级、时折猎手/潮汐纺锤。
  * *(校验和：`14 + 21 + 8 = 43` 型；另注：苍白回波梯度 IV“未来镜像舰队”由引擎基于玩家参战编队 Sprite 实时叠加苍白结晶 Shader 生成，不占用静态精灵槽位。)*
* **16:9 顶级旗舰/Boss 电影级百科鉴赏大图（8 幅）**：
  * **`P1`（7 幅）**：铁律级、螺旋级、巴别号、长明方舟级、钟摆级、破盲级、铁棺级“零号熔断器”。
  * **`P2`（1 幅）**：金秤级。

### 2. Codex 后处理流水线标准步骤
1. **抠图去黑底**：使用边缘连通域背景 Flood-Fill（容差 `RGB <= 8`）结合边缘反黑溢色消除（De-fringe）生成干净透明通道 PNG，切勿直接对全局黑色像素做粗暴阈值抠图（否则会挖空检疫看守者的碳黑装甲与铁幕的漆黑脊炮槽！）。
2. **居中与规范缩放**：检测船体非透明像素 Bounding Box，保持原始纵横比等比缩放到对应画布占比（护卫 75% / 驱逐 80% / 巡洋 85% / 主力 88%），采用 Lanczos-3 抗锯齿重采样输出至目标尺寸（`128/256/384/512` px），最后执行 1px 锐化保护微细节。
3. **强制五步人工/脚本 QA**：重点核验 90° 正交朝上（偏差 `< 1°`）、左上角 45° 光照统一、三曜零炮塔/零黑黄条纹、裂瞳零血肉、苍白回波零触手、看守者外缘轮廓清晰度。
