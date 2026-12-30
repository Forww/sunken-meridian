# 07｜序章与第一幕视听设计规范、声景方案与写实生图提示词库

> **美学总纲**：彻底摒弃卡通描边与廉价荧光霓虹，全篇统一为**电影级超写实暗黑硬科幻（Photorealistic AAA Hard Sci-Fi）**，视觉基准对标《沙丘》《银翼杀手2049》《异形》《EVE Online》《苍穹浩瀚》《死亡空间》。  
> **三大基础美学对冲**：铁幕（野兽派暗灰铅钢 + 炽烈橙红实弹）vs. 三曜（无缝珍珠白流线 + 冷青能量护盾 + 自动无人机）vs. 守灯/裂瞳（旧工业铅甲与黄铜铜钟 vs. 撕裂的苍白骨构与幽绿生物光）。

---

## 一、自适应声景与“死星颂歌”音频层级设计

借鉴《远行星号》超空间音乐的克制哀伤感与《死亡空间》的工业空间压迫感，本作设计一套随地点与 `STRESS` 动态混音的四层音频引擎：

| 音频层级 / 触发场景 | 声景与乐器元素 | 心理氛围作用 |
| :--- | :--- | :--- |
| **Layer 0：星港日常底噪** | 铸铁堡（沉重铁链、钢板液压、扩音器冷酷军令）；灰烬四号（矿石粉碎低轰、嘈杂市声、酒杯碰撞）；明镜站（无菌风道白噪、极轻微电子交易滴答声）；长明修道院（悠远低沉的实心黄铜钟回响） | 用真实工业声建立脚踏实地的“人类生存感”，反衬随后超空间的孤寂与异样。 |
| **Layer 1：苍白漂流层（安全超空间）** | 舱底理性锚定仪规律沉闷的 60 BPM 心跳低鸣 + 遥远如冰层开裂般的低音大提琴长音 | 营造驾驶钢铁孤舟漂浮于无边未知雾海的孤立感。 |
| **Layer 2：“死星颂歌”初现** | （靠近零号盲环、M0-2 舰桥、M1-1 第三信标）在极低频弦乐之上浮现四音符组成的**非标准律制玻璃琴/金属弯音和弦**，夹杂极轻的短波无线电沙噪 | 首次让玩家在听觉上识别“这是与星门和深渊同源的声音”，形成条件反射般的寒意。 |
| **Layer 3：高压力听觉欺骗（STRESS >= 12）** | 极低音量下偶尔在左/右单声道闪过一次**舱壁外的规律敲击声（三短一长）**、极轻微倒放的模糊人声，以及比心跳慢半拍的机械秒表倒走滴答声 | 不靠廉价 Jump Scare 吓人，而是通过精细单声道定位制造持续的神经紧绷感。 |

---

## 二、核心场景与关键舰船写实生图提示词库（可直接复制）

> **通用负向提示词（全部场景与角色均适用）**：
> ```text
> cartoon, comic, anime, cel shading, thick black outlines, hand-drawn sketch, glossy plastic toy, bright neon cyberpunk, goofy monster, cheap CGI, blurry, low detail, text, watermark, UI, HUD
> ```

### 场景 1（序章 M0-2）：无名帝国勘探船 `NULL-00` 逆转的舰桥
**英文 Prompt**：
```text
Cinematic photorealistic dark sci-fi horror interior concept art, film still aesthetic of Alien (1979), Event Horizon, and Blade Runner 2049. Inside the zero-gravity dead bridge of an impossibly pristine 200-year-old ancient human deep-space survey vessel. Seven vintage silver-grey imperial spacesuits remain strapped upright in crew chairs, their opaque gold-tinted visors all turned silently toward the pitch-black panoramic viewport as if waiting for a dead sunrise. Harsh pale-green glow from an old CRT main console illuminating floating spherical droplets of condensed water drifting backward against inertia. At the center desk sits an open armored black-box core containing faintly pulsing calcified pale organic neural filaments instead of microchips. Dramatic cold flashlight beams cutting through floating dust motes, deep moody shadows, hyper-realistic metal, glass reflections, claustrophobic existential dread, 35mm cinema lens, 8k, --ar 16:9
```
**中文要点**：零重力死寂舰桥、七具正坐并齐刷刷面向漆黑舷窗的镀金面罩旧帝国宇航服、惨绿老式终端屏幕光、违背惯性倒流的悬浮水珠、主控台敞开黑匣子里散发微弱脉动的钙化神经束，1979《异形》级压抑写实光影。

---

