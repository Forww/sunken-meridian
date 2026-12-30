# 02｜独立武器炮塔、舰载无人机与核心战斗 VFX 贴图生产提示词库

> **文档角色**：《沉渊航路（Sunken Meridian）》【舰船、武器与 VFX 美术总监】签发之 Codex 批量生产规范。  
> **前置红线依赖**：严格遵循 [`00_art_direction_master_and_qa_rules.md`](./00_art_direction_master_and_qa_rules.md) 及 [`01_ships_topdown_sprites_prompts.md`](./01_ships_topdown_sprites_prompts.md) 之全局光照与派系美学隔离规则。  
> **资产覆盖总计**：
> * **第一部分**：**16 款**独立可旋转武器炮塔与挂件俯视精灵（`64x64` / `128x128` px，旋转轴心严格居中）
> * **第二部分**：**8 类**舰载无人机、护航艇与抛射自爆/诱饵单元俯视精灵（`64x64` px）
> * **第三部分**：**12 类**战斗护盾、弹道光束、声波、生物浆液、折隙残影、三系引擎尾焰、爆炸图集与引力透镜法线 VFX 贴图与 Shader 规范  
> 合计 **36 项核心战斗与视觉资产**。

---

## 第一部分：16 款独立可旋转武器炮塔与挂件俯视精灵（`weapons/`）

### 引擎拼接技术红线（Codex 必读）
1. **轴心死对齐**：所有炮塔精灵的旋转底座（Turret Ring / Pivot Center）必须精确位于正方形画布的绝对中心 `(50%, 50%)`，炮口/发射口严格笔直指向正上方（12 点钟方向 / `Y-` 轴），以便引擎直接套用 `rotation` 角度挂接到舰船 `recessed turret sockets` 上不发生偏移穿模。
2. **统一伪 3D 光向**：与 43 型战舰保持 100% 一致的**左上角 45° 冷白主光**，确保炮塔旋转时视觉融合自然。
3. **纯净去底**：纯绝对黑 `#000000` 背景，**严禁在炮塔本体精灵上绘制开火火光、光束或外溢发光光晕**（所有火光/激光由第三部分 VFX 动态生成）。
4. **尺寸对应**：小型/中型炮塔由源图 `512x512` 降采样导出 **`64x64` px**；重型主炮/特殊大挂件由源图 `1024x1024` 降采样导出 **`128x128` px**。

### 武器资产总览表（16 款）

| 编号 | 派系归属 | 武器中文名 | `asset_id` | 导出分辨率 | 优先级 | 适用舰船示例 |
| :---: | :--- | :--- | :--- | :---: | :---: | :--- |
| W01 | 铁幕/通用 | 轻型双联点防速射机炮 | `wpn_iron_pd_rotary_autocannon` | `64x64` | `P0` | 哨兵/铆钉/全系点防 |
| W02 | 铁幕统合局 | 中型双联穿甲加农炮塔 | `wpn_iron_med_ballistic_cannon` | `64x64` | `P0` | 铁壁/堡垒/铆钉号 |
| W03 | 铁幕统合局 | 重型双联磁轨攻城炮塔 | `wpn_iron_heavy_siege_railgun` | `128x128` | `P1` | 堡垒/铁律级重炮位 |
| W04 | 铁幕统合局 | 重型八联装高爆导弹发射井 | `wpn_iron_salvo_missile_pod` | `64x64` | `P0` | 铁壁/堡垒/铁律级 |
| W05 | 铁幕统合局 | “现实钉锚”镇静铅盐防空破片炮 | `wpn_iron_flak_anchor_mortar` | `128x128` | `P1` | 镇渊级反折隙专精 |
| W06 | 三曜财团 | 微型嵌入点防脉冲激光发射器 | `wpn_trihelix_pd_pulse_emitter` | `64x64` | `P0` | 棱镜/典律/螺旋级 |
| W07 | 三曜财团 | 流线磁约束等离子发射阵列 | `wpn_trihelix_med_plasma_lance` | `64x64` | `P0` | 折光/清算号主力 |
| W08 | 三曜财团 | 重型高能聚焦激光炮口 | `wpn_trihelix_heavy_tachyon_beam` | `128x128` | `P1` | 典律/螺旋/巴别号 |
| W09 | 守灯修会 | 工业热切焊枪近防炮 | `wpn_wick_thermal_cutter_gun` | `64x64` | `P0` | 提灯/警钟级近距 |
| W10 | 守灯修会 | 大口径热熔铅弹臼炮 | `wpn_wick_molten_lead_mortar` | `128x128` | `P1` | 燃烛/守夜/长明方舟 |
| W11 | 守灯修会 | 实心黄铜液压共振声波钟座 | `wpn_wick_brass_resonance_bell` | `128x128` | `P1` | 警钟/守夜级外挂钟 |
| W12 | 自由航商 | 重型工业等离子采矿割炬 | `wpn_syndicate_mining_plasma_torch` | `128x128` | `P1` | 铁镐/武装商队级 |
| W13 | 回声研究院 | 双极电磁谐振电子战脉冲阵列 | `wpn_echo_ew_harmonic_array` | `64x64` | `P1` | 星盘/音叉级电子战 |
| W14 | 回声研究院 | 精密光学引力阻尼牵引炮 | `wpn_echo_graviton_tether_emitter` | `128x128` | `P1` | 棱镜眼/经纬仪/钟摆 |
| W15 | 裂瞳教派 | 钙化骨构裂解神经声波炮 | `wpn_splitpupil_bone_rupture_cannon` | `128x128` | `P1` | 剥皮/裂睑/破盲级 |
| W16 | 禁忌深渊 | “观测者”非欧折射禁忌观测炮 | `wpn_abyss_forbidden_ocular_lance` | `128x128` | `P2` | 巴别号/禁忌 E-Mod |

---

