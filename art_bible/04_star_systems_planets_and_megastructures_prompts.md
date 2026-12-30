# 04｜《沉渊航路（Sunken Meridian）》星系天体、行星贴图、空间站与宇宙巨构美术生产提示词库

> **文档角色**：星系大地图天体资产、行星球体与等距柱状地表贴图、核心空间站/宇宙巨构双视角资产（俯视星图精灵 + 16:9 进港震撼远景 CG），以及深空/超空间无缝平铺背景的 Codex 工业级美术生产圣经。  
> **上游权威基准**：严格遵循 [00_art_direction_master_and_qa_rules.md](./00_art_direction_master_and_qa_rules.md) 及三星环图谱（`01_inner_ring_atlas.md`、`02_mid_ring_rust_belt_atlas.md`、`03_outer_abyss_black_tide_atlas.md`），100% 忠实于 `S.C. 204` 全 21 星系地标、八大派系材质矩阵与宏观尺度美学。  
> **资产覆盖统计**：
> - **第一部分**：7 类恒星与奇点天体渲染贴图（`1024x1024` 纯黑底）— **7 项 / 7 条 Prompt**
> - **第二部分**：10 类典型行星/卫星（每类含 `1024x1024` 星图球体 + `2048x1024` 2:1 等距柱状无缝地表贴图 + PBR 材质指引）— **10 类 / 20 条 Prompt**
> - **第三部分**：19 座核心空间站与宇宙巨构（完整覆盖 18 座标准站点/巨构 + 终极封印中枢盲目观测站；每座均配齐 `512x512` 纯黑底俯视星图精灵 + `1920x1080` 16:9 进港停泊远景 CG）— **19 座 / 38 条 Prompt**
> - **第四部分**：4 套无缝平铺深空与超空间背景图（`2048x2048` Tileable）— **4 套 / 4 条 Prompt**
> - **合计**：**40 组宏观宇宙核心资产 / 69 条独立工业级英文 Prompt**。

---

## 零、Codex 全局技术规格与通用负向提示词（Mandatory Pipeline Rules）

### 1. 引擎集成与后处理铁律
1. **星图恒星与行星球体贴图（`1024x1024`）**：源图必须为 `pure pitch-black background (#000000)`、**无背景杂星点、无额外星云污染边缘**，球体/恒星居中并保留 **12% ~ 18% 安全边缘留白**（防止日冕光晕或行星环裁切）。恒星通过引擎 `Additive` 加法混合叠加至星系背景，行星球体通过边缘羽化/圆形蒙版导出带 Alpha 通道 `.png`。
2. **2:1 等距柱状行星地表贴图（`2048x1024`）**：用于 3D 球体 Shader 实时自转映射，必须声明 `seamless equirectangular 2:1 spherical projection texture map, flat unlit albedo, no shading, no vignette, horizontally tileable`，极地需预留自然拉伸过渡。
3. **空间站与巨构俯视星图精灵（目标 `512x512`，建议 `1024x1024` 生成后降采样）**：严格遵守总纲 **90° 正交垂直俯视（Strict orthographic top-down）** + **全局统一左上角 45° 冷白主光 + 微弱右下角冷蓝反光** + **纯净 `#000000` 绝对黑底**，无透视歪斜、无背景星空，确保与 2D 战舰精灵无缝拼合。
4. **空间站进港 16:9 震撼远景 CG（`1920x1080`）**：用作进港界面全景背景或星系初抵过场，强调《沙丘》《星际穿越》《EVE Online》《苍穹浩瀚》级别的**天文尺度感**（以极小比例的对接货船、密如尘埃的工业舷窗灯点反衬数公里乃至数万公里巨构），并在画面底部自然压暗预留约 `15%` 港口 UI 菜单叠放区。
5. **无缝深空与超空间背景（`2048x2048`）**：必须启用/强制 `seamless tileable pattern` 约束，边缘低对比度过渡，杜绝任何在平铺接缝处暴露明显亮斑的中央巨型焦点。

### 2. 分场景通用负向提示词（Universal Negative Prompts）

* **A. 纯黑底天体/俯视精灵负向词（适用于第一、二部分球体及第三部分俯视贴图）**：
```text
cartoon, comic, anime, cel shading, thick black outlines, hand-drawn sketch, painterly brushstrokes, glossy plastic toy, cheap CGI, starfield background, background stars, nebula behind object, lens flare bleeding to edges, cropped silhouette, 3/4 isometric perspective tilt, tilted angle, watermark, text, labels, UI, HUD, blurry, low detail
```

* **B. 2:1 等距柱状地表贴图负向词（适用于第二部分 Albedo 地表贴图）**：
```text
sphere, globe, circular planet, space background, shadows, directional sunlight, terminator line, specular glare, clouds obscuring surface, vignette, borders, seams, text, labels, cartoon, painterly, blurry
```

* **C. 16:9 进港远景 CG 与深空背景负向词（适用于第三部分远景 CG 及第四部分背景）**：
```text
cartoon, comic, anime, cel shading, thick black outlines, glossy plastic toy, bright neon cyberpunk cliché, oversaturated rainbow sci-fi, goofy Cthulhu tentacles, fleshy cartoon monster, miniature toy scale, cheap low-poly 3D render, blurry, low detail, text, watermark, UI, HUD, logos
```

---

## 第一部分：7 类恒星与奇点天体资产（`1024x1024` 纯黑底星图渲染贴图）

> **输出根目录**：`assets/planets_and_stars/stars/`｜**目标规格**：`1024 x 1024 px`（PNG，纯黑底用于 `Additive` 混合或软边 Alpha 提取）｜**风格锚点**：NASA SDO 极紫外太阳实拍 ×《星际穿越》天文物理渲染。

### 1. `star_decaying_yellow_white`｜衰退黄白主序星
* **归属星系**：铁誓（正统之光，红移 0.9%）、回声（苍白主序星，衰减 1.7%）、旧枢（旧枢恒星，G8 黄橙）、旧铸（锻火，F 型）
* **目标路径**：`assets/planets_and_stars/stars/star_decaying_yellow_white.png`｜**优先级**：`P0`
* **中文美术锚点**：乍看仍是温和可亲的黄白/淡暖金恒星，细看日冕边缘却显出失血般的苍白疲态——对流米粒组织略显稀疏迟缓，日珥暗沉偏冷，极外围隐约有几缕细若蛛丝、几乎难以察觉的暗灰冷流正缓慢流失热量。球体占画布约 65%，四周留足柔和衰减日冕，背景绝对纯黑。
* **英文 Prompt**：
```text
Photorealistic astronomical space render of a slowly decaying yellow-white G-type main-sequence star isolated in the exact center of a pure pitch-black void (#000000), NASA SDO solar telescope photography meets Interstellar realism. The glowing pale warm-gold and bleached ivory photosphere shows hyper-detailed convective plasma granulation, darkened sunspot clusters, and slightly sluggish, thinning solar prominences along the limb. A subtle, cold pale-ash corona fades smoothly into total blackness well before the canvas edges, with faint barely perceptible wisps of dimming energy bleeding away, conveying a star quietly losing its warmth over decades. Zero background stars, zero lens flare artifacts hitting the frame border, centered circular composition occupying 65% of canvas, ultra-sharp scientific realism, 8k, --ar 1:1
```

### 2. `star_dim_orange_red_dwarf`｜暗橙红矮星
* **归属星系**：锈带（老炭）、灰烬（余烬）、净烛（微炬，偏暖 K 型）、盐冢（盐炉）、回廊（残灯，可调低明度作褐矮星变体）
* **目标路径**：`assets/planets_and_stars/stars/star_dim_orange_red_dwarf.png`｜**优先级**：`P0`
* **中文美术锚点**：黯淡、衰老、像块将熄工业炉炭的 K/M 型暗橙红矮星。表面遍布大块暗褐冷却星斑与粘稠暗红铁锈色对流纹路，亮度低沉压抑，微弱的焦橙色日冕紧贴球体边缘，自带底层边疆的寒意与铁锈感。
* **英文 Prompt**：
```text
Photorealistic astronomical render of a dim, aging dark-orange M-type red dwarf star centered on a pure pitch-black background (#000000), scientific astrophysics photography aesthetic. The sullen ember-orange and deep rust-crimson stellar surface is heavily mottled with vast dark charcoal-brown magnetic starspots and thick, sluggish molten-iron plasma convection cells. Only a tight, subdued burnt-amber chromospheric glow and low, heavy magnetic plasma loops hug the limb, fading rapidly into absolute pitch black well within the frame. Cold, exhausted frontier atmosphere, no background stars, no bright flare overspill, centered 62% scale, ultra-detailed solar surface physics, 8k, --ar 1:1
```

### 3. `star_cold_white_a_type`｜冷白 A 型星
* **归属星系**：明镜（白昼，三曜财团总部恒星）、静水（冰镜，A9 微蓝冷星）
* **目标路径**：`assets/planets_and_stars/stars/star_cold_white_a_type.png`｜**优先级**：`P0`
* **中文美术锚点**：无菌手术灯般刺眼冰冷的高温蓝白 A 型主序星。表面洁白发青、纹理极其细腻锐利，几乎无温暖橙色调；外圈散发精确均匀的电青冰白高能日冕辉光，与三曜财团珍珠白美学及静水星系冰晶气质高度呼应。
* **英文 Prompt**：
```text
Photorealistic astrophysical render of a blindingly bright, sterile cold-white A-type star centered on a pure pitch-black background (#000000), Interstellar and NASA extreme-UV observatory realism. The intensely luminous ice-white photosphere displays razor-fine high-temperature plasma striations with a crisp pale cyan-blue limb tint, completely devoid of warm yellow or orange tones. A sleek, clinical electric-white and faint glacial-blue corona radiates evenly outward before fading cleanly into pitch blackness inside the frame boundary. Sterile, surgical, high-energy brilliance, zero background stars, centered 62% diameter, crisp astronomical photorealism, 8k, --ar 1:1
```

### 4. `star_dying_red_giant`｜濒死红巨星
* **归属星系**：红瞳星系（赤盲 Crimson Blind — 裂瞳教派大本营恒星）
* **目标路径**：`assets/planets_and_stars/stars/star_dying_red_giant.png`｜**优先级**：`P0`
* **中文美术锚点**：极度膨胀、濒临坍缩的暗红巨星。核心视觉特征严格忠于图谱：表面布满直径数十万公里、宛如**巨型虹膜裂纹般的漆黑磁暴黑子带**，膨胀松散的外层大气喷涌着病态铁锈红与微弱瘀紫金交织的剧烈日冕耀斑，远看令人下意识联想到一只发炎充血的星空盲瞳（克制写实，绝非卡通眼球！）。
* **英文 Prompt**：
```text
Photorealistic cosmic horror astrophysics render of a bloated, dying dark-crimson red giant star ("Crimson Blind") centered on a pure pitch-black background (#000000), realistic telescope imagery meets Dune bleak grandeur. Its swollen, turbulent deep blood-red and oxidized-rust surface boils with massive convective super-granules torn across by dramatic radial fissures of pitch-black magnetic sunspot bands subtly evoking the eerie organic fractures of a cracked iris without being literal. Unstable, ragged solar flares of bruised crimson and faint sickly violet-gold erupt asymmetrically into a dusty dark-red outer halo that dissolves cleanly into pure black before the edges. Zero background stars, ominous oppressive astronomical scale, centered 68% scale, 8k, --ar 1:1
```