### 场景 2（序章 M0-3）：回声星系 · 钟摆站与“零号盲环”星门
**英文 Prompt**：
```text
Cinematic photorealistic hard sci-fi megastructure vista, style of Interstellar, Dune, and EVE Online. In the foreground floats "Pendulum Station", a colossal intricate orbital research station shaped like a monumental industrial brass-and-titanium astronomical gyroscope and precision pendulum suspended in deep space, dotted with thousands of tiny warm studio lights. Looming vast and silent in the deep background hangs "Blind Ring Zero", an 18-kilometer-wide ancient dead ring-shaped star gate made of pitch-black weathered megastructure alloys, completely dark and lifeless, partially silhouetted against a pale dying yellow-white star and thin cosmic mist. Overwhelming astronomical scale, realistic volumetric light scattering, tiny research shuttles drifting between the station and the dead gate, cinema-grade photorealism, 8k, --ar 16:9
```

---

### 场景 3（第一幕 M1-2）：铁誓星系 · 铸铁堡阴暗面的“缄默塔”与一号灯塔
**英文 Prompt**：
```text
Cinematic photorealistic brutalist sci-fi orbital megastructure concept art, style of Dune, Warhammer 40k gritty realism, and The Expanse. Hanging beneath the dark shadowed underside of a colossal gunmetal-grey fortress orbital dock hangs "The Vault of Silence", a grim, completely windowless octagonal iron archive tower tethered only by heavy armored magnetic rail cables above a dark metallic planet. In the mid-ground rises an immense brutalist steel orbital lighthouse tower ("Beacon-01") projecting a blinding, stark cold-white stabilizing light beam out into pitch-black space to hold back distant creeping purple-black cosmic fog. Heavy riveted dark iron plating, icy industrial vapor vents, tiny boxy armored patrol warships circling with harsh white searchlights. Oppressive totalitarian monumental atmosphere, ultra-realistic worn steel textures, 8k, --ar 16:9
```

---

### 场景 4（第一幕 M1-3）：白塔异常点 · 真空中的十七名矿工
**英文 Prompt**：
```text
Haunting cinematic photorealistic cosmic horror space vista, style of Arrival, Interstellar, and Dead Space. Deep inside a shadowy asteroid belt illuminated by a dim dying orange star and distant eerie violet-black nebula, seventeen lone human miners in bulky worn industrial mining spacesuits float silently in empty vacuum—no shuttles, no tethers—aligned in an impossibly straight ceremonial procession facing outward into the dark abyss, their frosted helmet visors and raised arms all pointing toward a subtle vertical gravitational shimmer distorting the background starlight like an invisible inverted spire. In the foreground, the cold searchlight beams of a lone player scout frigate cut through drifting ice dust, illuminating the horrifyingly calm floating procession. Profound existential loneliness and dread, photorealistic cinema photography, 8k, --ar 16:9
```

---

### 关键 Boss 舰船（第一幕 M1-4）：三曜财团特装折光级旗舰“清算号”（The Liquidator）
**英文 Prompt（严格紧扣三曜高科技、流线型、能量护盾、自动无人机设定）**：
```text
Cinematic photorealistic hard sci-fi space battle concept art, AAA style of EVE Online, Homeworld 3, and Star Citizen. Emerging silently from a shimmering cyan-violet spatial phase rift in front of a battered half-abandoned orbital relay station (K-19) in a dark dust-choked sector is "The Liquidator"—a sleek, predatory, razor-sharp special-ops high-tech corporate destroyer of Tri-Helix Corp. Sculpted asymmetric twin-hull streamlined architecture made of stealth matte obsidian-black and brushed cold-silver ceramic composite armor, NO bulky gun turrets, flush glowing plasma beam emitters seamlessly integrated into the hull. Enveloped in a razor-sharp translucent cyan hexagonal directional energy shield shimmering at the bow. Flanked by two sleek pure-white unmanned "Prism-Class" escort frigates and a disciplined swarm of dozens of tiny razor-thin white autonomous combat drones leaving crisp cyan light trails. Dramatic wide-angle 3/4 space shot backlit by a dying blue-white dwarf star and dark cosmic dust, photorealistic specular metal reflections, volumetric space lighting, 8k, --ar 16:9
```

---

## 三、序章与第一幕六大核心角色写实肖像提示词库

> 统一镜头规格：`1:1 square cinematic portrait, shot on 85mm anamorphic lens, Blade Runner 2049 / Dune / Death Stranding film still realism, authentic human skin texture and pores, dramatic chiaroscuro lighting`，可直接用于游戏内通讯对话框立绘！