### W01｜铁幕轻型双联点防速射机炮
* **`asset_id`**：`wpn_iron_pd_rotary_autocannon`｜**路径**：`assets/sprites/weapons/wpn_iron_pd_rotary_autocannon.png`｜**尺寸**：`64x64`（源图 `512`）｜**优先级**：`P0`
* **造型锚点**：紧实厚重的圆形铆接铁灰炮塔罩，内置双联短粗带穿孔散热套筒的转管机炮，炮口熏黑，两侧挂紧凑弹药箱。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. A compact Iron Directorate twin-barrel point-defense rotary autocannon turret for a spaceship hardpoint. Circular riveted matte gunmetal-grey armored turret ring (#3A3F44) centered at canvas midpoint, flanked by stubby side ammo drums with tiny faded dark crimson stencil ticks (#7A2828), twin short perforated steel cooling jackets and dark soot-blackened rotary gun barrels pointing straight UP, rugged scratched heavy steel realism.
```

---

### W02｜铁幕中型双联穿甲加农炮塔
* **`asset_id`**：`wpn_iron_med_ballistic_cannon`｜**路径**：`assets/sprites/weapons/wpn_iron_med_ballistic_cannon.png`｜**尺寸**：`64x64`（源图 `512`）｜**优先级**：`P0`
* **造型锚点**：一战/二战无畏舰风硬核多边形冷钢厚炮塔盒，两根粗壮带后坐复进机与方形炮口制退器的实弹重炮管笔直指上，炮塔顶盖印褪色暗红识别横纹。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. An Iron Directorate medium twin-barrel armor-piercing naval ballistic cannon turret. Squat angular beveled gunmetal-grey riveted steel turret housing (#3A3F44) centered squarely on a circular turntable ring, painted with a weathered faded dark crimson recognition stripe (#7A2828) across the top hatch. Twin thick solid steel cannon barrels with armored recoil recuperator sleeves and heavy slotted muzzle brakes extending straight UP, realistic propellant soot stains and chipped metallic edges.
```

---

### W03｜铁幕重型双联磁轨攻城炮塔
* **`asset_id`**：`wpn_iron_heavy_siege_railgun`｜**路径**：`assets/sprites/weapons/wpn_iron_heavy_siege_railgun.png`｜**尺寸**：`128x128`（源图 `1024`）｜**优先级**：`P1`
* **造型锚点**：极度霸道厚重的八边形巨型钢铁攻城炮座，双联长条形分体式双轨电磁加速导轨笔直向前延伸，导轨缝隙间裸露铜灰色重型高压线圈与液压锁紧箍，炮尾配巨型矩形储能电容箱。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. An Iron Directorate heavy twin-barrel siege kinetic railgun turret for capital battleships. Massive brutalist octagonal armored gunmetal-grey turret housing (#3A3F44) centered on a heavy toothed steel traverse ring, rear armored capacitor bustle stamped with faded dark crimson markings (#7A2828). Twin long split-rail heavy electromagnetic accelerator barrels pointing straight UP, clamped by riveted steel braces exposing dark oxidized copper induction coils and subtle recessed unlit charge conduits along the inner rail gap, weathered soot and hyper-detailed mechanical tonnage.
```

---

### W04｜铁幕重型八联装高爆导弹发射井
* **`asset_id`**：`wpn_iron_salvo_missile_pod`｜**路径**：`assets/sprites/weapons/wpn_iron_salvo_missile_pod.png`｜**尺寸**：`64x64`（源图 `512`）｜**优先级**：`P0`
* **造型锚点**：低轮廓冷硬重钢装甲发射箱，呈 2×4 八联格栅阵列，向前倾角隐约可见八枚暗红与铅灰弹头微露于黑漆发射管口内，外框带厚重防爆折叶盖板。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. An Iron Directorate heavy eight-tube armored salvo missile launcher pod mounted on a centered low-profile circular steel base. Boxy riveted gunmetal-grey blast-armored rectangular casing (#3A3F44) with open hinged blast doors revealing two neat rows of four recessed cylindrical launch tubes pointing UP, dimly showing matte dark crimson-tipped warhead cones (#7A2828) seated inside dark soot-ringed metal tubes, rugged industrial bolts and chipped steel weathering.
```

---

### W05｜铁幕“现实钉锚”镇静铅盐防空破片炮
* **`asset_id`**：`wpn_iron_flak_anchor_mortar`｜**路径**：`assets/sprites/weapons/wpn_iron_flak_anchor_mortar.png`｜**尺寸**：`128x128`（源图 `1024`）｜**优先级**：`P1`
* **造型锚点**：镇渊级重巡专属反异常巨炮，涂装为深吸光铅黑 `#282C30` 与暗红十字锁链徽；三联粗短大口径厚壁榴弹炮管紧簇居中，炮座后方裸露一对装满灰白色镇静铅盐粉尘弹药鼓的防辐射铅桶。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. An Iron Directorate inquisitorial "Anchor-Flak" heavy anti-anomaly mortar turret. Heavy low-slung matte lead-black armored turret dome (#282C30) centered on a reinforced steel pivot ring, marked with a stark faded dark crimson iron-gate cross (#7A2828). Three clustered short thick-walled wide-bore flak mortar barrels pointing straight UP with heavy blast collars, backed by dual cylindrical armored ammunition drums dusted subtly with pale grey calm-salt powder residue around mechanical feed chutes, brutalist anti-radiation hardware.
```

---

### W06｜三曜微型嵌入点防脉冲激光发射器
* **`asset_id`**：`wpn_trihelix_pd_pulse_emitter`｜**路径**：`assets/sprites/weapons/wpn_trihelix_pd_pulse_emitter.png`｜**尺寸**：`64x64`（源图 `512`）｜**优先级**：`P0`
* **红线要求**：绝无传统炮塔盒与炮管！呈现无缝珍珠白陶瓷圆环内嵌一颗镜面暗钛球形光学万向云台，中央聚焦一枚极微弱电青冷光光学微透镜朝上。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. A Tri-Helix Corp flush-mounted sleek point-defense pulse-laser gimbal emitter—NOT a traditional cannon turret. Ultra-clean circular sterile pearlescent white nano-ceramic outer bezel (#E4E8EC) centered at midpoint, cradling a mirror-polished dark titanium optical sphere (#20242A) with a crisp forward-pointing narrow optical focusing lens slit glowing faintly with tightly contained electric-cyan inner glass (#5CE6FF). Zero rivets, zero rust, zero hazard stripes, zero protruding metal barrels, surgical aerospace optics finish.
```

---

### W07｜三曜流线磁约束等离子发射阵列
* **`asset_id`**：`wpn_trihelix_med_plasma_lance`｜**路径**：`assets/sprites/weapons/wpn_trihelix_med_plasma_lance.png`｜**尺寸**：`64x64`（源图 `512`）｜**优先级**：`P0`
* **红线要求**：流线水滴/箭簇状低矮珍珠白陶瓷外壳居中旋转，前端优雅分开形成双瓣平滑磁约束导槽，槽底嵌有镜面暗钛线圈与极细电青光带指上。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. A Tri-Helix Corp streamlined magnetic-containment plasma emitter mount—NO WWII turret box, NO rivets. Sculpted teardrop aerodynamic shell of sterile pearlescent white ceramic (#E4E8EC) centered on a flush dark titanium ring (#20242A). Its sleek forward nose splits smoothly into twin curved porcelain-white magnetic guide prongs pointing straight UP, framing a narrow recessed obsidian focus channel lined with hairline contained electric-cyan emitter filaments (#5CE6FF). Immaculate corporate surgical finish, zero weathering, zero hazard stripes.
```

---

### W08｜三曜重型高能聚焦激光炮口
* **`asset_id`**：`wpn_trihelix_heavy_tachyon_beam`｜**路径**：`assets/sprites/weapons/wpn_trihelix_heavy_tachyon_beam.png`｜**尺寸**：`128x128`（源图 `1024`）｜**优先级**：`P1`
* **造型锚点**：大型低矮圆盘状流线白陶瓷+镜黑光学炮座，前端延伸出三片精密对称合围的珍珠白高能散热鳍片，核心深嵌多层同心晶体棱镜聚焦孔朝向正上方。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. A Tri-Helix Corp heavy high-energy focused beam-lance array for cruisers and dreadnoughts. Broad, ultra-low-profile circular disc-and-dart housing sculpted from flawless pearlescent white nano-ceramic (#E4E8EC) and dark mirror titanium (#20242A), strictly centered on the pivot axis. Extending straight UP are sleek multi-layered sculpted white ceramic cooling fins cradling an elongated recessed dark crystal optical collimator trough with precise hairline electric-cyan calibration lines (#5CE6FF) strictly inside the aperture. Zero rivets, zero rust, zero industrial stripes, pristine surgical high-tech realism.
```

---

### W09｜守灯工业热切焊枪近防炮
* **`asset_id`**：`wpn_wick_thermal_cutter_gun`｜**路径**：`assets/sprites/weapons/wpn_wick_thermal_cutter_gun.png`｜**尺寸**：`64x64`（源图 `512`）｜**优先级**：`P0`
* **造型锚点**：由造船厂重型工业焊枪直接改装的笨重近防炮座，厚铅灰防爆钢罩后背挂着两只氧化黄铜高压燃料罐，单根粗钝烧焦的陶瓷-铅合金热切喷口指上，透出一丝受控暖琥珀炉芯微光。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. An Order of the Wick heavy industrial thermal-welder cutter point-defense gun turret. Crude heavy circular riveted oxidized lead-grey mounting shield (#55585C) centered at midpoint, twin cylindrical weathered tarnished-brass pressurized fuel canisters (#9C7B42) bolted to the rear, and a single thick scorched industrial plasma-welding torch nozzle wrapped in heat-shield mesh pointing straight UP with a tiny dim warm-amber internal pilot glow (#E89F38) deep inside the nozzle tip. Rough welded monastic craftsmanship, zero sleek sci-fi details.
```

---

### W10｜守灯大口径热熔铅弹臼炮
* **`asset_id`**：`wpn_wick_molten_lead_mortar`｜**路径**：`assets/sprites/weapons/wpn_wick_molten_lead_mortar.png`｜**尺寸**：`128x128`（源图 `1024`）｜**优先级**：`P1`
* **造型锚点**：酷似古老攻城巨臼炮的厚重工业重炮，底座裹满粗焊铅板与黄铜紧箍；极短、极粗的大口径加厚熔铸炮管直指上方，炮尾连接一只布满隔热散热片、缝隙透出极微弱炉火橘红 `#D9531E` 的微型熔铅坩埚。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. An Order of the Wick heavy wide-bore molten-lead siege mortar turret. Monumental squat industrial turret ring clad in patched oxidized matte lead-grey slabs (#55585C) reinforced with thick tarnished brass tightening bands (#9C7B42) and heavy bolts, strictly centered on the pivot. A single massively thick, short wide-bore cast-iron mortar barrel points straight UP, fed from behind by a heavily ribbed smelting crucible chamber showing tiny restrained furnace-orange heat slits (#D9531E) behind protective steel grates. Gritty slag drips and scorched patina, zero energy shields or futuristic sleekness.
```

---

### W11｜守灯实心黄铜液压共振声波钟座
* **`asset_id`**：`wpn_wick_brass_resonance_bell`｜**路径**：`assets/sprites/weapons/wpn_wick_brass_resonance_bell.png`｜**尺寸**：`128x128`（源图 `1024`）｜**优先级**：`P1`
* **造型锚点**：重型可旋转式外挂钟楼挂件！中央旋转底座由粗钢桁架搭建，顶部居中横卧/定向安装一口口径朝上、遍布弹痕与铜绿包浆的**实心铸造黄铜巨钟**，钟体两侧紧夹两根粗壮的重型液压机械撞锤与防爆金属护栅。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. An Order of the Wick turret-mounted solid brass acoustic resonance bell projector. Centered heavy circular riveted lead-grey steel turntable (#55585C) supporting a rugged industrial iron girder cradle that holds a massive battle-scarred oxidized solid tarnished-brass resonance bell (#9C7B42) oriented mouth-UP as a directional shockwave emitter. Twin chunky hydraulic striker hammers flank the bell rim inside heavy riveted blast-guard bars, subtle faint verdigris patina and hammer-strike wear marks, authentic heavy industrial monastic metal realism.
```

---

### W12｜自由航商重型工业等离子采矿割炬
* **`asset_id`**：`wpn_syndicate_mining_plasma_torch`｜**路径**：`assets/sprites/weapons/wpn_syndicate_mining_plasma_torch.png`｜**尺寸**：`128x128`（源图 `1024`）｜**优先级**：`P1`
* **造型锚点**：铁镐级与武装矿船招牌近战拆甲重器！由小行星深井采矿钻臂与大功率热切割炬拼焊而成：工业赭铜 `#7C5A3C` 与剥落警示暗橙 `#D95D39` 机械臂架居中旋转，向前伸出双钳式电磁聚焦夹具，夹持三根粗大矿用高能聚焦喷嘴，侧挂油污管线与脏暗金标牌。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. A Gilded Syndicate heavy industrial asteroid-mining plasma cutting torch turret. Kitbashed heavy circular steel slew-ring base painted in worn industrial ochre-bronze (#7C5A3C) and chipped safety rust-orange (#D95D39) with grease stains and mismatched repair bolts. Twin rugged hydraulic pincer stabilizer arms extend straight UP around a triple-head heavy industrial plasma-bore emitter cluster linked by braided flexible coolant hoses and tarnished dirty-gold serial plates (#B58D3D). Completely unlit dark nozzle apertures, gritty blue-collar space-mining hard sci-fi realism.
```

---

### W13｜回声研究院双极电磁谐振电子战脉冲阵列
* **`asset_id`**：`wpn_echo_ew_harmonic_array`｜**路径**：`assets/sprites/weapons/wpn_echo_ew_harmonic_array.png`｜**尺寸**：`64x64`（源图 `512`）｜**优先级**：`P1`
* **造型锚点**：绝非火炮，而是一台精密的旋转射电干扰仪！氧化银灰 `#8C949E` 与隔热米白精密转盘居中，前伸一对微型双音叉式黄铜 `#A38A5C` 电磁谐振振子与折叠抛物面网状微天线，中央透镜透出极微弱冰蓝 `#78B7D0` 校准指示点。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. An Echo Institute non-lethal electronic warfare harmonic pulse emitter turret—looks like a precision astronomical instrument, NOT a gun. Centered circular precision gimbal mount of oxidized silver-titanium (#8C949E) and matte off-white thermal ceramic (#C8C4B8) with deep cobalt-blue calibration ticks (#2D5D8A). Extending straight UP are twin parallel oxidized brass (#A38A5C) electromagnetic tuning-fork resonance prongs cradling a fine mesh parabolic micro-dish and a tiny pinpoint cold ice-blue sensor diode (#78B7D0). Crisp aerospace scientific hardware realism.
```

---

### W14｜回声研究院精密光学引力阻尼牵引炮
* **`asset_id`**：`wpn_echo_graviton_tether_emitter`｜**路径**：`assets/sprites/weapons/wpn_echo_graviton_tether_emitter.png`｜**尺寸**：`128x128`（源图 `1024`）｜**优先级**：`P1`
* **造型锚点**：类似大型天文望远镜与同心陀螺仪的结合体：居中精密双层仪器黄铜 `#A38A5C` 同心陀螺稳定环，环内架设一根修长、带有精细金属刻度标尺与保护百叶的氧化银灰引力折射镜筒笔直指上，前口嵌多层高透光学透镜。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. An Echo Institute heavy graviton-damping tether and tractor beam emitter array. Centered precision concentric oxidized brass (#A38A5C) gyroscopic gimbal rings set inside an off-white ceramic and silver-titanium housing (#8C949E) with crisp cobalt-blue measurement markings (#2D5D8A). Mounted along the exact centerline pointing straight UP is a long precision optical telescope-like graviton collimator barrel featuring retractable lead shutter vanes, delicate copper coils, and recessed multi-coated cyan-tinted optical glass lenses (#78B7D0) with zero external glow. High-precision deep-space observatory engineering.
```

---

### W15｜裂瞳教派钙化骨构裂解神经声波炮
* **`asset_id`**：`wpn_splitpupil_bone_rupture_cannon`｜**路径**：`assets/sprites/weapons/wpn_splitpupil_bone_rupture_cannon.png`｜**尺寸**：`128x128`（源图 `1024`）｜**优先级**：`P1`
* **红线要求**：严格贯彻 H.R. 吉格尔 + 《蔑视》干燥雕塑美学，零血腥烂肉！被暴力撑裂的暗锈铁灰旧炮座居中，内部生长出两根如巨兽下颌骨般对称向前合围的**干燥惨白钙化骨构炮臂 `#D2CCB8`**，由绷紧的漆黑钢缆状生物肌腱与钛钢螺栓紧固，两骨臂缝隙深处嵌一枚散发极克制病态生物幽绿 `#6FE3A6` 的神经裂解晶囊。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. A Split-Pupil Cult heavy biomechanical bone-rupture sonic cannon turret, aesthetic of H.R. Giger and Scorn—strictly dry, sterile, sculpted, ZERO messy blood or slimy gore. Centered circular rusted dark-iron industrial base (#3E3C3B) split open from within by two symmetrical, razor-sculpted dry porcelain-pale calcified bone mandible barrels (#D2CCB8) pointing straight UP, bound tightly with taut matte-black braided steel-cable bio-tendons and titanium bolts. Deeply recessed inside the bone cleft sits a semi-translucent pale-mint bioluminescent neural resonance organ (#6FE3A6) emitting a tightly contained internal glow. Cold, sacred, terrifying biomechanical precision.
```

---

### W16｜禁忌深渊“观测者”非欧折射观测炮
* **`asset_id`**：`wpn_abyss_forbidden_ocular_lance`｜**路径**：`assets/sprites/weapons/wpn_abyss_forbidden_ocular_lance.png`｜**尺寸**：`128x128`（源图 `1024`）｜**优先级**：`P2`
* **造型锚点**：源自“巴别号”与盲目奇点残片的禁忌大口径武器；底座为镜面黑曜石 `#0B0910` 断裂几何环，环心之上悬浮着三片违背透视角度、呈指向正上方的非欧多面黑曜石棱镜刃，刃心悬浮一粒极微小的深渊紫 `#5C2E91` 与病态淡金 `#E6C875` 折射晶核（无外溢紫雾）。

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, turret rotation pivot base strictly centered at exact canvas center (50%, 50%), unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO muzzle flash, NO glowing aura outside silhouette, NO cartoon outlines. A forbidden abyssal "Ocular Refraction Lance" experimental heavy weapon mount recovered from deep-void anomalies. Centered fractured circular gimbal ring of mirror-black obsidian (#0B0910) inlaid with hair-thin tarnished pale-gold circuitry (#E6C875). Suspended slightly detached above the dark ring and aligned straight UP are three razor-sharp angular black-obsidian prism blades arranged in impossible non-Euclidean symmetry around a tiny deeply contained deep-violet (#5C2E91) and pale-silver singularity focus crystal. Zero organic flesh, zero tentacles, zero external fog or bloom, eerie cold geometric perfection.
```

---

## 第二部分：8 类舰载无人机、护航艇与抛射单元俯视精灵（`drones/`）

### 引擎技术规范
* **统一尺寸**：源图 `512x512` 降采样导出透明 PNG **`64x64` px**，轮廓占画布约 `70%`，严格 90° 正交垂直朝上（12 点钟方向），左上 45° 冷白主光，纯黑 `#000000` 背景无尾焰无外溢光晕。
* **轮廓辨识度要求**：由于导出尺寸为 `64x64` px，必须在保持写实 PBR 材质的同时强调**极其清晰的高对比度剪影特征**，让玩家在混乱战场缩略视角下 0.5 秒内辨明敌我身份。

### 8 类无人机与抛射单元总览表

| 编号 | 所属派系 | 单位名称 | `asset_id` | 导出分辨率 | 优先级 | 投放母舰 |
| :---: | :--- | :--- | :--- | :---: | :---: | :--- |
| D01 | 三曜财团 | 白色流线战斗无人机 | `drone_trihelix_combat_wasp` | `64x64` | `P0` | 清算号/螺旋级/典律级 |
| D02 | 三曜·禁忌 | 巴别号相位光尘 | `drone_trihelix_babel_phase_mote` | `64x64` | `P1` | 巴别号禁忌主力舰 |
| D03 | 守灯修会 | “焊火级”载人重铅清道艇 | `drone_wick_manned_welder_cutter` | `64x64` | `P1` | 长明方舟级重铅母舰 |
| D04 | 守灯修会 | “补丁级”战地焊补驳船 | `drone_wick_patch_repair_barge` | `64x64` | `P2` | 长明方舟级重铅母舰 |
| D05 | 裂瞳教派 | 高爆殉道冲撞艇 / 骨翼蜂群 | `drone_splitpupil_martyr_ram_pod` | `64x64` | `P0` | 泣膜级/破盲级无畏舰 |
| D06 | 回声研究院 | “校标”深空测绘与干扰探针 | `drone_echo_calibration_probe` | `64x64` | `P1` | 钟摆级科研母舰 |
| D07 | 检疫看守者 | “闸刀”微型自主截击机 | `drone_warden_guillotine_micro` | `64x64` | `P1` | 铁棺级“零号熔断器” |
| D08 | 自由航商 | 抛射式工业诱饵雷柜 | `drone_syndicate_decoy_mine_crate` | `64x64` | `P1` | 金秤级/商队级甩货技能 |

---

### D01｜三曜白色流线战斗无人机
* **`asset_id`**：`drone_trihelix_combat_wasp`｜**路径**：`assets/sprites/drones/drone_trihelix_combat_wasp.png`｜**尺寸**：`64x64`｜**优先级**：`P0`

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, NO cartoon outlines. A Tri-Helix Corp sleek unmanned autonomous combat interceptor drone (18m scale), crisp razor-sharp white V-blade chevron silhouette. Seamless sterile pearlescent white nano-ceramic wings (#E4E8EC) over a mirror-dark titanium spine (#20242A) with a hairline contained electric-cyan sensor eye (#5CE6FF) embedded at the nose tip. Zero cockpit, zero rivets, zero hazard stripes, high-contrast unmistakable arrowhead silhouette readable at small game sprite scale.
```

---

### D02｜三曜“巴别号”相位光尘
* **`asset_id`**：`drone_trihelix_babel_phase_mote`｜**路径**：`assets/sprites/drones/drone_trihelix_babel_phase_mote.png`｜**尺寸**：`64x64`｜**优先级**：`P1`

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO external glow halo bleeding into background, NO cartoon outlines. A forbidden "Phase-Mote" autonomous crystalline swarm entity launched by "The Babel" (15m scale). A razor-sharp elongated diamond shard of glossy mirror-black obsidian (#0B0910) flanked by two tiny detached hovering white ceramic crescent splinters (#E4E8EC) held in rigid geometric symmetry. Inner crystalline facets refract intense contained deep abyssal violet (#6A2C91), pale tarnished gold (#D4AF5A), and eerie teal (#2A7B76) micro-lines strictly within the sharp geometric silhouette, zero tentacles, zero soft cloud blur.
```

---

### D03｜守灯“焊火级”载人重铅清道艇
* **`asset_id`**：`drone_wick_manned_welder_cutter`｜**路径**：`assets/sprites/drones/drone_wick_manned_welder_cutter.png`｜**尺寸**：`64x64`｜**优先级**：`P1`

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, NO cartoon outlines. An Order of the Wick rugged manned heavy-lead welding-cutter assault craft (24m scale). Squat boxy armored silhouette welded from thick matte oxidized lead-grey radiation slabs (#55585C) with a tiny caged warm-amber sodium cockpit slit (#E89F38). Protruding straight UP from the blunt prow are twin heavy tarnished-brass (#9C7B42) industrial cutting-torch pincer arms and a tiny bolted lead-salt breach charge, zero sleek sci-fi curves, unmistakable chunky industrial silhouette.
```

---

### D04｜守灯“补丁级”战地焊补驳船
* **`asset_id`**：`drone_wick_patch_repair_barge`｜**路径**：`assets/sprites/drones/drone_wick_patch_repair_barge.png`｜**尺寸**：`64x64`｜**优先级**：`P2`

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, NO cartoon outlines. An Order of the Wick manned battlefield armor-patching utility barge (28m scale). Wide rectangular heavy utility frame in dull oxidized lead-grey (#55585C) and ash-brown wear (#6B5E52), carrying two neatly strapped spare thick square riveted lead armor plates flat on its open dorsal cargo bed. Forward articulated oxidized-brass mechanical welding manipulators (#9C7B42) point UP alongside a tiny contained warm-amber work lamp (#E89F38), rugged utilitarian space-tug craftsmanship.
```

---

### D05｜裂瞳高爆殉道冲撞艇 / 骨翼蜂群
* **`asset_id`**：`drone_splitpupil_martyr_ram_pod`｜**路径**：`assets/sprites/drones/drone_splitpupil_martyr_ram_pod.png`｜**尺寸**：`64x64`｜**优先级**：`P0`

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, NO cartoon outlines. A Split-Pupil Cult high-explosive biomechanical martyr ramming pod / bone-wing swarm fighter (20m scale), aesthetic of H.R. Giger and Scorn—strictly dry sculpted bone and rusted metal, zero slimy gore. Razor-sharp forward calcified ivory-white bone spear tip (#D2CCB8) flanked by swept jagged pale bone wing-ribs gripping a battered dark rusted-iron engine casing (#3E3C3B). Deep inside its split central rib-frame pulses a tight, restrained overload crimson-red (#E03E2D) and pale-mint (#6FE3A6) unstable bio-core with zero external light spill.
```

---

### D06｜回声“校标”深空测绘与干扰探针
* **`asset_id`**：`drone_echo_calibration_probe`｜**路径**：`assets/sprites/drones/drone_echo_calibration_probe.png`｜**尺寸**：`64x64`｜**优先级**：`P1`

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, NO cartoon outlines. An Echo Institute "Calibration" autonomous deep-space survey and electronic-countermeasure drone (16m scale). Distinctive crisp scientific silhouette: a compact circular oxidized brass gyroscopic ring (#A38A5C) surrounding a matte off-white thermal ceramic core (#C8C4B8) accented with cobalt-blue ticks (#2D5D8A), extending a delicate slender forward titanium sensor needle pointing straight UP and twin tiny micro-dish fins with a microscopic ice-blue status dot (#78B7D0).
```

---

### D07｜检疫看守者“闸刀”微型自主截击机
* **`asset_id`**：`drone_warden_guillotine_micro`｜**路径**：`assets/sprites/drones/drone_warden_guillotine_micro.png`｜**尺寸**：`64x64`｜**优先级**：`P1`

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO thruster bloom outside hull, NO cartoon outlines. A Quarantine Wardens "Guillotine" autonomous micro-interceptor blade-drone (18m scale). Ruthlessly geometric, razor-thin angular wedge silhouette forged from ultra-absorbent matte carbon-black composite (#141619) with sharp beveled cold tungsten-grey metallic edges (#4A525A) catching crisp top-left highlight so it remains clearly legible against dark space. One single razor-thin horizontal crimson laser calibration slit (#D62828) recessed cleanly near the chisel nose, zero human markings, pure cold mechanical geometry.
```

---

### D08｜自由航商抛射式工业诱饵雷柜
* **`asset_id`**：`drone_syndicate_decoy_mine_crate`｜**路径**：`assets/sprites/drones/drone_syndicate_decoy_mine_crate.png`｜**尺寸**：`64x64`｜**优先级**：`P1`

```text
Strictly orthographic 90-degree top-down vertical view pointing straight UP, unified directional cold white lighting from top-left 45 degrees, photorealistic 3D hard-surface PBR game asset render, isolated on pure solid pitch-black #000000 background with NO stars, NO fog, NO external glow halo outside silhouette, NO cartoon outlines. A Gilded Syndicate jettisonable booby-trapped cargo-container decoy mine deployed by super-freighters (22m scale). A battered, corrugated industrial shipping container in weathered ochre-bronze (#7C5A3C) and chipped safety orange (#D95D39) with faded tarnished-gold stencil markings (#B58D3D); its top blast-doors are sprung symmetrically open revealing three armed heavy cylindrical industrial seismic proximity mines and chaff tubes inside, dotted with tiny crisp contained warning-amber armed LED pinpoints (#F2C14E).
```

---

## 第三部分：12 类战斗与超空间核心 VFX 贴图与 Shader 规范（`vfx/`）

### 引擎着色器接入总规范
* **Additive（加法混合）贴图铁律**：源图背景必须为绝对纯黑 `RGB(0,0,0)`，且边缘必须自然平滑衰减至完全死黑（无裁切硬方框），导入引擎后无需 Alpha 通道即可完美叠加发光。
* **Tileable（可无缝平铺）贴图铁律**：护盾网格、激光束主体、尾焰通道必须标注 `seamless tileable` 供 Shader 做 UV 滚动（`UV.y -= time * speed`）与菲涅耳（Fresnel）边缘强化。
* **Alpha Blend（透明混合）贴图**：用于深色实体破片、烟雾、幽绿孢子云，Codex 导出后自动剥离透明通道并预乘 Alpha（Premultiplied Alpha）以消除黑边。

### 12 类核心 VFX 资产总览表

| 编号 | VFX 中文名 | `asset_id` | 分辨率 | 混合模式 / Shader | 核心色板 Hex | 优先级 |
| :---: | :--- | :--- | :---: | :--- | :--- | :---: |
| V01 | 三曜六边形电青护盾纹理 | `vfx_shield_trihelix_hex_cyan` | `512x512` | `Additive` + Fresnel UV 滚动 | `#5CE6FF` / `#E4F9FF` | `P0` |
| V02 | 巴别号紫金折射护盾纹理 | `vfx_shield_babel_violet_gold` | `512x512` | `Additive` + Chromatic Shader | `#6A2C91` / `#D4AF5A` / `#2A7B76` | `P1` |
| V03 | 铁幕实弹炮口火光与曳光弹道 | `vfx_muzzle_ballistic_tracer` | `512x256` | `Additive` | `#FF6B2B` / `#FFF0C2` / `#8F2A2A` | `P0` |
| V04 | 三曜/高能聚焦激光束贴图 | `vfx_beam_energy_lance` | `512x128` | `Additive`（X轴无缝平铺） | `#5CE6FF` / `#FFFFFF` / `#1B8AB8` | `P0` |
| V05 | 守灯铜钟低频环形冲击波 | `vfx_wave_wick_brass_bell_ring` | `512x512` | `Additive` + 径向缩放扩散 | `#E89F38` / `#FFF0C2` / `#9C7B42` | `P0` |
| V06 | 裂瞳生物幽绿浆液与孢子云 | `vfx_bio_splitpupil_ichor_spore` | `512x512` | `Alpha Blend` + 柔和核心自发光 | `#6FE3A6` / `#D2CCB8` / `#2A5944` | `P1` |
| V07 | 折隙闪现残影与空间撕裂遮罩 | `vfx_phase_afterimage_glitch` | `512x512` | `Additive` / Glitch Mask Shader | `#5CE6FF` / `#5C2E91` / `#CBD2D9` | `P0` |
| V08 | 铁幕重工业炽橙引擎尾焰 | `vfx_thruster_iron_chemical_plume` | `128x512` | `Additive`（Y轴闪烁缩放） | `#FF6B2B` / `#FFF0C2` / `#B83B14` | `P0` |
| V09 | 三曜精密电青离子引擎尾焰 | `vfx_thruster_trihelix_ion_plume` | `128x512` | `Additive`（高频微脉动） | `#5CE6FF` / `#EBF5FF` / `#1D6E9E` | `P0` |
| V10 | 守灯焊炉暖琥珀蒸汽与火烬尾焰 | `vfx_thruster_wick_furnace_plume` | `128x512` | `Additive` + 暗灰蒸汽 Alpha | `#E89F38` / `#D9531E` / `#55585C` | `P1` |
| V11 | 真空爆炸火球与金属破片 4×4 图集 | `vfx_explosion_debris_atlas` | `1024x1024` | `Additive`（火光）/`Alpha`（破片） | `#FF6B2B` / `#FFF4D6` / `#3A3F44` | `P0` |
| V12 | 黑洞引力透镜与空间扭曲法线图 | `vfx_lens_blackhole_distortion_normal` | `512x512` | `Screen-Space UV Distortion` | `#8080FF`（中性法线）+ `#5C2E91` | `P1` |

---

### V01｜三曜六边形电青能量护盾无缝贴图
* **`asset_id`**：`vfx_shield_trihelix_hex_cyan`｜**输出路径**：`assets/vfx/vfx_shield_trihelix_hex_cyan.png`
* **导出分辨率**：`512x512` px（无缝可平铺 Seamless Tileable）｜**优先级**：`P0`
* **混合模式与色彩参数**：`Additive`；主能量线 `#5CE6FF`、节点高光 `#E4F9FF`、受击波纹暗青 `#1B8AB8`；Shader 侧通过受击坐标距离函数叠加亮度涟漪，边缘随相控偏导场电容负载与失锚压力比（`capacitor_load / resonance_instability`）平滑插值至警戒紫红白。

```text
Seamless tileable 2D game VFX texture on pure pitch-black #000000 background, strictly flat orthographic 2D texture map, NO 3D perspective sphere, NO cartoon outlines. Ultra-crisp hard sci-fi precision hexagonal energy shield lattice for Tri-Helix Corp warships. Razor-thin glowing electric-cyan (#5CE6FF) interlocking hexagonal micro-grid lines with brilliant icy-white (#E4F9FF) vertex intersection nodes and subtle varying internal hexagonal cell opacity in deep electric blue (#1B8AB8), subtle digital scanline micro-interference across the cells, cleanly tileable across all four edges for additive game shader rendering.
```

---

### V02｜巴别号紫金非欧折射护盾贴图
* **`asset_id`**：`vfx_shield_babel_violet_gold`｜**输出路径**：`assets/vfx/vfx_shield_babel_violet_gold.png`
* **导出分辨率**：`512x512` px（无缝可平铺）｜**优先级**：`P1`
* **混合模式与色彩参数**：`Additive` + Chromatic Aberration UV Offset；主折射色深渊紫 `#6A2C91`、病态淡金棱线 `#D4AF5A`、相位幽蓝绿 `#2A7B76`。Shader 采用双层反向旋转采样，制造违背直觉的非欧多面折射视觉。

```text
Seamless tileable 2D game VFX texture on pure pitch-black #000000 background, strictly flat orthographic 2D texture map, NO 3D sphere, NO cartoon outlines. Non-Euclidean fractured geometric crystal-prism energy shield pattern for an abyssal forbidden spaceship ("The Babel"). Sharp interlocking irregular Voronoi and impossible angular polygonal fracture lines glowing with refined deep abyssal violet (#6A2C91), delicate tarnished pale-gold hairline veins (#D4AF5A), and faint ghostly teal prismatic dispersion highlights (#2A7B76), resembling shattered dark obsidian glass reflecting cosmic light, cleanly seamless across all edges for additive shader overlay.
```

---

### V03｜铁幕实弹炽烈炮口火光与曳光弹道精灵表
* **`asset_id`**：`vfx_muzzle_ballistic_tracer`｜**输出路径**：`assets/vfx/vfx_muzzle_ballistic_tracer.png`
* **导出分辨率**：`512x256` px（左半区 256×256 为朝右爆发的炮口炽烈十字星火光与火星；右半区 256×256 为 4 条水平细长超高速实弹曳光弹道）｜**优先级**：`P0`
* **混合模式与色彩参数**：`Additive`；核心炽白 `#FFF0C2`、主火焰橙 `#FF6B2B`、边缘焦烟暗红 `#8F2A2A`；引擎通过随机缩放与 `±15°` 旋转炮口火光帧实现极其爽快的实弹打击反馈。

```text
2D game VFX sprite sheet on pure pitch-black #000000 background, strictly flat orthographic view, photorealistic high-speed weapon photography aesthetic, NO cartoon flames, NO borders. Left half displays an explosive hard sci-fi heavy naval cannon muzzle flash pointing right: blinding incandescent white-yellow core (#FFF0C2) bursting into jagged fiery orange propellant gas jets (#FF6B2B), dark crimson heat edges (#8F2A2A), and sharp pinpoint incandescent metal sparks cleanly fading to pure #000000 before edges. Right half displays four neat horizontal parallel kinetic autocannon and railgun tracer projectile streaks of varying thickness, white-hot nose tips tapering smoothly into glowing molten-orange plasma trails, crisp additive VFX asset.
```

---

### V04｜三曜/高能聚焦激光束横向可拉伸贴图
* **`asset_id`**：`vfx_beam_energy_lance`｜**输出路径**：`assets/vfx/vfx_beam_energy_lance.png`
* **导出分辨率**：`512x128` px（X 轴严格无缝平铺，Y 轴上下边缘完全平滑衰减至 `#000000`）｜**优先级**：`P0`
* **混合模式与色彩参数**：`Additive`；激光核心纯白 `#FFFFFF`、内层电青 `#5CE6FF`、外层衰减深青 `#1B8AB8`；Shader 沿 X 轴高速滚动噪波纹并支持运行时 `ColorModulate` 染色（复用于裂瞳苍白幽绿凝视射线与看守者猩红消毒激光）。

```text
Horizontally seamless tileable 2D game VFX laser beam texture strip on pure solid pitch-black #000000 background, strictly centered horizontally across the 512x128 canvas with top and bottom borders fading completely to solid #000000. Ultra-sharp photorealistic high-energy hard sci-fi plasma-laser lance beam: blinding razor-straight pure white inner filament core (#FFFFFF), tight swirling ionized electric-cyan energy sheath (#5CE6FF) with crisp longitudinal plasma striations and microscopic harmonic ripple filaments, fading cleanly through deep cerulean blue (#1B8AB8) into black. Seamless left-to-right tiling for endless beam UV scrolling, zero cartoon outlines.
```

---

### V05｜守灯铜钟低频物理共振环形冲击波贴图
* **`asset_id`**：`vfx_wave_wick_brass_bell_ring`｜**输出路径**：`assets/vfx/vfx_wave_wick_brass_bell_ring.png`
* **导出分辨率**：`512x512` px（完美正圆居中，距边缘留 10% 纯黑衰减安全距）｜**优先级**：`P0`
* **混合模式与色彩参数**：`Additive`（并可同步驱动一次淡幅屏幕径向波纹扭曲）；波峰高光 `#FFF0C2`、主环暖琥珀 `#E89F38`、尾迹古铜 `#9C7B42`。视觉质感为物理高频同心声学驻波环而非魔法符文！

```text
2D game VFX radial shockwave texture strictly centered on pure solid pitch-black #000000 background, strictly flat top-down orthographic view, cleanly fading to solid #000000 well before canvas edges, NO fantasy runes, NO magic circles. A realistic high-energy acoustic-gravitational physical resonance shockwave ring generated by a colossal solid brass ship bell. Multiple crisp concentric harmonic pressure ripples radiating cleanly outward: razor-bright pale-gold leading crest (#FFF0C2), warm amber-brass resonant inner waves (#E89F38, #9C7B42) textured with fine metallic dust interference striations and realistic shock-front refraction streaks, grounded cinematic hard sci-fi physics VFX.
```

---

### V06｜裂瞳病态生物幽绿荧光浆液与共鸣孢子云贴图
* **`asset_id`**：`vfx_bio_splitpupil_ichor_spore`｜**输出路径**：`assets/vfx/vfx_bio_splitpupil_ichor_spore.png`
* **导出分辨率**：`512x512` px（2×2 四变体粒子图集，供粒子发射器随机采样旋转）｜**优先级**：`P1`
* **混合模式与色彩参数**：`Alpha Blend`（暗影孢子云底）+ 弱自发光着色；主幽绿荧光 `#6FE3A6`、干骨灰白碎屑 `#D2CCB8`、深海墨绿阴影 `#2A5944`。绝不画成廉价卡通毒液史莱姆，而是深海浮游生物磷光与细微悬浮骨粉云雾的冰冷质感。

```text
2D game VFX 2x2 particle sprite atlas on pure pitch-black #000000 background, strictly flat orthographic view, four cleanly separated organic atmospheric particle clouds with generous black margins around each quadrant, NO cartoon slime, NO bright neon toxic blobs. Cold eerie bioluminescent deep-sea spore mist and micro-calcified bone-dust clouds for a cosmic biomechanical cult: delicate wispy dark emerald-slate vapor (#2A5944) interwoven with fine cold pale-mint bioluminescent filaments (#6FE3A6) and pinpoint floating ivory bone-ash specks (#D2CCB8), photographic macro microscopy and deep-ocean bioluminescence realism, soft smooth fade to black.
```

---

### V07｜折隙闪现残影与空间撕裂噪点遮罩贴图
* **`asset_id`**：`vfx_phase_afterimage_glitch`｜**输出路径**：`assets/vfx/vfx_phase_afterimage_glitch.png`
* **导出分辨率**：`512x512` px（无缝平铺噪波与空间切片遮罩，配合船体 Sprite 拷贝渲染瞬移残影）｜**优先级**：`P0`
* **混合模式与色彩参数**：`Additive` + Custom Phase Dissolve Shader；边缘裂隙电青 `#5CE6FF`、深渊折隙紫 `#5C2E91`、苍白死雾静噪 `#CBD2D9`。折光级/巴别号闪现瞬间将战舰轮廓沿此遮罩产生水平信号切片撕裂并按时间消散。

```text
Seamless tileable 2D game VFX glitch and spatial-phase dissolve mask texture on pure pitch-black #000000 background, strictly flat 2D graphic shader texture. Realistic dark sci-fi quantum phase-shift tear pattern combining ultra-fine horizontal chromatic scanline fractures, stretched crystalline static noise streaks in cold pale-silver (#CBD2D9), electric-cyan phase-edge sparks (#5CE6FF), and deep abyssal violet temporal shadow seams (#5C2E91). High-contrast clinical spatial distortion aesthetic reminiscent of analog film double-exposure and gravitational signal collapse, cleanly seamless across all four edges.
```

---

### V08｜铁幕重工业炽橙化学/聚变引擎尾焰贴图
* **`asset_id`**：`vfx_thruster_iron_chemical_plume`｜**输出路径**：`assets/vfx/vfx_thruster_iron_chemical_plume.png`
* **导出分辨率**：`128x512` px（顶边对齐舰尾喷口，尾焰严格笔直向下 `Y+` 延伸并自然衰减至底边与左右边纯黑 `#000000`）｜**优先级**：`P0`
* **混合模式与色彩参数**：`Additive`；喷口炽白核 `#FFF0C2`、马赫环主火焰 `#FF6B2B`、尾部焦橙红衰减 `#B83B14`；运行时随飞船油门 `throttle` 拉伸 `scale.y` 并叠加高频抖动。

```text
2D game VFX vertical spaceship engine exhaust plume sprite on pure solid pitch-black #000000 background, strictly vertical pointing straight DOWN from top-center thruster origin, cleanly tapering to solid #000000 well before bottom, left, and right edges, NO ship hull visible. Brutal heavy industrial chemical-fusion thruster flame for Iron Directorate warships: blinding hot white-yellow combustion throat at top (#FFF0C2) erupting downward into turbulent fiery orange-red shock-diamond Mach rings (#FF6B2B) with coarse gritty incandescent soot sparks and deep burnt-crimson tail dissipation (#B83B14). Photorealistic real-world rocket test-stand exhaust photography.
```

---

### V09｜三曜无菌电青精密离子引擎尾焰贴图
* **`asset_id`**：`vfx_thruster_trihelix_ion_plume`｜**输出路径**：`assets/vfx/vfx_thruster_trihelix_ion_plume.png`
* **导出分辨率**：`128x512` px（顶边对齐喷口，向下垂直衰减至纯黑 `#000000`）｜**优先级**：`P0`
* **混合模式与色彩参数**：`Additive`；核心纯白微青 `#EBF5FF`、主离子束 `#5CE6FF`、柔和深蓝散射 `#1D6E9E`；呈现极度笔直、洁净、无火星烟雾的层流等离子束。

```text
2D game VFX vertical spaceship ion-drive exhaust plume sprite on pure solid pitch-black #000000 background, strictly vertical pointing straight DOWN from top-center emitter origin, smoothly tapering to pure #000000 before all margins, NO ship hull visible. Ultra-clean sterile precision ion-plasma drive plume for Tri-Helix Corp vessels: intensely bright pure cold-white needle core (#EBF5FF) encased in a razor-smooth, laminar electric-cyan magnetic plasma cone (#5CE6FF) fading silently into deep translucent sapphire blue (#1D6E9E). Zero smoke, zero orange sparks, zero turbulence—cold surgical high-efficiency propulsion realism.
```

---

### V10｜守灯老式焊炉暖琥珀蒸汽与火烬尾焰贴图
* **`asset_id`**：`vfx_thruster_wick_furnace_plume`｜**输出路径**：`assets/vfx/vfx_thruster_wick_furnace_plume.png`
* **导出分辨率**：`128x512` px（顶边对齐喷口，向下垂直扩散衰减至纯黑 `#000000`）｜**优先级**：`P1`
* **混合模式与色彩参数**：`Additive`（外加粒子系统补发微弱 `#55585C` 灰白姿态蒸汽）；炉口暖白 `#FFF0C2`、主尾焰暖琥珀 `#E89F38`、余烬焦橘 `#D9531E`；呈现略显笨拙、粗糙、带着飘散铁炉火星与热蒸汽的实用主义喷流。

```text
2D game VFX vertical spaceship furnace-drive exhaust plume sprite on pure solid pitch-black #000000 background, strictly vertical pointing straight DOWN from top-center origin, cleanly fading to pure #000000 before canvas edges, NO ship hull visible. Rugged, old-fashioned industrial thermal-furnace thruster plume for Order of the Wick lead-armored barges: wide blunt warm incandescent cream-amber core (#FFF0C2, #E89F38) billowing downward into uneven, heavy scorched-orange plasma wash (#D9531E) flecked with drifting glowing slag embers and faint venting industrial steam wisps (#55585C). Grounded, clunky, deeply human industrial propulsion aesthetic.
```

---

### V11｜硬科幻真空战舰爆炸火球与金属破片 4×4 序列图集
* **`asset_id`**：`vfx_explosion_debris_atlas`｜**输出路径**：`assets/vfx/vfx_explosion_debris_atlas.png`
* **导出分辨率**：`1024x1024` px（严格 4 行 × 4 列 = 16 帧等距网格，每帧 `256x256` px；从第 1 帧核心白热聚变引爆 → 第 5~10 帧高速真空膨胀火球与炽热熔融破片四射 → 第 11~16 帧迅速冷却坍缩为暗红残烬与翻滚剪影铁片直至完全消散）｜**优先级**：`P0`
* **混合模式与色彩参数**：`Additive`（主爆燃与聚变闪光）配合独立破片粒子 `Alpha Blend`；瞬间核心 `#FFF4D6`、膨胀火焰 `#FF6B2B`、冷却暗烬 `#7A2828`、焦黑金属破片 `#3A3F44`；遵循真实太空真空爆炸特征——**短促、刺眼、无重力上升蘑菇云、放射状极速飞散！**

```text
2D game VFX 4x4 grid sequential animation sprite sheet (16 evenly spaced frames, 4 rows by 4 columns) on pure pitch-black #000000 background, strictly top-down orthographic space view, NO cartoon smoke puffs, NO rising gravity mushroom clouds. Photorealistic hard sci-fi vacuum spacecraft reactor explosion sequence progressing cleanly left-to-right, top-to-bottom: frames 1-3 show a blinding white-hot pinpoint fusion flash (#FFF4D6) and crisp shock ring; frames 4-9 expand radially in zero gravity into violent fiery molten-orange plasma bursts (#FF6B2B) flinging razor-sharp glowing white-hot hull fragments and dark scorched steel shards (#3A3F44) outward; frames 10-16 rapidly cool in vacuum into fading dark crimson embers (#7A2828), thin ionized vapor rings, and vanishing debris back to pure black #000000 in frame 16. Strictly aligned cell centers for game flipbook playback.
```

---

### V12｜黑洞奇点与苍白回波引力透镜扭曲法线贴图
* **`asset_id`**：`vfx_lens_blackhole_distortion_normal`｜**输出路径**：`assets/vfx/vfx_lens_blackhole_distortion_normal.png`
* **导出分辨率**：`512x512` px（中心径向对称，外围平滑过渡至标准中性无偏移法线色 `RGB(128, 128, 255)` / `#8080FF`，确保屏幕空间扭曲 Shader 零边缘接缝）｜**优先级**：`P1`
* **混合模式与色彩参数**：`Screen-Space Refraction / UV Distortion Shader`（读取 `R/G` 通道作为 `(dx, dy)` 像素偏移向量，不直接作为彩色叠加显示；Shader 可选附加边缘深渊紫 `#5C2E91` 与苍白死雾 `#CBD2D9` 极细色散镶边）。用于“无光之瞳”盲目奇点、“巴别号”空间裂隙及“时折猎手/潮汐纺锤”周围的真实星光引力弯曲特效！

```text
2D tangent-space normal map distortion texture for a game engine screen-space gravitational lensing shader, strictly flat orthographic 512x512 technical map, centered radially with outer perimeter fading seamlessly into flat neutral normal-map lavender-blue RGB(128, 128, 255) (#8080FF) with zero edge seams. Smooth concentric spherical gravitational lens normal distortion field representing a black-hole event horizon and folded spacetime ripple: vivid clean tangent-space red-green-cyan-magenta directional slope gradients swirling gently inward with subtle high-frequency concentric spacetime wave rings near the inner horizon ring, mathematically smooth anti-aliased transitions suitable for direct UV offset sampling in Godot/Unity shaders.
```

---

## 第四部分：武器 / 无人机 / VFX 通用负向提示词（Negative Prompt）

```text
cartoon, comic, anime, cel shading, thick black outlines, hand-drawn sketch, watercolor, oil painting brushstrokes, 3/4 perspective tilt, isometric angle, angled view, off-center pivot, background stars, nebula background, lens flare bleeding outside silhouette, bright neon cyberpunk rainbow, plastic toy gloss, fantasy magic runes, glowing spell circles, messy red blood gore, slimy green toxic goo, octopus tentacles, blurry, low resolution, compression artifacts, text, watermark, UI, HUD, frame border
```

---

## 第五部分：资产数量统计、P0/P1/P2 分布与引擎接入 QA 检查点

### 1. 资产数量与优先级分布总表（`02` 文档合计 36 项）

| 资产大类 | 总数量 | `P0`（首期闭环必出） | `P1`（主力拓展与核心战技） | `P2`（后期/禁忌补全） |
| :--- | :---: | :---: | :---: | :---: |
| **第一部分：独立可旋转武器炮塔与挂件** | `16` 款 | `6`（W01/W02/W04/W06/W07/W09） | `9`（W03/W05/W08/W10~W15） | `1`（W16） |
| **第二部分：舰载无人机、护航艇与诱饵单元** | `8` 类 | `2`（D01/D05） | `5`（D02/D03/D06/D07/D08） | `1`（D04） |
| **第三部分：核心战斗与超空间 VFX 贴图** | `12` 类 | `8`（V01/V03/V04/V05/V07/V08/V09/V11） | `4`（V02/V06/V10/V12） | `0` |
| **合计** | **`36` 项** | **`16` 项** | **`18` 项** | **`2` 项** |

### 2. Codex 批处理与引擎对接质检清单
1. **炮塔轴心复核**：抽检每张 `64x64` / `128x128` 武器精灵，叠加十字参考线验证旋转圆座中心严格落于 `(32, 32)` / `(64, 64)`，且 360° 旋转测试时不超出目标舰船 `recessed turret socket` 边界。
2. **无缝贴图测试**：`V01`、`V02`、`V07` 执行 2×2 平铺测试验证四边零接缝；`V04` 执行左右横向平铺验证无硬切线，同时检查上下边缘像素灰度归零（`RGB(0,0,0)`）。
3. **法线贴图校验**：`V12` 导出后严禁开启 sRGB 色彩空间压缩（必须以 Linear / Uncompressed RGBA8 导入引擎），并核验四周边缘 4px 区域稳定回归中性法线值 `RGB(128, 128, 255)`，防止屏幕空间扭曲 Shader 产生矩形框伪影。
4. **爆炸图集网格校验**：`V11` 按 `256x256` 切割 16 帧后播放 24fps 预览，确认中心锚点无抖动漂移、第 16 帧完整收黑归零。