### 5. `star_blue_white_dwarf_dust`｜蓝白矮星与尘云
* **归属星系**：黑礁星域（冷烬 Cold-Cinder）、白骨镜海（素镜，水银微尘环绕）、双子锁星系（中子星/黑洞伴星参考母板）
* **目标路径**：`assets/planets_and_stars/stars/star_blue_white_dwarf_dust.png`｜**优先级**：`P0`
* **中文美术锚点**：体积极度致密紧缩（占画布 38%）、散发令人皮肤发青的刺眼紫外冷白与冰蓝强光的濒死蓝白矮星；其外围 40%~80% 半径范围内缠绕着浓密、剪影锐利如深海礁石的**含碳漆黑星际尘云碎带**，被核心冷白逆光勾勒出极具杀气的银蓝边缘轮廓。
* **英文 Prompt**：
```text
Photorealistic deep-space astronomical sprite of a tiny, hyper-dense dying blue-white dwarf star encircled by jagged dark carbon-dust clouds, centered on a pure pitch-black background (#000000), realistic Hubble and EVE Online visual fidelity. At the exact center burns a fiercely intense, compact ultraviolet-white and cold cyan stellar core (only 32% of canvas width) radiating stark piercing light. Swirling closely around it in an irregular orbital shroud are dense, opaque charcoal-black interstellar carbon dust filaments and jagged reef-like mineral clouds whose inner edges catch razor-sharp silver-blue rim lighting. Outer dust wisps fade completely to #000000 well inside canvas borders. No background starfield, cold desolate abyssal atmosphere, 8k, --ar 1:1
```

### 6. `star_trinary_charcoal_dead`｜熄星坟场三体炭黑死星
* **归属星系**：熄星坟场（第 18 星系 — 灰烬一、二、三号死星）
* **目标路径**：`assets/planets_and_stars/stars/star_trinary_charcoal_dead.png`｜**优先级**：`P0`
* **中文美术锚点**：沉渊最令人窒息的天体奇观——三颗大小略有差异、已被无光之瞳彻底吮吸干聚变热能的**炭黑冷却死星**呈不对称三体引力互锁三角构图。球体通体呈哑光焦炭黑与火山灰黑，唯有深邃龟裂的冷却地壳裂纹中渗出微弱、垂死的暗猩红余烬微光，球体之间拉扯着几缕极其暗淡的死灰引力潮汐尘丝，整体冷峻死寂。
* **英文 Prompt**：
```text
Photorealistic dark astrophysics render of a tragic trinary dead-star system ("Dead-Star Necropolis") isolated on a pure pitch-black background (#000000), Interstellar and dark hard sci-fi realism. Three massive, completely burned-out stellar remnants arranged in an asymmetric chaotic gravitational triangle—each a colossal sphere of cooled matte charcoal-black crust and carbonized ash. Deep tectonic cooling fissures across their dark surfaces leak only faint, dying dark-crimson and dull-ember red glow from within, barely outlining their chilling spherical silhouettes against the void. Thin, ghostly filaments of dark ash-grey tidal debris stretch taut between the three dead bodies. No bright flare, no background stars, sub-zero cosmic funeral mood, centered composition occupying 75% of canvas, 8k, --ar 1:1
```

### 7. `star_blind_singularity_eye`｜盲目奇点紫黑色超级死星“无光之瞳”
* **归属星系**：盲目奇点（第 21 星系 — 沉渊星区绝对几何中心、外神“织梦者”物质锚点）
* **目标路径**：`assets/planets_and_stars/stars/star_blind_singularity_eye.png`｜**优先级**：`P0`
* **中文美术锚点**：**严禁画成普通炽热橘红黑洞或俗套大眼球！** 严格遵循设定：中央是绝对吸光、吞噬一切色彩的虚无漆黑事件视界（深空暗紫边缘极细引力透镜畸变环）；外围没有火焰吸积盘，而是缓慢流转、冰冷寂静的**惨白幽灵尘（`#CBD2D9`）与瘀暗深渊紫（`#5C2E91`）交织的细密同心虹膜尘环**，点缀极微弱的病态淡金（`#E6C875`）几何折射丝，正视时产生“一只冰冷宏大、永不眨眼的宇宙盲眼正在无声注视你”的终极敬畏与战栗感。
* **英文 Prompt**：
```text
Monumental photorealistic cosmic horror astrophysical render of "The Blind Singularity" ("The Lightless Eye"), centered on a pure pitch-black background (#000000), Interstellar Gargantua physics fused with Arrival icy non-human sublime terror. At the center gapes a perfectly circular, light-devouring abyssal-black event horizon encircled by a razor-thin gravitational lensing photon ring of bruised dark violet (#5C2E91). Surrounding it—with NO fiery orange accretion disk—spins a vast, eerily calm and silent concentric ring of pale ghost-white (#CBD2D9) and deep obsidian-violet cosmic dust with delicate radial gravitational striations and faint hair-thin threads of pale sickly gold (#E6C875), subtly suggesting a colossal, unblinking blind astronomical iris staring lifelessly out of the void. Outer dust fades cleanly into pure #000000 before frame borders. Zero background stars, zero fleshy textures, cold mathematical cosmic dread, 8k, --ar 1:1
```

---

## 第二部分：10 类典型行星/卫星星图球体与 2:1 等距柱状地表贴图

> **输出根目录**：
> - 球体预览贴图（星图直接显示）：`assets/planets_and_stars/planets/<asset_id>_sphere.png`（`1024x1024`，纯黑底，左上 45° 冷白主光，右下晨昏线自然入暗）
> - 2:1 等距柱状地表贴图（3D 行星旋转 Shader 用）：`assets/planets_and_stars/textures/<asset_id>_albedo.png`（`2048x1024`，无阴影平光 Albedo）

### 1. `planet_anvil_heavy_mining`｜铁砧重矿星（铁誓“铁砧-II” / 旧铸“锻砧-IX” / 黑礁“礁核-I”）
* **优先级**：`P0`｜**生态特征**：无/稀薄工业废气大气、高密度富铁黑灰岩壳、巨型阶梯露天矿坑、夜面分布着稀疏冰冷的琥珀色与猩红重工冶炼焊光。
* **PBR 材质指引**：`Roughness` 整体 `0.78~0.92`（哑光矿渣与铁岩），裸露金属矿脉与熔炉区 `Metallic = 0.55~0.75`；`Emissive` 仅在夜面矿坑底部与赤道轨道矿井口点亮微弱橙红 `#FF6B2B` 与琥珀 `#D99326` 工业光点。
* **球体预览 Prompt (`1024x1024`)**：
```text
Photorealistic orbital space render of a bleak heavy-mining iron planet ("Anvil-II") centered on a pure pitch-black background (#000000), style of Dune and EVE Online. Lit cleanly from the upper-left at 45 degrees by harsh cold sunlight, casting the lower-right third into crisp dark shadow. The scarred gunmetal-grey, oxidized dark-iron, and soot-black rocky crust is gouged with colossal terraced strip-mining craters, sprawling slag plains, and jagged tectonic trenches. Across the shadowed night hemisphere, clusters of tiny pinpoint amber and burnt-orange industrial foundry lights and smelter glows trace mining grids beneath a whisper-thin haze of dark industrial smog along the limb. Centered sphere occupying 74% of canvas, zero background stars, hyper-detailed geological textures, 8k, --ar 1:1
```
* **2:1 等距柱状地表贴图 Prompt (`2048x1024`)**：
```text
Seamless 2:1 equirectangular planetary surface albedo texture map of a barren heavy-mining iron world, flat unlit orthographic cylindrical projection, horizontally tileable. Surface composed of dark gunmetal basalt, oxidized iron-rust scree, deep stepped open-pit mining quarries, spiderwebs of dark industrial haul roads, and soot-stained mineral basins. No lighting, no shadows, no sphere distortion, no clouds, uniform high-frequency geological satellite-map detail suitable for 3D planetary sphere wrapping, 8k, --ar 2:1
```

### 2. `planet_silt_steppe_agri`｜素土荒原农业星（净烛星系“素土 Silt”）
* **优先级**：`P0`｜**生态特征**：全星区唯一勉强可露天呼吸的半干旱荒原农业星；苍灰褐二氧化硅沙原、干涸古河谷、暗灰绿色耐寒“灰芒冬麦”拼布梯田、防风铅石堤坝，外覆一层淡黄灰微霾稀薄大气与稀疏惨白条状高空云。
* **PBR 材质指引**：`Roughness = 0.82~0.95`（干涸沙土与麦田），稀少高纬咸水湖 `Roughness = 0.20`；大气层边缘散射呈冷淡灰黄 `#B8AE94`（严禁画成高饱和蔚蓝地球！）。
* **球体预览 Prompt (`1024x1024`)**：
```text
Photorealistic orbital photograph of "Silt", a harsh semi-arid frontier agricultural steppe planet centered on a pure pitch-black background (#000000), Interstellar and Dune grounded realism. Lit from upper-left 45 degrees. Vast windswept silica-grey, dusty ochre-brown, and muted pale-tan desert plains cut by dry ancient river canyons; nestled inside sheltered leeward valleys lie subtle patchwork mosaics of muted olive-grey and straw-gold winter-wheat terraces and faint dark-lead windbreak dams. Wrapped in a thin, melancholic pale dusty-ochre atmospheric limb haze with sparse, ragged streaks of cold thin white clouds. Tiny isolated warm sodium lights dot a lone equatorial spaceport in the shadow zone. No vibrant Earth-like blue oceans, centered 74% sphere, zero background stars, 8k, --ar 1:1
```
* **2:1 等距柱状地表贴图 Prompt (`2048x1024`)**：
```text
Seamless 2:1 equirectangular planetary surface albedo texture map of a harsh semi-arid steppe agricultural planet ("Silt"), flat unlit satellite topography, horizontally tileable. Dominated by dusty grey-ochre silica steppes, wind-scoured dry riverbeds, rocky badlands, and scattered geometric agricultural patches of muted sage-grey and dried straw-wheat farmland clustered in valley basins, with small pale salt flats and dark polar frost caps. Completely flat unlit albedo, no shadows, no clouds, no seams, 8k, --ar 2:1
```

### 3. `planet_frost_abyss_ocean`｜静水冰盖深海星“霜渊”（静水星系“Frost-Abyss”）
* **优先级**：`P0`｜**生态特征**：4 公里厚湛蓝高压冰壳封冻全球 28 公里深海；表面纵横交错如木卫二般宏伟的深蓝与铁灰构造冰裂缝；极地裂隙附近有极其微弱的冰蓝穹顶灯火；透过深邃透明冰脊深处，似乎隐约透出一丝难以辨认的古老几何暗影。
* **PBR 材质指引**：高压冰面 `Roughness = 0.25~0.45`（微镜面冷反射），冻结热液裂纹 `Roughness = 0.12` + 极微弱幽蓝自发光；`Normal` 高度突出千米级冰川挤压脊。
* **球体预览 Prompt (`1024x1024`)**：
```text
Photorealistic deep-space render of "Frost-Abyss", an oceanic ice-shelled exoplanet centered on a pure pitch-black background (#000000), Europa NASA Voyager imagery meets Interstellar cinematic scale. Illuminated from top-left 45 degrees by cold starlight. The entire globe is locked beneath a 4-kilometer-thick shell of fractured glacial steel-blue and stark bone-white high-pressure ice, crisscrossed by vast tectonic lineae, dark oceanic pressure ridges, and deep translucent navy-black crevasses hinting at an unfathomably deep liquid abyss beneath. Near the north polar rift glints a microscopic pinprick of cold white light from a ruined geothermal dome. Subtle icy frost-blue atmospheric limb glow, centered 74% sphere, zero background stars, 8k, --ar 1:1
```
* **2:1 等距柱状地表贴图 Prompt (`2048x1024`)**：
```text
Seamless 2:1 equirectangular planetary albedo texture map of a frozen oceanic ice-crust planet ("Frost-Abyss"), flat unlit Europa-style satellite surface projection, horizontally tileable. Endless expanse of fractured pale-glacial white and cold slate-blue ice sheets interlaced with intricate networks of dark abyssal-navy tectonic fissures, frozen pressure ridges, and faint sub-surface mineral teal staining along geothermal rifts. Flat unlit albedo, no directional shadows, no clouds, seamless horizontal edges, 8k, --ar 2:1
```