### 1. 罗德里克·格雷（首席副官 · 52 岁老轮机长）
```text
Cinematic photorealistic sci-fi character portrait, 85mm film still aesthetic of Alien and The Expanse. Roderick Grey, a weathered 52-year-old veteran deep-space chief engineer and first officer with salt-and-pepper stubble, deep laugh lines and tired steadfast grey eyes. Wearing a faded grease-stained dark olive heavy canvas shipboard jumpsuit over a worn thermal collar, an old brass pocket watch chain tucked into his chest pocket. Standing inside a cramped, warmly lit gritty industrial spaceship bridge with worn gauges, steel bulkheads, and faint amber console glow reflecting on his weathered face. Honest, grounded, fiercely loyal expression, hyper-realistic skin texture, shallow depth of field, 8k, --ar 1:1
```

### 2. 阿兰·莫罗院长（回声研究院院长 · 64 岁）
```text
Cinematic photorealistic sci-fi character portrait, 85mm cinema realism of Dune and Oppenheimer. Provost Alain Moreau, a sharp, gaunt 64-year-old academic director of a deep-space research institute, silver hair neatly combed back, piercing calculating dark eyes behind vintage thin titanium anti-radiation spectacles. Wearing a severe tailored dark charcoal-grey scholarly naval coat with a small oxidized silver ring-gate lapel pin. Background shows a dimly lit orbital observatory office filled with antique brass astrolabes, stacks of paper logs, and a faint glowing cyan holographic star-decay chart behind glass. Composed, quietly obsessive intellect, dramatic rim lighting, realistic skin wrinkles, 8k, --ar 1:1
```

### 3. 维克托·哈洛（铁幕统合局星区监察官 · 47 岁）
```text
Cinematic photorealistic dark sci-fi character portrait, 85mm film still style of Dune and Children of Men. Inspector Viktor Harlowe, a stern 47-year-old authoritarian space fleet inquisitor with cropped iron-grey hair, harsh cold eyes, and a thin healed shrapnel scar down his left cheek. Wearing a heavy, impeccably buttoned dark gunmetal-grey brutalist military trench-uniform with stiff high collar and weathered dark crimson-red rank pips. Standing inside a stark, windowless concrete-and-steel interrogation chamber lit from above by a harsh single cold white industrial lamp casting deep shadows under his brow. Unyielding, deeply exhausted authoritarian vigilance, hyper-realistic photographic portrait, 8k, --ar 1:1
```

### 4. 马修斯修士（守灯修会巡礼司铎 · 56 岁）
```text
Cinematic photorealistic dark sci-fi portrait, 85mm cinema realism of Dune and Silence. Brother Matthias, a calm, sorrowful 56-year-old ascetic space-monk with weathered skin, short beard, and steady compassionate dark eyes. Wearing a heavy coarse ash-brown radiation-shielded lead-lined monastic cowl and stitched utility robe over a battered industrial breather collar, a small tarnished solid brass hand-bell hanging from his shoulder strap. Background shows a dim industrial cathedral-like space station corridor lined with thick riveted lead plates and faint warm amber candle-like sodium lamp glow. Quiet dignity and stoic resilience against cosmic darkness, photorealistic film grain, 8k, --ar 1:1
```

### 5. 索菲亚·陈博士（叛逃首席共鸣工程师 · 34 岁）
```text
Cinematic photorealistic dark sci-fi portrait, 85mm film still style of Arrival and Blade Runner 2049. Dr. Sophia Chen, an exhausted, intensely alert 34-year-old East Asian chief quantum engineer on the run. Tousled dark hair tied back hastily, dark circles under haunted intelligent eyes, pushing a pair of thick heavy anti-refraction leaded-glass protective goggles up onto her forehead. Wearing a crumpled white corporate lab coat patched with matte black anti-static insulation tape over a rugged dark EVA under-suit, clutching folded punched paper tapes. Background shows a flickering dim abandoned orbital relay station server room with smashed consoles and sparking emergency red lights. Tense survival realism, authentic skin texture, 8k, --ar 1:1
```

### 6. 马库斯·克莱恩（三曜财团资产核销指挥官 · 41 岁）
```text
Cinematic photorealistic dark sci-fi portrait, 85mm film still style of Blade Runner 2049 and Death Stranding. Marcus Klein, a cold, emotionless 41-year-old corporate special-ops fleet commander of Tri-Helix Corp. The lower-left half of his face is seamlessly encased in a sleek, expressionless matte black carbon-fiber tactical half-mask with subtle recessed biometric micro-sensors; his exposed pale eye is completely flat and analytical like an auditor reviewing a spreadsheet. Wearing a crisp high-collar matte black-and-white tailored futuristic corporate combat uniform. Standing inside a sterile dark-glass destroyer bridge illuminated by crisp cyan holographic targeting arrays and cold starlight. Chilling corporate menace, ultra-realistic materials, 8k, --ar 1:1
```