### 4. `planet_scorched_iris_lava`｜焦瞳熔岩星（红瞳星系“焦瞳”）
* **优先级**：`P1`｜**生态特征**：被濒死红巨星潮汐锁定炙烤成暗红黑曜石琉璃壳的熔岩荒星；向阳面龟裂出放射性暗红岩浆裂谷，宛如一只被烤焦干裂的巨型黑曜石虹膜。
* **PBR 材质指引**：黑曜石玻璃化冷却地表 `Roughness = 0.30~0.50` + 局部焦炭哑光 `0.88`；`Emissive` 强驱动暗红岩浆河 `#C9301C` 与极核心白热裂口 `#FF8C42`。
* **球体预览 Prompt (`1024x1024`)**：
```text
Photorealistic orbital space render of "Scorched Iris", a tidally locked volcanic obsidian-crust lava world centered on a pure pitch-black background (#000000), dark hard sci-fi realism. Lit from upper-left 45 degrees by harsh crimson-tinted light. Its baked planetary crust is fused into matte black basalt and fractured glossy volcanic obsidian glass, split open by vast branching magma rifts glowing dull blood-crimson and molten burnt-orange across both day and shadow hemispheres, subtly forming radiating stress cracks reminiscent of a scorched iris. A thin, choked volcanic ash-and-sulfur rim haze catches dark red backlight along the limb. Centered 74% sphere, zero background stars, ultra-detailed geological realism, 8k, --ar 1:1
```
* **2:1 等距柱状地表贴图 Prompt (`2048x1024`)**：
```text
Seamless 2:1 equirectangular planetary surface texture map of a tidally locked obsidian lava planet, flat unlit cylindrical projection, horizontally tileable. Expanses of cracked pitch-black volcanic glass, scorched dark-charcoal basalt plains, and extensive glowing dendritic networks of dark crimson and burnt-orange magma rivers pooling in fractured calderas. Flat unlit base color plus clear lava crack definition, no sphere curvature, no shadows, seamless horizontal wrap, 8k, --ar 2:1
```

### 5. `planet_cinder_calmsalt_belt`｜灰烬铅盐小行星核与盐晶环（灰烬星系 / 盐冢“白骨盐核 Cairn-III”）
* **优先级**：`P0`｜**生态特征**：全星区经济命脉“镇静铅盐”的母体天体——表面覆盖厚达百米、呈惨白/冷灰白金属盐霜晶簇的破碎矮行星，外围倾斜环绕着一圈由野生铅盐晶碎屑与细小金属矿渣组成的苍白微光小行星环。
* **PBR 材质指引**：铅盐晶壳呈微颗粒磨砂结晶反光（`Roughness = 0.42~0.65`，`Metallic = 0.25` 体现铅-铋-钡重金属复盐质感），环带需保留高透明层次以衬出细碎晶体闪光。
* **球体预览 Prompt (`1024x1024`)**：
```text
Photorealistic astronomical render of "Cairn-III", a fractured barren dwarf planet heavily encrusted in pale metallic Calm-Salt mineral deposits and encircled by a sharp tilted ring of salt-crystal asteroids, centered on a pure pitch-black background (#000000), EVE Online and Cassini probe realism. Lit from top-left 45 degrees. The heavily cratered charcoal-grey rocky body is half-buried beneath jagged crusts, vast white-grey polygonal salt flats, and sharp crystalline ridges of pale ash-white lead-bismuth mineral frost. A razor-thin dusty silver-white ring of crystalline mineral rubble and dark metallic debris sweeps diagonally around the globe, casting a crisp shadow across the planet's equator. Entire ring system stays cleanly inside frame bounds, zero background stars, 8k, --ar 1:1
```
* **2:1 等距柱状地表贴图 Prompt (`2048x1024`)**：
```text
Seamless 2:1 equirectangular planetary albedo texture map of a metallic salt-crusted dwarf planet ("Calm-Salt World"), flat unlit satellite topography, horizontally tileable. Deep slate-grey impact craters and exposed dark-iron bedrock heavily overlaid with vast chalk-white and ash-silver crystalline lead-salt deposits, polygonal salt-crust veins, and fractured white mineral canyon seams. Completely flat unlit albedo, no shadows, no sphere curve, seamless tiling, 8k, --ar 2:1
```

### 6. `planet_rime_gravel_moon`｜霜砾冰月（锈带星系“霜砾冰月 Rime-Gravel Moon”）
* **优先级**：`P1`｜**生态特征**：锈带边疆死寂冰冷的灰白岩石-水冰混合小卫星（老副官格雷亡妻穿梭机失事地），陨坑密布、冻结着灰褐色干冰砾与微弱苍白霜层，极其荒凉寂寞。
* **PBR 材质指引**：高哑光月球风化层与脏污碎冰（`Roughness = 0.85~0.96`，`Metallic = 0.0`），局部新撞击坑放射出微亮灰白冻冰辐射纹。
* **球体预览 Prompt (`1024x1024`)**：
```text
Photorealistic NASA lunar-probe style space render of "Rime-Gravel Moon", a dead, desolate ice-and-gravel airless moon centered on a pure pitch-black background (#000000). Starkly lit from upper-left 45 degrees with razor-sharp terminator shadow and zero atmospheric haze. The ancient, heavily pockmarked ash-grey regolith surface is dusted with dirty pale frost, fractured frozen gravel plains, deep overlapping meteorite craters, and faint pale ejecta rays radiating from sharp fresh impacts. Profound airless vacuum coldness and loneliness, centered 70% sphere, zero background stars, hyper-realistic crater micro-relief, 8k, --ar 1:1
```
* **2:1 等距柱状地表贴图 Prompt (`2048x1024`)**：
```text
Seamless 2:1 equirectangular albedo texture map of an airless dead ice-and-gravel moon, flat unlit lunar reconnaissance satellite map, horizontally tileable. Densely covered in multi-scale overlapping meteorite craters, ash-grey dusty regolith, patches of dirty pale-blue water-ice rime, rocky rubble basins, and crisp pale ejecta streaks. Flat unlit albedo, zero shadows, zero atmospheric haze, horizontally seamless, 8k, --ar 2:1
```

### 7. `planet_axis_scorched_capital`｜枢轴焦化旧都星（旧枢星系“枢轴星 Axis-Prime”）
* **优先级**：`P0`｜**生态特征**：原初帝国总督行星废墟——`S.C. 4` 年内战被失控轨道炮轰毁生态圈，昔日繁华大陆化作灰白辐射荒漠与半径数百公里的玻璃化焦黑轰击巨坑，仍可隐约辨认干涸海床与巨型网格状帝国旧都死寂废墟轮廓。
* **PBR 材质指引**：焦化核玻璃弹坑区域呈异常平滑反光（`Roughness = 0.28`），辐射灰漠 `Roughness = 0.90`；夜面绝对死寂，仅有极微弱零星几处辐射尘灰发光或地底非法打捞队营火点。
* **球体预览 Prompt (`1024x1024`)**：
```text
Photorealistic orbital photograph of "Axis-Prime", a dead orbital-bombarded former Imperial capital planet centered on a pure pitch-black background (#000000), gritty Warhammer 40k realism meets Dune desolation. Lit from top-left 45 degrees. Vast ash-white irradiated deserts and dried dead ocean basins are scarred by colossal circular glassed-black orbital bombardment craters hundreds of kilometers wide. Faint geometric grid remnants of dead megacity foundations and ruined continental super-highways lie half-buried beneath pale radioactive ash drifts. Wrapped in a thin, toxic pale-grey dust-choked atmosphere with sluggish ash storms and dead silence on the dark night side. Centered 74% sphere, zero background stars, tragic historical ruin, 8k, --ar 1:1
```
* **2:1 等距柱状地表贴图 Prompt (`2048x1024`)**：
```text
Seamless 2:1 equirectangular planetary albedo texture map of a dead orbital-bombarded ruined ecumenopolis world ("Axis-Prime"), flat unlit satellite topography, horizontally tileable. Ash-white radioactive dust deserts, desiccated pale-grey seabed plains, massive blackened vitrified nuclear-impact craters, and faint ruined orthogonal megacity street grids half-swallowed by blowing pale ash. Flat unlit albedo, no shadows, no clouds, seamless horizontal edges, 8k, --ar 2:1
```

### 8. `planet_twinlock_compressed_core`｜双子锁重元素核残片（双子锁星系）
* **优先级**：`P2`｜**生态特征**：外幔被黑洞与中子星潮汐彻底撕剥后残留的超高密度重金属裸核，呈现扭曲非完美球体（略带潮汐拉长），表面布满蓝紫 X 射线炙烤的金属结晶切面与剧烈熔融裂纹。
* **PBR 材质指引**：高金属度（`Metallic = 0.80~0.95`，`Roughness = 0.35~0.55`），潮汐应力断裂沟槽含冷电蓝/紫白高温微发光。
* **球体预览 Prompt (`1024x1024`)**：
```text
Photorealistic extreme-astrophysics render of a stripped, super-dense metallic planetary core remnant deformed by binary black-hole tidal forces, centered on a pure pitch-black background (#000000). Harshly lit from top-left 45 degrees by cold blue-violet X-ray radiation. A slightly tidally elongated, jagged sphere of raw exposed nickel-iron alloy, fractured heavy-element metallic plates, and glowing superheated deep blue-violet tidal stress trenches cutting through mirror-scarred dark tungsten crust. Thin wisps of ionized metal vapor trail faintly inside the frame boundary. Centered 68% scale, zero background stars, austere lethal hard sci-fi realism, 8k, --ar 1:1
```
* **2:1 等距柱状地表贴图 Prompt (`2048x1024`)**：
```text
Seamless 2:1 equirectangular albedo texture map of a stripped exposed heavy-metal planetary core, flat unlit surface map, horizontally tileable. Fractured gunmetal titanium-iron crystalline plates, sheared heavy-metal tectonic slabs, scorched dark tungsten plains, and thin branching fissures glowing faint cold electric-violet and pale blue-white from extreme tidal heating. Flat unlit albedo, no shadows, horizontally seamless, 8k, --ar 2:1
```

### 9. `planet_chime_anvil_cracked`｜钟砧龟裂铅锡荒星（断钟星系“钟砧”）
* **优先级**：`P2`｜**生态特征**：受造父变星 11.4 天剧烈明暗冷热循环反复拉扯烤裂的铅锡金属荒星，地表布满深邃笔直、泛着氧化铅灰与暗黄铜光泽的热胀冷缩巨型峡谷裂纹。
* **PBR 材质指引**：氧化铅锡岩壳 `Metallic = 0.40~0.60`，`Roughness = 0.60~0.80`，无大气、极强硬朗几何折痕阴影。
* **球体预览 Prompt (`1024x1024`)**：
```text
Photorealistic deep-space render of "Chime-Anvil", an airless lead-and-tin metallic barren planet shattered by extreme thermal-expansion cycles, centered on a pure pitch-black background (#000000). Illuminated from upper-left 45 degrees by stark cold pale-gold variable-star light. Its oxidized dull-lead grey and weathered dark-bronze metallic crust is crisscrossed by razor-deep, straight thermal fracture canyons and jagged angular rift plateaus reminiscent of cracked cast metal. Completely devoid of atmosphere, water, or life, stark brutal geological contrast, centered 72% sphere, zero background stars, 8k, --ar 1:1
```
* **2:1 等距柱状地表贴图 Prompt (`2048x1024`)**：
```text
Seamless 2:1 equirectangular albedo texture map of a thermally cracked lead-and-tin metallic barren planet, flat unlit satellite map, horizontally tileable. Weathered oxidized lead-grey crust mottled with dull tarnished-bronze mineral plains, shattered by sharp interlocking webs of deep dark thermal fracture canyons and metallic scree valleys. Flat unlit albedo, no shadows, horizontally tileable, 8k, --ar 2:1
```

### 10. `planet_threshold_terran_dawn`｜曙光新世界蓝海行星（第 22 隐藏星域“曙光前哨” — 结局 B 专属）
* **优先级**：`P1`｜**生态特征**：破壁普罗米修斯结局冲出星门后重逢的真正生机世界！通透真实的深蔚蓝全球海洋、温润铁绿与暖赭色原生大陆、真实饱满的洁白气旋云系与柔和晴蓝瑞利散射大气光弧——作为全游戏唯一拥有真正“蓝天与大海”的天体，必须以克制、真实如阿波罗/ISS 轨道实拍的电影级自然美直击泪点。
* **PBR 材质指引**：液态海洋 `Roughness = 0.15~0.22`（带温和太阳镜面反光），大陆植被 `Roughness = 0.85`，独立云层 Alpha 叠层 + 晴朗蔚蓝 `#4DA6FF` 大气边缘散射。
* **球体预览 Prompt (`1024x1024`)**：
```text
Breathtaking photorealistic ISS orbital photography render of a pristine, untamed terrestrial ocean world ("Threshold Dawn") centered on a pure pitch-black background (#000000), Apollo Blue Marble meets Interstellar cinematic realism. Lit warmly and clearly from upper-left 45 degrees by a vibrant young sun. Deep sapphire liquid oceans shimmer beneath authentic swirling white atmospheric cloud systems, framing rugged emerald-forest and warm-terracotta virgin continents with snow-capped mountain chains and zero artificial city lights on the dark night side. Wrapped in a luminous, crystal-clear sky-blue Rayleigh scattering atmospheric halo along the crisp limb. Profound emotional beauty and rebirth after centuries of dark iron cages, centered 74% sphere, zero background stars, 8k, --ar 1:1
```
* **2:1 等距柱状地表贴图 Prompt (`2048x1024`)**：
```text
Seamless 2:1 equirectangular planetary albedo texture map of an untouched Earth-like terrestrial ocean planet ("Threshold Dawn"), flat unlit NASA Blue Marble style satellite map, horizontally tileable. Deep realistic sapphire oceans with turquoise coastal continental shelves, natural virgin landmasses featuring deep temperate forest greens, realistic highland rock greys, arid warm-ochre interior basins, and crisp white polar ice caps. Completely cloud-free flat unlit albedo, no shadows, no city lights, horizontally seamless, 8k, --ar 2:1
```

---

## 第三部分：19 座核心空间站与宇宙巨构资产（全配齐双视角：俯视星图贴图 + 16:9 进港远景 CG）

> **完整性说明**：本节 100% 覆盖总指令清单中的全部 **19 座**核心空间站与宇宙巨构（含 18 座各星环空间站/标志巨构 + 终极封印核心“盲目观测站”）。每座资产严格输出：
> - **A. 俯视星图贴图（`assets/sprites/stations/<asset_id>_topdown.png`）**：目标 `512x512`（源图 `1024x1024` 缩采样），严格 90° 正交垂直俯视 + 左上 45° 冷白光 + `#000000` 纯黑底；
> - **B. 进港停泊 16:9 震撼远景 CG（`assets/illustrations/stations/<asset_id>_vista.png`）**：`1920x1080` 电影宽银幕，极强尺度感，底部预留 `15%` 暗区供港口 UI 按钮悬浮。

---

### 1. `station_anchor_scrap`｜沉锚废港（锈带星系 · 自由拾荒边疆）
* **所属派系与材质**：自由航商边缘 / 拾荒工会；氧化赭铜 `#7C5A3C`、剥落商业涂装、焊疤补丁、廉价钠灯暖黄 `#F2C14E`。
* **核心构型**：三艘报废重型民用旧船强行焊接拼接而成的非对称废料站——中央核心**“巨鲸号”矿船**（主干船坞与对接臂）、左翼**“运盐工号”**（三层鸽子笼宿舍与漏气阀酒馆）、右翼**“老骡号”**（拆解厂与焊枪工坊），四周挂满杂乱集装箱、外露冷却管道与油污对接爪。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "Anchor-Scrap Outpost", a ramshackle deep-space scrapyard station welded together from three salvaged derelict industrial ships, isolated on a pure pitch-black background (#000000), Starsector and EVE Online photorealistic hard sci-fi sprite style. Centered asymmetrical silhouette: a massive rusted boxy ore-hauler hull in the middle with skeletal repair drydock gantries extending forward, flanked on the left by a bolted-on tanker hull studded with tiny cluttered habitat pods, and on the right by a stripped breaker-barge hull covered in salvage cranes and mismatched ochre-brown and faded-gold cargo containers. Unified 45-degree directional cold white lighting from upper-left with subtle cool-blue rim bounce on lower-right, tiny warm yellow sodium docking lamps (#F2C14E) and faint orange welding sparks nestled inside the hull. Zero perspective tilt, zero background stars, crisp dark steel and weathered paint details, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Cinematic photorealistic dark hard sci-fi docking vista of "Anchor-Scrap Outpost", aesthetic of The Expanse, Alien (1979), and EVE Online. Floating amidst a sprawling graveyard of derelict ship hulls and rusted scrap debris backlit by a dim dying dark-orange red dwarf star stands a colossal makeshift frontier spaceport cobbled together from three massive welded-together derelict freighters ("Whale", "Salt-Hauler", and "Old Mule"). External hydraulic docking arms drip frozen vapor, mismatched cargo containers cling like barnacles to patched ochre-brown steel plating, and harsh flickering warm sodium floodlights (#F2C14E) pierce drifting ice dust around grimy docking bays where a battered player frigate slowly approaches on maneuvering thrusters. Tiny welding arcs flare in the skeletal drydock. Gritty lived-in working-class desperation, authentic scratched steel and oil-stained metal, lower 15% of frame shaded dark for UI overlay, 35mm anamorphic lens, 8k, --ar 16:9
```

---

### 2. `station_pendulum`｜钟摆站（回声星系 · 回声研究院总部）
* **所属派系与材质**：回声研究院；氧化银灰 `#8C949E`、仪器黄铜 `#A38A5C`、光学透镜玻璃、仪表面板冰蓝 `#78B7D0` 与暖白书房微光。
* **核心构型**：围绕一条巨大垂直配重主轴缓缓摆动的精密天文钟与同心陀螺仪巨构——上方为核心环“天文与星图院”、中环“铅箔疗养区与客座港”、底部为高重力 `1.15G` 弧形配重摆锤“抄录员宿舍与盲环听诊室”。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "Pendulum Station", an intricate orbital astronomical research station of the Echo Institute, isolated on a pure pitch-black background (#000000), photorealistic hard sci-fi sprite aesthetic. Symmetrical precision mechanical architecture composed of three concentric interlocking titanium-silver (#8C949E) and oxidized instrument-brass (#A38A5C) gyroscopic habitat rings suspended around a central precision optical observatory hub, with long delicate articulated radio-telescope sensor booms and symmetrical docking piers projecting cleanly outward. Unified upper-left 45-degree cold white lighting casting crisp micro-shadows across brass ribs and matte lead-foil roof plating, dotted with pinpoint ice-blue (#78B7D0) sensor strips and tiny warm library window lights. Zero perspective distortion, no background stars, hyper-detailed astronomical clockwork realism, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Cinematic photorealistic hard sci-fi spaceport vista of "Pendulum Station" in the Echo System, style of Interstellar, Dune, and Arrival. Seen in awe-inspiring three-quarter profile, the monumental orbital research station is built as a colossal vertical astronomical counterweight pendulum and interlocking titanium-and-oxidized-brass gyroscope ring assembly slowly oscillating in deep space—an upper glass-domed Orrery observatory ring, a sterile lead-foil mid-ring diplomatic pier, and a massive heavy-gravity pendulum counterweight pod suspended below along a central lattice spine. Thousands of pinpoint warm paper-library lights and crisp ice-blue optical telemetry beams illuminate its intricate metallic trusses. In the hazy deep background looms the dark, lifeless silhouette of Blind Ring Zero silhouetted against a pale decaying yellow-white star. Tiny scholarly shuttles approach the docking ring. Lower 15% dark shadow space, 35mm cinema lens, 8k, --ar 16:9
```

---

### 3. `mega_blind_ring_zero`｜零号盲环（回声星系 · 18 公里原初休眠星门）
* **所属派系与材质**：原初帝国古巨构；深沉哑光漆黑复合合金、暗淡氧化银灰几何篆纹、彻底断电死寂无光。
* **核心构型**：直径高达 **18 公里**的巨型完美环形星门。环体厚重肃穆，布满已熄灭的星门相位导流翼片与两百年微陨石撞痕，中央是一片令人压抑的绝对虚空（注：常态为彻底熄灭死环，撕裂态见文档 05 `ill_m3_01`）。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "Blind Ring Zero", an ancient dead 18-kilometer circular star-gate megastructure, isolated on a pure pitch-black background (#000000), EVE Online and Homeworld 3 photorealistic asset style. A monumental, flawlessly symmetrical dark charcoal-titanium ring with segmented armored structural pylons, dormant inward-pointing phase-emitter fins, and weathered ancient Imperial hull paneling scarred by two centuries of micrometeorite impacts. Completely powered down and lifeless—zero active portal glow, only faint cold metallic highlights along the upper-left bevels under unified 45-degree top-left directional light, with a totally empty pitch-black void inside the center aperture. No stars, no tilt, immense megastructure micro-detail, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Monumental cinematic photorealistic hard sci-fi megastructure vista of "Blind Ring Zero", visual benchmark of Interstellar, Dune, and Homeworld 3. Looming across the cold vacuum hangs an 18-kilometer-wide ancient ring-shaped star gate forged of pitch-black weathered megastructure alloys and monumental ribbed buttresses, completely dead, dark, and silent after two centuries of abandonment. Its massive hollow interior frames only a pale, dying yellow-white star and wisps of cold grey cosmic dust, turning the gate into an empty wedding band of a vanished empire. Minuscule white research probes and tiny red navigation hazard buoys drift near its towering outer rim to establish staggering astronomical scale. Stark, cold volumetric rim lighting, haunting melancholy silence, dark shaded bottom 15% foreground, 35mm anamorphic cinema still, 8k, --ar 16:9
```

---

### 4. `station_bastion_prime_beacon01`｜铸铁堡与一号灯塔“宙斯盾”（铁誓星系 · 铁幕统合局首都）
* **所属派系与材质**：铁幕统合局；粗轧炮铜铁灰 `#3A3F44`、褪色帝国暗红 `#7A2828` 条纹、盲视缝琥珀微光 `#D99326`、一号灯塔炽烈刺眼冷白光柱。
* **核心构型**：四座直径 8 公里厚装甲八角筒垂直叠压而成的野兽派太空兵营要塞（顶层律令穹顶、中层铁砧工坊、下层焊渣棚户与散热巨鳍），近旁耸立着宏伟的钢铁方尖碑式**一号认知灯塔“宙斯盾”**，向外投射刺眼冰冷的白光稳态光束。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "Bastion Prime", the brutalist orbital fortress capital of the Iron Directorate, isolated on a pure pitch-black background (#000000), photorealistic hard sci-fi strategy sprite. Monumental heavily armored octagonal steel superstructure built of riveted matte gunmetal-grey (#3A3F44) composite lead-iron slabs, radial heavy armored docking piers, massive recessed defensive gun-battery platforms, thick industrial heat-radiator fins, and weathered dark crimson-red (#7A2828) imperial identification stripes. Completely windowless fortress aesthetic with only thin recessed amber slit lights (#D99326) and a stark cold-white central cognitive beacon emitter core at the apex. Strict top-down 90-degree angle, unified upper-left 45-degree cold directional lighting, no stars, immense armored scale, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Oppressive monumental cinematic photorealistic brutalist sci-fi orbital vista of "Bastion Prime" and "Cognitive Beacon-01 (Aegis)", visual aesthetic of Dune, Warhammer 40k gritty realism, and The Expanse. Rising above the dark horizon of a scarred mining planet stands an immense fortress megastructure built from four colossal 8-kilometer armored octagonal gunmetal-steel cylinders stacked vertically—windowless, heavily riveted, patched with welded armor plates, streaked with faded dark crimson stripes (#7A2828) and glowing industrial slag-vent fins. Flanking the fortress towers the monolithic steel lighthouse spire of Beacon-01, projecting a blinding, razor-stark cold-white stabilizing light beam out into pitch-black deep space like a totalitarian searchlight holding back the abyss. Boxy, heavily armored iron patrol warships patrol the icy approach lanes with harsh white searchlights as a lone freighter lines up for quarantine inspection. Dark bottom 15% space, 8k, --ar 16:9
```

---

### 5. `station_vault_of_silence`｜缄默塔（铁誓星系 · 铸铁堡阴暗面绝密档案刑狱）
* **所属派系与材质**：铁幕统合局稽查署；冷黑铸铁与厚铅板、粗重装甲磁轨吊缆、几乎全黑仅留极少暗红检疫警戒灯。
* **核心构型**：依靠数根巨型装甲磁轨钢缆倒悬在铸铁堡背阳面暗影深处的**完全无窗八角形铅铁高塔**，塔底设有通向恒星方向的废料焚毁弹射口与废弃制冷排污管道。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "The Vault of Silence", a grim windowless octagonal iron archive-prison tower of the Iron Directorate, isolated on a pure pitch-black background (#000000), dark hard sci-fi realism. Compact, forbiddingly dense brutalist dark-iron octagon reinforced with thick vertical buttress ribs, heavy bolted solid-lead radiation shielding plates, four heavy external magnetic-rail mooring clamps extending symmetrically, and an armored recessed docking airlock with faint blood-crimson security warning lights (#7A2828). Unified 45-degree upper-left cold white lighting highlighting stark hard steel edges against deep matte charcoal-iron shadows. Zero windows, zero bright glow, zero background stars, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Chilling cinematic photorealistic brutalist dark sci-fi vista of "The Vault of Silence", aesthetic of Blade Runner 2049, Dune, and Alien. Suspended upside-down beneath the pitch-black shadowed underbelly of Bastion Prime hangs a terrifying, completely windowless octagonal tower of riveted dark gunmetal iron and massive solid-lead blast slabs, tethered only by colossal armored magnetic rail cables stretching up into the dark metallic overhang above. Cold white cryo-vapor vents silently from rusted side exhaust ducts while tiny stark crimson quarantine lights blink along a solitary armored shuttle dock at its base. In the dark lower distance, a tiny blackened stealth scout ship drifts silently with engines off in the shadow of an iron structural pylon. Oppressive claustrophobic authoritarian dread, bottom 15% deep shadow, 35mm cinema photography, 8k, --ar 16:9
```

---

### 6. `station_cinder_iv`｜灰烬四号矿港（灰烬星系 · 自由航商镇静铅盐核心矿港）
* **所属派系与材质**：自由航商行会；暗灰岩体、工业赭铜 `#7C5A3C`、灰白铅盐粉尘霜层、廉价钠灯暖黄 `#F2C14E` 与提炼厂警示暗橙 `#D95D39`。
* **核心构型**：挖空一颗直径 **14 公里**富铅盐小行星建成的洋葱状旋转矿港——岩石外壳焊满数万只废弃集装箱堆叠成的 B 区贫民蜂巢、粗大浮选烟道与矿石传输桥，中心旋转轴心敞开着灯火通明、充满尘雾的巨型货运泊口与镀金交易所核心。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "Cinder-IV Mining Hub", a massive hollowed-out 14-kilometer Calm-Salt asteroid spaceport of the Gilded Syndicate, isolated on a pure pitch-black background (#000000), Starsector and EVE Online photorealistic sprite. Jagged irregular dark-grey and pale-salt-frosted asteroid rock body heavily encased in industrial steel scaffolding, sprawling clusters of welded ochre-brown shipping-container habitat hives clinging to its crust, protruding ore-smelter exhaust spires, and a large brightly lit central rotational docking aperture glowing warm sodium-amber (#F2C14E) and warning-orange (#D95D39). Unified 45-degree upper-left directional cold light revealing craggy rock relief and dense industrial metal clutter. Zero stars, zero perspective tilt, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Gritty cinematic photorealistic industrial sci-fi vista of "Cinder-IV Mining Hub", visual style of The Expanse, Outland, and Blade Runner 2049. A colossal 14-kilometer craggy asteroid veined with chalk-white Calm-Salt mineral seams looms against a dim burning dark-orange star and swirling pale mineral dust. Bolted directly onto the asteroid's fractured rock face are towering industrial ore-crusher trusses, smoking smelter exhaust vents, and sprawling vertical slums made of thousands of stacked rusted cargo containers (Sector-B) lit by cheap flickering amber sodium lamps (#F2C14E) and harsh industrial warning beacons (#D95D39). At the asteroid's hollowed rotational axis yawns a massive armored docking maw clogged with dusty ore barges, tugs, and commercial freighters queuing in dense clouds of drifting grey lead-salt dust. Lower 15% dark vignette, hyper-detailed weathered steel and rock, 8k, --ar 16:9
```

---

### 7. `station_blind_corner`｜盲角黑市悬棺泊位（灰烬星系暗面 · 黑市之王霍勒斯据点）
* **所属派系与材质**：自由航商暗线 / 黑市；暗赭旧钢、结霜漆黑船体、几乎全暗的隐蔽低调暗红/昏黄引导灯。
* **核心构型**：深藏在废矿小行星带背阳阴影死角里的走私巢穴——由**三艘打捞来的旧帝国冰川拖船**斜向互锁拼接成幽暗的“悬棺式”隐藏泊位群，毫无官方航标，唯有暗门缝隙泄出几缕压抑暖光。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "The Blind Corner", a clandestine black-market shadow anchorage hidden in asteroid darkness, isolated on a pure pitch-black background (#000000), photorealistic dark hard sci-fi sprite. Three battered, angular old-Imperial ice-tug hulls lashed and welded asymmetrically around a jagged dark rock shard to form recessed coffin-like hidden docking berths shrouded in radar-absorbing netting and matte soot-darkened steel plating. Very minimal lighting—only tiny shielded warm-amber slit lights (#F2C14E) tucked deep inside sheltered docking crevices. Unified 45-degree top-left dim cold lighting emphasizing stealthy weathered surfaces. No stars, no tilt, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Atmospheric cinematic photorealistic dark sci-fi smuggling vista of "The Blind Corner", aesthetic of The Expanse and Alien. Tucked deep inside the pitch-black umbral shadow behind towering jagged asteroid cliffs floats an illicit black-market anchorage built from three gutted antique Imperial ice-tug vessels welded into jagged coffin-like shadow berths draped in torn dark radar-baffle tarps and heavy mooring chains. All exterior beacons are dead; only dim, shielded warm-amber doorway spills and faint blue welding flickers inside concealed maintenance bays betray human presence. A lone unlit smuggler corvette glides silently on cold-gas thrusters toward a shadowed berth beneath overhanging ice-crusted rock. Clandestine noir tension, hyper-realistic frozen metal and rock shadow, dark lower 15% border, 8k, --ar 16:9
```

---

### 8. `station_candlekeep_bells`｜长明修道院与轨道铜钟（净烛星系 · 守灯修会教区中枢）
* **所属派系与材质**：守灯修会；氧化粗铅灰 `#55585C`、风化实心黄铜 `#9C7B42`、暖琥珀烛火钠灯 `#E89F38`、零高科技能量盾。
* **核心构型**：笨重、庄严如宇宙苦修大教堂的厚重铅盾堡垒修道院，中央及外围由粗重钢索悬吊着数座长达数百米、刻满祈祷纹与声学槽的**实心氧化黄铜共振巨钟**与巨大散热焚香排口。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "Candlekeep Orbital", the austere monastic space-cathedral station of the Order of the Wick, isolated on a pure pitch-black background (#000000), photorealistic gritty sci-fi sprite. Cruciform heavy-industrial monastic fortress clad in thick overlapping riveted matte lead-grey radiation plates (#55585C) and heavy riveted steel trusses, anchored symmetrically by four colossal open-frame orbital belfry rings each cradling a massive weathered solid-brass resonance bell (#9C7B42). Warm amber candle-like sodium lamps (#E89F38) glow softly along recessed cloister walkways and heavy docking airlocks. Zero energy shields, zero sleek sci-fi curves, unified upper-left 45-degree cold lighting, no stars, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Solemn cinematic photorealistic gothic-industrial sci-fi vista of "Candlekeep Orbital" and its giant orbital brass bells above the dusty steppe planet Silt, aesthetic of Dune, Warhammer 40k grounded ascetic realism, and Tarkovsky grandeur. Floating in low orbit hangs a hulking, deeply austere monastic megastructure built from thick riveted raw lead shielding slabs (#55585C), heavy industrial cathedral arches, and colossal tarnished solid-brass resonance bells (#9C7B42) hundreds of meters tall suspended within stark external iron belfry frames. Subtle vapor plumes vent from huge resin-and-lead-salt thermal furnaces, while warm, steady amber lantern-like hull lamps (#E89F38) cast comforting golden pools across weathered lead armor. Blunt, heavily lead-plated pilgrim freighters approach slowly beneath the giant silent bronze bells. Deep reverent stoicism against cold space, dark bottom 15% zone, 35mm cinema still, 8k, --ar 16:9
```

---

### 9. `station_specular_hub`｜明镜站（明镜星系 · 三曜财团总部与金融核心）
* **所属派系与材质**：三曜财团；无菌珍珠白纳米陶瓷 `#E4E8EC`、镜面抛光暗钛/黑曜石玻璃 `#20242A`、电青能量光带 `#5CE6FF`（**严禁生锈铆钉与传统炮塔！**）。
* **核心构型**：宛如一把悬在刺眼冷白恒星前的洁白无尘手术刀——流线无缝的三螺旋巅峰玻璃宫殿“董事云廊”、中环折射冷青光瀑的“白昼棱镜大厅”、外围长达数万公里的极简纯白太阳能采集翼环，以及环绕四周精准编队的白色自动安保无人机群。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "Specular Hub", the ultra-sleek corporate headquarters orbital station of Tri-Helix Corp, isolated on a pure pitch-black background (#000000), EVE Online Caldari/Amarr luxury meets Apple-industrial high-tech photorealism. Razor-sharp, perfectly symmetrical tri-helix crescent architecture sculpted from seamless sterile pearl-white ceramic composite armor (#E4E8EC) and mirror-polished obsidian-black glass panels (#20242A), encircled by thin razor-straight white solar collector rings and crisp glowing electric-cyan (#5CE6FF) holographic docking rings and faint hexagonal energy shield contours. Zero rust, zero rivets, zero external gun turrets. Unified upper-left 45-degree cold lighting producing crisp specular ceramic sheen, zero background stars, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Clinical breathtaking cinematic photorealistic high-tech sci-fi vista of "Specular Hub", visual aesthetic of Blade Runner 2049, Oblivion, and EVE Online. Suspended like a pristine white surgical scalpel before a blinding cold-white A-type star and an immense gleaming white orbital solar-collector ring stretches Tri-Helix Corp's corporate citadel—a towering seamless sculpture of sterile pearl-white ceramic curves (#E4E8EC) and mirror-dark obsidian glass (#20242A). Through its central 300-meter transparent vacuum atrium ("Helios Prism"), harsh starlight refracts into crisp cyan energy cascades (#5CE6FF). Disciplined geometric formations of sleek pure-white autonomous drones patrol flawless docking aprons while sleek corporate shuttles glide in without a speck of grime; far underneath in shadow lurks a stark, unlit dark cooling plinth. Cold sterile corporate power, dark lower 15% foreground shadow, 35mm anamorphic photography, 8k, --ar 16:9
```

---

### 10. `station_broken_span`｜【重点精写】旧枢·断桥港四层垂直巨城（旧枢星系 · 三方共管大都会）
* **所属派系与材质**：三方共管混融大都会（星际九龙城寨 × 战时柏林 × 华尔街）；两颗引力锚定小行星（东锚星、西锚星）之间的原初帝国钛合金双层拱形断桥残骸 + 顶部洁白三联白金透明廊桥 + 中部悬挂的 12 艘报废散货船 + 底部藤壶般密布的锈骨集装箱棚户区与暖黄/红/青三色交织万家灯火 + 最底层幽蓝荧光黑菌废热暗管。
* **核心构型**：长达 **32 公里**的“星枢长桥”中央 4 公里被反物质鱼雷轰断，随后一百五十年人类用白金廊桥、巨蟒般承重钢缆、退役巨轮、充气压力通道和数百万集装箱，硬生生把断裂的两截残桥与下方 6 公里真空深渊垂直吊挂缝合成震撼全星区的四层巨城！
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "Broken-Span Megaport", a colossal 32-kilometer vertical megacity spanning two rock asteroids, isolated on a pure pitch-black background (#000000), photorealistic hard sci-fi megastructure sprite. Spanning horizontally between two craggy dark anchor asteroids on left and right stretch the twin shattered halves of a monumental ancient Imperial titanium twin-arch orbital bridge; the blasted 4-kilometer gap at the exact center is stitched back together by a thin gleaming pearl-white sky-bridge on top flanked by twelve massive salvaged bulk-freighter hulls lashed sideways by thick steel cables and densely encrusted with sprawling barnacle-like clusters of tin-slum shipping containers. Intricate color-coded lighting micro-clusters: clean white-cyan corporate lights on the west span, stern crimson-amber Iron Directorate lights on the east span, and dense warm golden-amber bazaar lights swarming across the tangled center span. Unified upper-left 45-degree cold lighting, zero stars, zero tilt, staggering megacity density, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Iconic awe-inspiring cinematic photorealistic sci-fi megacity panorama of "Broken-Span Megaport" (Old-Hinge System), visual fusion of Kowloon Walled City in space, Blade Runner 2049, Dune, and EVE Online. Bridging two massive gravity-locked dark rock asteroids across a 32-kilometer void stretches the colossal broken Imperial orbital bridge—its central 4-kilometer main arch blasted apart two centuries ago, leaving twisted titanium girders facing each other across deep space, yet miraculously stitched across a 6-kilometer vertical abyss into a four-tiered suspended megacity. At the top tier gleams the sterile pearl-white and glass Tri-Parity Skybridge flanked by imposing dark-iron East Embassy towers and sleek white West Bank spires. Directly beneath hangs the bustling Cable-Bazaar made of twelve colossal retired bulk freighters suspended sideways on python-thick steel cables. Clinging underneath like a staggering multi-kilometer hive of steel barnacles sprawl the dense Rib-Slums of millions of welded shipping containers, glowing with a shimmering lava-river of millions of tiny warm amber, dirty sodium-gold, and faint neon lights, dripping condensed ice plumes down into the pitch-black Sump exhaust conduits at the very bottom. Hundreds of tiny cargo tugs and merchant liners stream through congested approach lanes backlit by an aging golden-orange star and the scorched grey horizon of Axis-Prime far below. Bottom 15% deep shadowed void for UI menu, breathtaking human scale and lived-in grandeur, 35mm cinema still, 8k, --ar 16:9
```

---

### 11. `station_relay_k19`｜K-19 孤站（黑礁星域 · 废弃原初中继站与三曜寄生模块）
* **所属派系与材质**：原初帝国残破重工灰钢 + 三曜财团强行焊上的刺眼珍珠白纳米陶瓷新模块（形成强烈的“寄生违和感”）。
* **核心构型**：半边沐浴在黑礁蓝白矮星冷光下的细长旧帝国深空放大塔（天线阵折断、外壳布满陨石坑与焦痕），另一侧却突兀地寄生着一套光滑无尘、散发冰冷电青微光的三曜加密服务器扩展舱。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "Relay Station K-19", a derelict ancient Imperial deep-space communications array partially hijacked by modern Tri-Helix corporate modules, isolated on a pure pitch-black background (#000000), photorealistic hard sci-fi sprite. Asymmetric skeletal cross-shaped station: weathered dark gunmetal-grey old-Imperial truss tower with broken parabolic dish antennas and scorched dead solar ribs on one half, starkly grafted on the opposite side with sleek, brand-new seamless pearl-white ceramic Tri-Helix server pods emitting cold electric-cyan (#5CE6FF) data-bus lines and faint sparking red emergency lights at the fractured seam. Unified 45-degree top-left directional light, zero stars, zero tilt, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Moody cinematic photorealistic sci-fi thriller vista of "Relay Station K-19" inside the Black-Reef Expanse, style of Alien (1979), Gravity, and Dead Space. Drifting amidst dense, jagged charcoal-black interstellar carbon dust clouds backlit by a harsh dying blue-white dwarf star hangs a battered, centuries-old Imperial signal-amplifier spire with snapped antenna lattices and frost-coated hull plating. Brutally welded onto its shadowed midsection like an alien white parasite is a razor-clean, mirror-gloss pearl-white Tri-Helix Corp encrypted data-relay block pulsing with icy cyan status strips (#5CE6FF). Faint red emergency strobe lights blink at a blown-out maintenance airlock leaking frozen vapor into the dust reef, where a lone scout ship cautiously approaches with searchlights cutting through black particulate fog. Tense isolation, dark lower 15% edge, 35mm film grain, 8k, --ar 16:9
```

---

### 12. `station_alpha_site`｜阿尔法黑站（双子锁星系 · “方尖碑计划”绝密实验黑站）
* **所属派系与材质**：三曜财团绝密黑箱；纯白纳米陶瓷 `#E4E8EC` + 绝对吸波漆黑黑曜石 `#0B0910` + 腹部开放式干船坞中呼吸般的紫金 `#6A2C91` / `#D4AF5A` 与幽蓝绿星雾。
* **核心构型**：三根粗逾百米的钛合金重力锚链将整座纯白三螺旋骨针状隐形黑站死死拉在黑洞与中子星之间的引力死角里；所有外窗漆黑如盲眼，唯独正中央长达两公里的腹部开放式“巴别摇篮”干船坞裂口散发令人战栗的紫金呼吸微光。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "Alpha Site (Obelisk)", Tri-Helix Corp's top-secret black-site orbital research dock, isolated on a pure pitch-black background (#000000), photorealistic hard sci-fi horror sprite. Predatory, ultra-clean tri-spiral needle-like stealth megastructure made of matte radar-absorbing obsidian-black composite (#0B0910) and stark seamless pearl-white ceramic wings (#E4E8EC), braced by three massive heavy titanium gravity-anchor pylons radiating outward at 120 degrees. All exterior viewports are pitch-black and lifeless, except the long cavernous central open drydock cleft ("The Babel Cradle") radiating a chilling, restrained deep violet-gold (#6A2C91 / #D4AF5A) eerie inner glow. Unified 45-degree top-left cold light, zero background stars, zero perspective tilt, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Chilling cinematic photorealistic sci-fi horror vista of "Alpha Site (Obelisk)" in the Twin-Lock System, visual benchmark of Prometheus, Interstellar, and Dead Space. Anchored inside a dead-silent gravitational shadow eclipse between a distant swirling blue-violet accretion bridge of a miniature black hole and a glaring white neutron star hangs a razor-sleek, bone-white and stealth obsidian-black tri-helix secret research citadel, tethered taut by three titanic hundred-meter-thick titanium gravity chains vanishing into darkness. Its spotless ceramic hull bears zero blast scars yet every exterior window is dead pitch-black like blind eyes; yawning open along its underside stretches the 2-kilometer open-frame "Babel Cradle" electromagnetic drydock, silently breathing faint, haunting wisps of violet-gold and sickly teal phase-mist from within its dark ribbed cavity. A tiny player reconnaissance vessel approaches gingerly across the lethal tidal silence. Profound clinical dread, bottom 15% pitch-black foreground, 35mm cinema still, 8k, --ar 16:9
```

---

### 13. `station_lidless_see`｜无睑圣座（红瞳星系 · 裂瞳教派血肉机械终极圣城）
* **所属派系与材质**：裂瞳教派；**严格遵循美工红线——严禁软趴趴粉红触手肉块！** 必须是锈蚀剥裂的旧守灯修会暗灰钢甲 `#3E3C3B` + 干燥惨白钙化巨型骨肋 `#D2CCB8` + 漆黑绷紧钢缆状生物肌腱 + 中央脉动的液态水银倒影巨眼镜面 + 病态幽绿 `#6FE3A6` / 暗红裂隙微光。
* **核心构型**：直径高达 **26 公里**，由三艘叛变守灯母舰与数百艘被俘商船/战舰强行焊铸并增生钙化骨甲演化成的巨型“睁开眼眶与肋骨笼结合体”，外围剥铅码头漂浮着数万块废弃铅板残骸。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "The Lidless See", the colossal 26-kilometer bio-mechanical orbital cathedral of the Split-Pupil Cult, isolated on a pure pitch-black background (#000000), H.R. Giger and Scorn dry biomechanical hard sci-fi realism. A terrifyingly monumental almond-shaped eye-socket megastructure fused from hundreds of stripped, corroded dark-steel salvaged warships (#3E3C3B) pried open and bound together by massive dry calcified bone-white skeletal ribs (#D2CCB8) and taut pitch-black metallic-cable tendons. At the hollow center gleams a vast, smooth circular mirror of dark liquid mercury reflecting faint bruised violet light, rimmed by eerie pale sickly bioluminescent green fissures (#6FE3A6) and jagged stripped docking spines. NO wet pink flesh, NO cartoon tentacles. Unified 45-degree upper-left cold lighting, zero stars, zero tilt, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Nightmarish awe-inspiring cinematic photorealistic cosmic-horror sci-fi panorama of "The Lidless See" in the Rift-Oculus System, aesthetic of H.R. Giger's Alien, Scorn dry bone-architecture, and Dune colossal scale. Silhouetted against the terrifying bloated blood-crimson disk of a dying red giant star hangs a 26-kilometer bio-mechanical orbital megacity shaped like a forcibly pried-open skeletal eye socket and cathedral ribcage—forged from three gutted ancient monastic motherships and hundreds of captured freighters violently fused with dry, porous calcified bone-white ribs (#D2CCB8) and taut black braided-steel biological tendons. Its immense center holds not a landing deck but a hypnotic, mirror-smooth lake of swirling dark mercury reflecting impossible violet starlight, while hairline cracks along its stripped rusted hulls glow faint eerie pale-green (#6FE3A6). Along its dark lower "Flayed Docks" drift vast silent clouds of tens of thousands of discarded heavy lead armor plates. NO pink meat, NO goofy monsters—pure austere dry biomechanical dread. Bottom 15% deep dark void, 35mm cinema still, 8k, --ar 16:9
```

---

### 14. `mega_orbital_foundry_ix`｜第九纳米锻炉（旧铸星系 · 65 公里原初帝国超级环状船坞）
* **所属派系与材质**：原初帝国工业黄金时代遗迹；冷肃帝国钛灰钢、微氧化暗金工业标识带、炽白激光焊接火花与琥珀色机械臂定位灯。
* **核心构型**：横跨富铁行星“锻砧-IX”赤道长达 **65 公里**的超级自动化环状/弧形轨道造船厂，两百年来仍在自动吞吐小行星矿石、寂静无声地浇铸成千上万根无人领取的战舰龙骨与标准钛钢锭，外围环绕老式帝国自动化激光质检哨塔。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "Orbital Foundry-IX", a colossal ancient Imperial automated ring-shipyard megastructure, isolated on a pure pitch-black background (#000000), Homeworld 3 and EVE Online photorealistic asset style. Massive, precisely engineered circular industrial shipyard ring made of heavy weathered gunmetal-titanium truss bays, parallel capital-ship assembly slips holding half-built bare steel warship keels, vast ore-smelting furnaces, and arrays of articulated gantry crane arms still mechanically operating. Tiny cold-white automated welding sparks and muted antique-amber industrial status lights dot the vast mechanical skeleton. Unified 45-degree upper-left cold lighting, strict top-down orthographic projection, zero background stars, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Grand cinematic photorealistic industrial hard sci-fi megastructure vista of "Orbital Foundry-IX" curving across the horizon of an iron-rich planet, style of Homeworld 3, EVE Online, and Interstellar. Stretching 65 kilometers through low orbit stands an immense abandoned yet autonomously operating ancient Imperial orbital shipyard—titanic weathered titanium gantry bays, kilometer-long robotic assembly cranes, and automated asteroid ore-feeders silently forging rows of immaculate, unclaimed warship keels and glowing steel ingots in absolute human absence. Brilliant pinpoint white-blue plasma welding arcs flash rhythmically along cavernous empty slips while ancient amber status beacons blink steadily in 10-second intervals; boxy automated Imperial QA laser defense drones patrol the cold perimeter. Profound eerie grandeur of a tireless steel womb whose builders vanished two centuries ago. Lower 15% dark planet shadow, 35mm anamorphic still, 8k, --ar 16:9
```

---

### 15. `mega_corridor_arks`｜回廊休眠方舟（回廊星系 · 七艘两百万沉睡者帝国移民巨舰）
* **所属派系与材质**：原初帝国黄金时代民用工程美学；曾洁白而今覆盖厚重宇宙白霜与尘灰的流线柱状巨舰、细密蜂巢状低温休眠舱模块、仅存每隔百米微弱闪烁的孤独橙色航空防撞灯。
* **核心构型**：长达 **12 ~ 16 公里**的超级低温殖民方舟（主视觉体现七艘静默悬停在褐矮星绝对黑暗走廊中的冰封舰影，其中一艘外壳布满陨石破洞与冰雾）。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of an "Imperial Cryo-Sleeper Ark" from Corridor-04, a 14-kilometer ancient civilian colony megaship, isolated on a pure pitch-black background (#000000), photorealistic hard sci-fi sprite. Long, solemn symmetrical cylindrical-spine megaship lined along both flanks with dozens of massive frost-encrusted modular cryogenic vault drums, dead burned-out fusion drive cones at the stern, and faint weathered Imperial gold-and-white civilian markings beneath two centuries of dull space frost. Almost completely dark except for tiny rhythmic dim-orange collision-avoidance strobes spaced along the spine. Unified 45-degree upper-left cold white lighting, strict top-down 90-degree alignment pointing straight UP, zero stars, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Heartbreakingly solemn cinematic photorealistic hard sci-fi space vista of "The Seven Slumbering Arks" in Corridor-04, aesthetic of Interstellar, Passengers, and Alien. Drifting motionless through an abyssal pitch-black interstellar corridor illuminated only by the barely visible dim purple-brown twilight of a dying brown dwarf hang seven titanic 15-kilometer ancient Imperial cryo-colony arks—vast, frost-coated cylindrical vessels packed with hundreds of thousands of dormant cryo-vault pods. Their massive rear warp drives are cold and scorched dead; across their frozen hulls, lonely dim orange aviation warning strobes blink weakly every hundred meters like distant funeral candles in a silent mausoleum. One foreground ark bears a jagged frozen hull breach spilling a motionless mist of ice crystals, as a minuscule player ship glides respectfully past with warm searchlights illuminating faded golden Imperial colony emblems. Overwhelming silent grief and colossal scale, lower 15% deep darkness, 35mm cinema still, 8k, --ar 16:9
```

---

### 16. `mega_quarantine_weld_breaker`｜检疫黑铅焊疤与断路器-Ω（检疫之壁星系 · 外环绝对封锁线）
* **所属派系与材质**：检疫看守者；绝对哑光吸波碳黑 `#141619`、冷钨钢 `#4A525A`、激光扫描猩红 `#D62828`、高压冷白 `#EBF5FF`、零人类生活痕迹与窗户。
* **核心构型**：绵延赤道的六边形黑钨无人隔离环带（前缘装甲板上保留着长达 8 公里的巨型高温等离子焊烧帝国禁令文字纹迹感），中央屹立着宛如**巨型漆黑断头台与高压熔断器结合体**的无窗终极堡垒——**“断路器-Ω”**，周围停泊冷酷对称的铁棺级自动清道夫。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "Breaker-Omega", the autonomous Quarantine Warden command fortress, isolated on a pure pitch-black background (#000000), photorealistic ruthless hard sci-fi sprite. Razor-precise, obsessively symmetrical hexagonal guillotine-and-circuit-breaker megastructure forged from completely matte radar-absorbing carbon-black composite (#141619) and cold machined tungsten-steel slabs (#4A525A). Zero windows, zero human habitations, zero weathering clutter—strictly cold brutal geometric monolith interlocking plates framed by razor-thin crimson laser-scanner slits (#D62828) and high-voltage stark cold-white capacitor cores (#EBF5FF). Unified upper-left 45-degree cold lighting catching razor-sharp machined bevels, zero stars, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Terrifyingly austere cinematic photorealistic dark sci-fi megastructure vista of "The Quarantine Wall" and "Breaker-Omega", visual aesthetic of Dune, Arrival, and Blame! industrial minimalism. Stretching infinitely across a bleak orbital horizon masked by a dark tungsten energy-shroud half-eclipsing a dim sun runs a relentless barrier wall of interlocking hexagonal matte-black autonomous orbital forts—their forward-facing black-lead armor plates visibly scarred by an 8-kilometer-long glowing-cooled plasma-welded Imperial quarantine scar-seam. Dominating the center looms "Breaker-Omega", a colossal windowless matte carbon-black (#141619) and cold tungsten (#4A525A) geometric monolith shaped like a titanic orbital circuit-breaker and guillotine blade, sweeping razor-sharp crimson scanning laser grids (#D62828) across empty space while silent coffin-shaped unmanned Iron-Coffin cleaner carriers hover in flawless formation. Zero warmth, zero mercy, absolute algorithmic sterility. Lower 15% black void, 35mm anamorphic lens, 8k, --ar 16:9
```

---

### 17. `mega_ironclad_zero`｜三体冰封旗舰铁誓初号（熄星坟场 · 9.4 公里帝国第七舰队陵墓旗舰）
* **所属派系与材质**：原初帝国海军（铁幕先祖）；野兽派厚重暗灰铆接铅钢、剥落的褪色帝国暗红与冷金旧旗徽、通体厚达两米的冰晶与宇宙炭灰覆层、极微弱的暖琥珀应急甲板灯。
* **核心构型**：长达 **9.4 公里**的超级无畏母舰，被三颗炭黑死星的恐怖潮汐力拉扯得微微弓起，悬停在引力拉格朗日死角，周围环绕着四百艘保持立正防御阵型的古老帝国残骸舰影。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "ISS Ironclad-Zero", a derelict 9.4-kilometer ancient Imperial super-dreadnought tomb-flagship encrusted in cosmic frost, isolated on a pure pitch-black background (#000000), Starsector and EVE Online photorealistic capital-ship sprite. Colossal brutalist wedge-and-fortress hull built of heavily riveted dark gunmetal steel with massive twin fixed spinal cannon channels, broad armored flight decks, and weathered faded crimson-and-gold ancient Imperial markings, heavily coated across its upper surfaces in thick pale-grey space frost and dark charcoal ash dust. Powerless and frozen, with only a few microscopic warm-amber emergency hull beacons faintly glowing near the stern. Strict 90-degree orthographic top-down pointing straight UP, unified upper-left 45-degree cold light, zero background stars, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Tragic monumental cinematic photorealistic dark hard sci-fi vista of "ISS Ironclad-Zero" in the Dead-Star Necropolis, style of Interstellar, Dune, and Homeworld 3. Suspended motionless in pitch-black sub-zero void at the gravitational balance point between three colossal burned-out charcoal-black dead stars leaking faint dying crimson ember cracks hangs the 9.4-kilometer derelict Imperial super-dreadnought "Ironclad-Zero". Its brutalist riveted dark-steel fortress hull is slightly bowed under immense trinary tidal forces and entombed beneath two meters of sparkling space frost and dark carbon ash, its proud faded crimson Imperial crest half-flaked away. Behind it in deep darkness drift dozens of smaller ancient escort wrecks still holding flawless silent parade formation. Warm volumetric rim light from dying stellar ember cracks outlines the frozen colossus as tiny player cruisers slowly approach its frozen ventral docking bay. Profound military sacrifice and cosmic cold, lower 15% dark void, 35mm cinema photography, 8k, --ar 16:9
```

---

### 18. `mega_inverted_spire`｜倒悬白塔（倒悬白塔星域 · 42,000 公里引力结晶非欧白塔）
* **所属派系与材质**：深渊 / 苍白回波实体脊柱；苍白骨灰白结晶 `#CBD2D9`、镜面黑曜石折痕 `#0B0910`、深渊紫 `#5C2E91` 与病态淡金 `#E6C875` 引力光晕（冰冷高维几何，零血肉怪兽味）。
* **核心构型**：长达 **42,000 公里**的倒悬结晶骨锥——上方宽阔塔基融于翻滚的暗紫苍白虚空云海，越向下越锋锐如刺入现实宇宙心脏的苍白晶针；表面布满违背透视法则的分形哥特结晶拱廊、凝固的固态星光瀑布，以及数万艘如化石般嵌在白色晶壁里的失踪古船残骸。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "The Inverted Spire" anomaly, a colossal non-Euclidean crystalline gravitational megastructure seen directly down its vertical axis, isolated on a pure pitch-black background (#000000), Arrival and cosmic-horror hard sci-fi sprite. An impossible fractal pale bone-white (#CBD2D9) and obsidian-glass (#0B0910) crystalline spire geometry spiraling inward toward a razor-sharp central dark gravitational focal point, laced with impossible recursive Gothic crystal buttresses, embedded microscopic silver starship fossils, and subtle swirling halos of cold abyssal-violet (#5C2E91) and pale sickly gold (#E6C875) gravitational lensing mist fading cleanly to #000000 well before canvas edges. Unified upper-left 45-degree cold light, zero background stars, eerie non-human perfection, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Sublime terrifying cinematic photorealistic cosmic-horror sci-fi panorama of "The Inverted Spire", visual benchmark of Arrival, Dune, and Interstellar. Plunging downward out of a swirling upper abyss of bruised dark-violet (#5C2E91) and pale ghost-mist clouds hangs an impossibly vast 42,000-kilometer inverted crystalline spire made of folded gravitational anomalies and calcified pale bone-white stardust (#CBD2D9)—widest at the top where it merges into the storming void, tapering down to a razor-sharp needle tip piercing empty pitch-black space below. Its towering crystalline flanks defy perspective with recursive fractal cathedral-like mineral arches, frozen vertical cascades of pale starlight, and thousands of vanished ancient ships embedded like tiny fossils inside translucent white crystal veins. Circling its vast midsection like solemn moths drift tiny biomechanical Split-Pupil pilgrim fleets, while a lone battered human scout ship approaches in the dark foreground dwarfed to cosmic dust. Overwhelming existential dread, dark bottom 15% space, 35mm cinema still, 8k, --ar 16:9
```

---

### 19. `mega_blind_observatory`｜盲目观测站（盲目奇点 · 85 公里帝国终极封印浑天仪与子午主环）
* **所属派系与材质**：原初帝国终极封印巨构；绝对哑光黑钨合金、百万块厚十米**无窗全盲反射纯铅防爆盾**、十二根行星山脉级暗金重铅阻尼锚链、局部蔓延的紫金结晶腐蚀痕与仍在孤寂焊补最后 `0.8%` 备用铅板的自动机械臂火花。
* **核心构型**：三枚直径 **85 公里**的巨型黑钨重铅浑天仪圆环套叠笼罩在紫黑超级死星“无光之瞳”的死亡轨道上，圆环内侧完全无窗以隔绝外神凝视；观测站穹顶正上方高悬着规模十倍于零号盲环的终极母星门**“子午主环（The Prime Meridian Gate）”**。
* **A. 俯视星图贴图 Prompt (`512x512` 纯黑底正交)**：
```text
Strict orthographic 90-degree top-down 2D game sprite of "The Blind Observatory", an 85-kilometer ancient Imperial sealing armillary megastructure, isolated on a pure pitch-black background (#000000), photorealistic hard sci-fi megastructure sprite. Three massive interlocking concentric-and-canted orbital sealing rings forged of matte black tungsten alloy (#141619) and heavy solid-lead octagonal blast-shield plates (#55585C), completely windowless along their inward-facing surfaces, braced by twelve monumental dark-gold-and-lead damping tether pylons and crowned by a central massive prime star-gate ring node. Faint creeping violet-gold crystalline corrosion streaks (#5C2E91 / #D4AF5A) taint two outer segments where microscopic bright welding sparks flare from automated repair arms. Unified 45-degree upper-left cold lighting, zero stars, extreme megastructure detail, 8k, --ar 1:1
```
* **B. 进港停泊 16:9 震撼远景 CG Prompt (`1920x1080`)**：
```text
Ultimate monumental cinematic photorealistic dark sci-fi finale vista of "The Blind Observatory" encasing "The Blind Singularity", visual benchmark of Interstellar (Gargantua), Dune, and Warhammer 40k gritty industrial realism. Dominating the abyssal horizon looms the vast silent deep violet-black singularity ringed by a slow ghostly-white and bruised-violet dust iris like an unblinking cosmic eye. Tightly encasing it at a lethal orbit rotate three colossal 85-kilometer interlocking armillary megastructure rings forged of matte black tungsten and millions of massive ten-meter-thick windowless riveted solid-lead blast shields designed to block the abyss's gaze, anchored by twelve mountainous dark-gold-and-lead damping chains. Above the central blind dome rises the gigantic "Prime Meridian Gate" crackling with strained violet-white arcs. Along the worn outer ring, tiny tireless robotic maintenance arms still spark as they rivet fresh lead plates over creeping violet-gold crystalline fractures. In the lower dark foreground, a battle-scarred human expeditionary fleet holds silent awe-struck formation. Overwhelming tragic grandeur, dark lower 15% space for UI overlay, 35mm cinema still, 8k, --ar 16:9
```

---

## 第四部分：4 套无缝平铺深空与超空间背景图（`2048x2048` Seamless Tileable）

> **输出根目录**：`assets/planets_and_stars/backgrounds/`｜**目标规格**：`2048 x 2048 px` 无缝平铺（PNG/WebP），用于视差滚动星系底层背景与超空间（苍白漂流层）大地图底图。  
> **平铺画质铁律**：全局曝光度必须克制在暗灰/深黑范围（亮度值平均 `8% ~ 22%`），避免高饱和光斑干扰前景战舰、弹道与 UI 航线可读性！

### 1. `bg_inner_ring_deep_space`｜内环深空星场（灯塔星圈）
* **适用范围**：内环 7 大星系（铁誓、回声、灰烬、净烛、明镜、锈带、旧枢）标准星系背景
* **目标路径**：`assets/planets_and_stars/backgrounds/bg_inner_ring_deep_space.png`｜**优先级**：`P0`
* **中文美术锚点**：极度克制、真实如哈勃深空长曝光般的冷峻宇宙夜幕——绝非绚烂童话彩色星云！以深沉冷铁黑 `#07090D` 为基底，散布密度自然、大小层次分明的锐利微白/冷蓝/淡暖黄远距星点，穿插极淡、近乎隐形的冷钢蓝与苍灰星际微尘带，凸显灯塔庇护下略显微寒的现实感。
* **英文 Prompt**：
```text
Seamless tileable 2048x2048 deep-space starfield background texture for a gritty hard sci-fi strategy game ("Inner Ring"), NASA Hubble deep-field astrophotography realism, EVE Online restrained dark palette. Deep pitch-black and cold abyssal charcoal-navy void (#07090D) scattered evenly with crisp, realistic pinpoint stars in natural varying magnitudes—mostly stark cold white, faint steel-blue, and sparse dim pale-amber specks—interlaced with extremely subtle, low-contrast wispy bands of cold slate-grey and muted dusty-blue interstellar gas. Deliberately dark, low-saturation, uniform visual density with NO bright central nebula focal point and NO vibrant rainbow colors so foreground spaceships and UI remain razor-legible. Perfectly seamless repeating pattern on all four edges, ultra-clean photographic space grain, 8k, --tile --ar 1:1
```

### 2. `bg_mid_ring_rust_nebula`｜中环锈蚀尘云（锈蚀外环）
* **适用范围**：中环 8 大星系（黑礁、双子锁、盐冢、红瞳、旧铸、静水、断钟、回廊）星系背景
* **目标路径**：`assets/planets_and_stars/backgrounds/bg_mid_ring_rust_nebula.png`｜**优先级**：`P0`
* **中文美术锚点**：失去认知灯塔后的荒凉工业坟场星幕——深黑真空中漂浮着暗氧化铁锈褐 `#2B1B15`、焦炭暗灰与微弱惨白铅盐结晶微尘交织的厚重星际尘云，星光被尘幕半遮半掩、冷硬沧桑，无廉价高亮橙光。
* **英文 Prompt**：
```text
Seamless tileable 2048x2048 deep-space dusty nebula background texture for a grim hard sci-fi frontier sector ("Mid-Ring Rust Belt"), realistic dark astrophotography aesthetic of Homeworld and EVE Online. Pitch-black space void veiled by sprawling, low-contrast wisps of dark oxidized iron-rust brown (#2B1B15), dark soot-charcoal carbon dust clouds, and faint ghostly traces of pale chalk-grey mineral particulate haze partially obscuring distant dim stars. Muted desaturated industrial-graveyard color harmony, low overall brightness (under 20% luminance) with even edge-to-edge density and NO dominant central bright burst, ensuring maximum gameplay readability. Perfectly seamless tileable edges on all sides, hyper-realistic cosmic dust filaments, 8k, --tile --ar 1:1
```

### 3. `bg_pale_drift_hyperspace`｜苍白漂流层雾海（超空间航行大地图底层）
* **适用范围**：玩家舰队开启锚定仪进行跨星系超空间跃迁与漫游时的全屏视差雾海背景
* **目标路径**：`assets/planets_and_stars/backgrounds/bg_pale_drift_hyperspace.png`｜**优先级**：`P0`
* **中文美术锚点**：《沉渊航路》最具辨识度的超空间美学——**不是彩色虫洞隧道！** 而是宛如高纬度寒冰极光与深海迷雾结合的无边苍白雾海：在深冷石板灰黑 `#11151B` 基底上，缓慢流淌着层层叠叠的苍白死雾 `#CBD2D9`（经暗化压低亮度以保证 UI 清晰）、冰灰冷流与极其隐晦的半透明空间折射涟漪，既圣洁苍茫又令人毛骨悚然。
* **英文 Prompt**：
```text
Seamless tileable 2048x2048 abstract hyperspace mist background texture ("The Pale Drift"), dark atmospheric sci-fi horror aesthetic of Arrival, Sunless Skies, and Dune. NOT a colorful sci-fi warp tunnel—instead a vast, silent abyssal sea of cold dark slate-black void (#11151B) infused with slow-drifting, translucent layers of pale bone-grey and frosted ash-white cosmic fog (#CBD2D9 muted to low dark-mode opacity), subtle cold silver-grey fluid currents, and whisper-faint glassy gravitational refraction ripples. Completely devoid of warm hues or stars—only an eerie, cold monochromatic pale-mist ocean conveying infinite spatial isolation and silent dread. Balanced low contrast across all borders, perfectly seamless tileable texture, 8k, --tile --ar 1:1
```

### 4. `bg_outer_abyss_black_tide`｜外环黑潮紫黑迷雾（黑潮盲区终局禁区）
* **适用范围**：外环 6 大禁区星系（检疫之壁、白骨镜海、熄星坟场、倒悬白塔、苍白潮汐、盲目奇点）深空底层
* **目标路径**：`assets/planets_and_stars/backgrounds/bg_outer_abyss_black_tide.png`｜**优先级**：`P0`
* **中文美术锚点**：压抑到极致的高冷克苏鲁深空——几乎抹除正常恒星的绝对黑曜石深空 `#060409` 中，潜伏着极其深沉、缓慢扭曲的瘀紫黑引力暗潮 `#241238` / `#3A1B5C`，穿插极稀疏微弱的惨白镜尘丝与一闪即逝的病态暗金几何折光纹（绝不能过饱和成廉价紫色夜店风！）。
* **英文 Prompt**：
```text
Seamless tileable 2048x2048 dark cosmic-horror deep-space background texture ("Outer Abyss Black Tide"), austere photorealistic sci-fi horror palette. Near-absolute obsidian pitch-black void (#060409) stripped of normal comforting starfields, haunted by extremely dark, low-luminance undulating currents of bruised deep abyssal-violet (#241238) and shadow-indigo gravitational mist, threaded with sparse hair-thin filaments of pale ghost-white mirror-dust and barely perceptible muted dark-gold refraction seams. Strictly restrained, desaturated, oppressive cosmic darkness—zero oversaturated neon purple, zero cartoonish swirls, no central hotspot. Evenly distributed seamless repeating pattern on all four sides, cinema-grade dark atmospheric depth, 8k, --tile --ar 1:1
```

---

## 五、Codex 资产索引总表（`04` 号文档全量清单）

| 资产大类 | 资产数量 | 生成 Prompt 数量 | 目标分辨率与格式 | 输出根目录 |
| :--- | :---: | :---: | :--- | :--- |
| **一、恒星与奇点天体** | 7 类 | 7 条 | `1024x1024` PNG（纯黑底） | `assets/planets_and_stars/stars/` |
| **二、典型行星与卫星（双资产）** | 10 类 | 20 条（10 球体 + 10 地表） | 球体 `1024x1024` / 地表 `2048x1024` PNG | `assets/planets_and_stars/{planets,textures}/` |
| **三、核心空间站与宇宙巨构（双视角）** | 19 座 | 38 条（19 俯视 + 19 远景） | 俯视 `512x512`（源 `1024`）/ 远景 `1920x1080` | `assets/sprites/stations/` & `assets/illustrations/stations/` |
| **四、无缝深空与超空间背景** | 4 套 | 4 条 | `2048x2048` Tileable PNG/WebP | `assets/planets_and_stars/backgrounds/` |
| **总计** | **40 组宏观资产** | **69 条英文 Prompt** | 全套 3A 写实无描边管线 | — |
