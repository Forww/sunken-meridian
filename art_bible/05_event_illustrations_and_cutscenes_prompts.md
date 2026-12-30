# 05｜《沉渊航路（Sunken Meridian）》事件插画、众生相奇遇与终局过场 CG 提示词库

> **文档角色**：全游戏 30 张 `1920x1080` 电影剧照级宽银幕事件插图、高光过场 CG、众生相奇遇及四大结局终章定格 CG 的 Codex 工业级美术生产规范。  
> **上游权威基准**：严格遵循 [00_art_direction_master_and_qa_rules.md](./00_art_direction_master_and_qa_rules.md) 及序章至第四幕全部正典剧本（`03_prologue`、`04_act1`、`05_act1_side_quests`、`01_act2`、`02_act2_side_quests`、`01_act3`、`02_act4`、`01_daily_life_economy_and_micro_stories.md`）。  
> **视觉对标基准**：《银翼杀手 2049》×《沙丘》×《异形（1979）》×《降临》×《星际穿越》×《死亡空间》35mm/50mm 变形宽银幕电影实拍剧照写实标准。

---

## 零、统一技术规范、字幕安全区铁律与通用负向提示词

### 1. 硬性出图技术标准（Codex 批量生成与 QA 验收规则）
1. **统一画幅与分辨率**：全部 30 张资产均为 **`1920 x 1080 px`（16:9 宽银幕电影画幅）**，无黑边裁切（No hardcoded letterbox black bars），导出高质量无损 `.png` 或无色带高码率 `.webp`。
2. **底部 18% 暗色安全字幕区铁律（Bottom 18% Subtitle Safe Zone）**：
   * 本作文本事件界面与结局独白字幕将直接叠加于插画底部 `0% ~ 18%` 高度区域；
   * 所有 30 条 Prompt 均已内置**构图重心中上移 + 底部 18% 自然落入深暗阴影、暗景深前景或低对比渐暗暗角（dark low-contrast foreground shadow / vignette）**指令；严禁把人物面部、核心道具或高对比亮光放在画面最底缘 18% 范围内！
3. **人物造型一致性锚点（角色跨场次绝对统一）**：
   * **索菲亚·陈（Dr. Sophia Chen）**：34 岁东亚裔女性首席工程师，疲惫但眼神锐利，凌乱深色长发扎起，皱巴巴的白色财团实验服上贴着哑光黑色防静电补丁胶带，内穿深色宇航内衬服，佩戴或摘下厚重**防折射铅玻璃护目镜**，随身使用笨重老式**机械打字机与纯棉打孔纸带**。
   * **罗德里克·格雷（Roderick Grey）**：52 岁硬朗白发碴老轮机长，褪色油渍深橄榄色帆布船员连体工装、胸口铜怀表链与重型工业扳手。
   * **维克托·哈洛（Viktor Harlowe）**：47 岁铁幕监察官，寸头铁灰短发、左颊旧弹片伤疤、笔挺深炮铜灰无饰高领军大衣与暗红领章。
   * **马修斯修士（Brother Matthias）**：56 岁守灯修会司铎，粗灰褐色含铅苦行兜帽长袍、防尘呼吸器领圈、腰间磨亮的实心黄铜小醒钟。
   * **埃琳娜·万斯（Elena Vance）**：炭黑与陶瓷白无菌极简高领制服、右眼钢灰冷静、左眼暗色虹膜内缓缓旋转一枚极细微清晰的**紫金色几何星环**。
   * **赛琳娜·维恩（Serena Vane）**：45 岁自由航商轮值会长，镶金边深酒红丝绒披风与深色干练商务礼服、手指戴镶嵌铅盐晶体的暗金戒指。
4. **美工 QA 死线复申**：零卡通黑描边、零日漫二次元脸、零廉价赛博朋克霓虹粉紫、零低级血肉触手怪；一切异常与克苏鲁元素必须用**真实物理材质、冷峻空间畸变、安静的诡异与极致凡人温度反衬**来制造战栗感。

### 2. 通用负向提示词（全部 30 张插画强制附加）
```text
cartoon, comic book, anime, manga, cel shading, thick black outlines, hand-drawn sketch, digital painting brushstrokes, glossy plastic skin, airbrushed AI face, cheap neon cyberpunk, oversaturated magenta-cyan cliché, goofy Cthulhu tentacles, fleshy gore monster, letterboxing black bars, text, subtitles, watermark, UI, HUD, speech bubbles, signature, blurry, deformed hands, extra fingers (except ill_m2_06 seven-fingered ice handprints)
```
> **特别 QA 备注**：仅第 12 张 **`ill_m2_06_frost_abyss_seven_fingers`** 剧情设定为冰层下的“七指反向手印”，生成该张时务必**从负向词中移除 `extra fingers`**，以免冲突！

---

## 第一部分：序章与第一幕核心插画（6 张）

### 01｜`ill_m0_01_blind_ring_opening` — 死寂零号盲环开场
* **目标输出路径**：`assets/illustrations/prologue/ill_m0_01_blind_ring_opening.png`｜**优先级**：`P0`
* **出现节点**：序章 · 开场序幕《死星之音》（配合冷白等宽旁白字幕逐行淡入）
* **导演镜头与光影**：极宽广的太空史诗冷色调长焦远景。直径 18 公里的漆黑死寂巨环“零号盲环”半掩于冰冷星尘中，背靠一颗苍白衰退的黄白主序星，环内是一片吞噬希望的绝对虚无；画面极前景边缘有一艘几乎小成针尖的民用旧货船亮着微弱暖黄航行灯缓缓掠过。底部 18% 沉入深邃纯黑深空留白。
* **英文 Prompt (`1920x1080`)**：
```text
Monumental cinematic photorealistic dark hard sci-fi opening film still, aesthetic of Interstellar, Dune, and Alien (1979), shot on 35mm anamorphic lens. Suspended silent and lifeless in the upper two-thirds of deep cold space hangs "Blind Ring Zero"—an 18-kilometer-wide ancient dead circular star gate built of matte pitch-black weathered megastructure alloys and scarred colossal buttresses, completely powered down after two centuries of abandonment. Thin veils of cold grey interstellar dust drift across its dark lifeless silhouette, dimly backlit by a pale, slowly fading yellow-white star off to the upper-left, casting razor-thin silver rim light along the gate's inner rim. Inside the giant ring gapes only empty cold darkness. Far in the upper-right foreground, a microscopic battered freighter with a single tiny warm amber beacon drifts past, underscoring crushing astronomical loneliness. Crisp cinema film grain, muted cold steel-and-ash palette, bottom 18% of frame composed as deep pitch-black low-contrast negative space for opening narration subtitles, zero UI, 8k, --ar 16:9
```

---

### 02｜`ill_m0_02_null00_reversed_bridge` — `NULL-00` 逆转的七宇航服舰桥
* **目标输出路径**：`assets/illustrations/prologue/ill_m0_02_null00_reversed_bridge.png`｜**优先级**：`P0`
* **出现节点**：序章 · `M0-2《来自未来的黑匣子》` 节点 D（逆转的舰桥最高潮）
* **导演镜头与光影**：1979《异形》×《黑洞表面》级幽闭恐惧中景镜头。崭新得毫无两百年尘埃的零重力旧帝国勘探船舰桥内，七具银灰色旧式宇航服端正系在座椅里，不透明镀金面罩齐刷刷面向漆黑全景舷窗；惨绿老式 CRT 屏幕照亮违背惯性向舰桥倒流的悬浮冷凝水珠；中央桌面敞开的装甲黑匣子里不是芯片，而是散发极其微弱幽光的**苍白钙化神经束**；前景两道登船手电冷光柱划破尘埃。底部 18% 为深暗倾斜甲板阴影。
* **英文 Prompt (`1920x1080`)**：
```text
Chilling cinematic photorealistic dark sci-fi horror interior film still, aesthetic of Alien (1979), Event Horizon, and Blade Runner 2049, 35mm anamorphic cinematography. Inside the silent zero-gravity bridge of an impossibly pristine 200-year-old silver-grey Imperial deep-space survey ship ("NULL-00"). Seven vintage metallic silver-grey spacesuits sit eerily upright strapped neatly into crew chairs, their opaque reflective gold-tinted helmet visors all turned silently toward the pitch-black panoramic viewport as if watching a vanished sunrise. Harsh sickly pale-green light from an old recessed CRT command console illuminates dozens of glistening spherical condensed-water droplets drifting backward against inertia through the air. On the center desk sits an opened armored lead-alloy black box revealing faintly pulsing, dry calcified pale-white organic neural filaments instead of microchips. Two stark cold flashlight beams from unseen boarders cut diagonally through suspended dust motes. Claustrophobic existential dread, authentic brushed steel and scratched glass reflections, bottom 18% composed as dark shadowed deck floor negative space for subtitles, 8k, --ar 16:9
```

---

### 03｜`ill_m1_03_cinder_b_spire_graffiti` — 灰烬 B 区满墙倒悬白塔涂鸦宿舍
* **目标输出路径**：`assets/illustrations/act1/ill_m1_03_cinder_b_spire_graffiti.png`｜**优先级**：`P0`
* **出现节点**：第一幕 · `M1-3《白塔之梦》` 阶段 2（封锁的灰烬四号 B 区矿工集装箱宿舍勘查）
* **导演镜头与光影**：压抑窒息的集装箱蜂巢矿工寝室中远景。焊死的生锈铁皮舱壁、冰冷双层铁架床与天花板铆钉上，被数百双手用黑机油、灰白铅盐粉渣与带血指甲密密麻麻画满了成百上千座线条精确得令人发毛的**倒悬白色尖塔**；一盏悬垂闪烁的廉价暖黄钠灯斜照在翻倒的铁床与地上摔裂却齐齐停在 `03:17` 的廉价电子表上，空气飘着灰白铅尘。前景底部 18% 压暗成幽闭走廊阴影。
* **英文 Prompt (`1920x1080`)**：
```text
Haunting cinematic photorealistic sci-fi horror interior still, visual style of Dead Space, Se7en, and The Expanse, shot on 35mm cinema lens. Inside an abandoned, claustrophobic shipping-container miner dormitory ("Sector-B" of Cinder-IV Mining Hub) coated in a fine pale frost of grey lead-salt dust. Every inch of the rusted corrugated steel walls, iron bunk beds, lockers, and low riveted ceiling is obsessively covered in hundreds of overlapping, geometrically precise drawings of a downward-pointing inverted white spire—scrawled frantically in black machine oil, chalky salt dust, and scratched deeply into bare steel by bare fingernails. A single flickering, dingy warm-amber overhead sodium cage-lamp swings slightly, casting hard unsettling shadows across rumpled grey blankets, discarded dusty mining helmets, and a cracked cheap wristwatch lying on a metal locker edge. Cold blue-white flashlight glow creeps in from the open airlock doorway on the left. Palpable mass-delusion dread, hyper-realistic grimy industrial steel and dust particles, bottom 18% shadowed dark floor safe zone for subtitles, 8k, --ar 16:9
```

---

### 04｜`ill_m1_04_seventeen_miners_procession` — 十七名矿工真空朝圣队列
* **目标输出路径**：`assets/illustrations/act1/ill_m1_04_seventeen_miners_procession.png`｜**优先级**：`P0`
* **出现节点**：第一幕 · `M1-3《白塔之梦》` 阶段 3（黑礁边缘“白塔异常点”遭遇失踪矿工与苍白回波）
* **导演镜头与光影**：寂静到令人窒息的超现实硬科幻太空广角剧照。漆黑小行星碎石带深处，十七名身着笨重褪色赭黄旧矿用气压服的人类矿工——无推进器、无绳索、面罩结满冰霜——违背一切惯性笔直排成一条庄严寂静的直线朝圣队列悬浮于真空之中，所有右臂齐刷刷缓缓抬起指向远方黑礁暗空里一道极细微垂直扭曲星光的透明引力折痕（如隐形倒悬白塔）；前景右侧玩家侦察舰冰冷探照灯柱扫过冰尘，照亮这支令人毛骨悚然的死寂纵队。底部 18% 为深暗陨石剪影暗区。
* **英文 Prompt (`1920x1080`)**：
```text
Profoundly haunting cinematic photorealistic cosmic-horror space film still, aesthetic of Arrival, Interstellar, and Alien, 35mm anamorphic lens. Deep inside a shadowy jagged asteroid field dimly rim-lit by a distant dying orange star and faint bruised violet-black mist, seventeen lone human miners in bulky, worn ochre-grey industrial mining spacesuits float silently in empty vacuum—no shuttles, no jetpacks, no tethers. Defying all physical inertia, they hang perfectly aligned in a solemn, arrow-straight ceremonial procession facing outward into the dark abyss, their heavily frosted helmet visors tilted upward and raised gloved arms all pointing simultaneously toward a subtle, terrifying vertical gravitational lensing shimmer distorting distant starlight into the ghostly outline of an invisible inverted spire. From the upper-right foreground, stark cold-white searchlight beams from an unseen scout frigate slice through drifting ice crystals, illuminating the calm, horrifying procession. Pure existential loneliness and awe, bottom 18% dark shadowed asteroid void for subtitles, 8k, --ar 16:9
```

---

### 05｜`ill_m1_05_k19_sophia_typewriter` — K-19 孤站索菲亚与机械打字机
* **目标输出路径**：`assets/illustrations/act1/ill_m1_05_k19_sophia_typewriter.png`｜**优先级**：`P0`
* **出现节点**：第一幕 · `M1-4《逃亡学者》` 阶段 3（登陆黑礁 K-19 孤站初遇叛逃工程师索菲亚·陈）
* **导演镜头与光影**：紧张写实的电影双光色冲突中景镜头（《银翼杀手 2049》灯光美学）。残破黑暗且冒着青烟的 K-19 中控机房内，地上全是被人用大锤与焊枪砸毁冒火花的珍珠白三曜服务器残骸；34 岁东亚女工程师**索菲亚·陈**从半透明防静电塑料帘布后半蹲戒备探身，脸上戴着厚重的**防折射铅玻璃护目镜**、身穿沾灰贴黑胶带的破旧白实验服，右手举起一把沉重老式工业射钉枪戒备瞄准镜头斜前方，左臂死死护着一台冰冷沉重的**老式机械打字机与散落的纯棉打孔纸带**；闪烁的紧急红灯与破碎舷窗外黑礁蓝白矮星冷光在她脸上劈出惊人的戏剧明暗对比。底部 18% 压暗成杂乱电缆阴影。
* **英文 Prompt (`1920x1080`)**：
```text
Tense cinematic photorealistic sci-fi thriller film still, aesthetic of Blade Runner 2049 and Arrival, shot on 50mm anamorphic cinema lens. Inside the ruined, smoky server control room of abandoned Relay Station K-19, littered with smashed pearl-white corporate terminals sparking with dying electrical arcs and drifting ash. Emerging defensively from behind translucent ribbed anti-static plastic curtains, Dr. Sophia Chen—an exhausted, fiercely alert 34-year-old East Asian chief engineer with tousled dark hair tied back, wearing thick heavy anti-refraction leaded-glass goggles over her eyes and a dirt-streaked white lab coat patched with matte black insulation tape over a dark EVA under-suit—aims a heavy weathered industrial nail-gun defensively toward the left foreground while clutching a bulky antique mechanical typewriter and a bundle of punched paper tapes tightly against her chest. Dramatic chiaroscuro dual-lighting: pulsing crimson emergency strobes from behind clashing against piercing cold blue-white dwarf-star light streaming through a cracked viewport. Hyper-realistic skin texture, dust motes, authentic industrial decay, bottom 18% dark cluttered cable foreground shadow for subtitles, 8k, --ar 16:9
```

---

### 06｜`ill_m1_06_liquidator_rift_blockade` — 清算号折隙封锁战
* **目标输出路径**：`assets/illustrations/act1/ill_m1_06_liquidator_rift_blockade.png`｜**优先级**：`P0`
* **出现节点**：第一幕 · `M1-4《逃亡学者》` 阶段 4（第一幕关底 Boss 战：马库斯·克莱恩“清算号”折隙封锁）
* **导演镜头与光影**：极高精度的 3A 太空实景战舰电影动作大场面（《EVE Online》×《家园 3》）。前景右侧是伤痕累累、开火喷吐橙红实弹火舌的人类玩家护卫/巡洋舰编队正从残破的 K-19 孤站泊位强行突围；正前方一道优雅而致命的电青-瘀紫六边形空间相位裂隙无声撕裂黑礁碳尘——马库斯·克莱恩的特装三曜折光级驱逐舰**“清算号”**（无缝哑光黑曜石与拉丝冷银流线双体、无外露炮塔、船首张开锋锐半透明电青六边形能量护盾 `#5CE6FF`）率两艘纯白棱镜级无人护卫与数十架拖曳青色细光尾迹的白色锋刃自动战斗无人机，如外科手术刀般冷酷封死全部逃生航道！底部 18% 为深暗碳尘阴影区。
* **英文 Prompt (`1920x1080`)**：
```text
High-stakes cinematic photorealistic hard sci-fi space battle film still, AAA aesthetic of EVE Online, Homeworld 3, and The Expanse, 35mm widescreen cinema lens. Outside the battered half-derelict Relay Station K-19 amidst swirling dark charcoal carbon-dust reefs backlit by a harsh blue-white dwarf star, "The Liquidator"—Tri-Helix Corp's predatory special-ops stealth destroyer—emerges silently from a shimmering geometric cyan-and-violet phase-space rift directly blocking the escape lane. Sculpted in razor-sleek seamless matte obsidian-black and cold brushed-silver ceramic composite with ZERO bulky gun turrets and flush glowing plasma emitters, it projects a crisp translucent hexagonal electric-cyan directional energy shield (#5CE6FF) across its bow, flanked by two sleek pure-white unmanned Prism escort frigates and a disciplined swarm of dozens of razor-thin white autonomous combat drones carving bright cyan light trails through dark dust. In the upper-left midground, a scarred utilitarian player cruiser fires defiant orange-white kinetic autocannon tracers as it breaks away from the station. Razor-sharp photorealistic metallic reflections, volumetric dust light, bottom 18% dark carbon-dust negative space for subtitles, 8k, --ar 16:9
```

---

## 第二部分：第二幕核心插画（6 张）

### 07｜`ill_m2_01_broken_span_gasp_alley` — 旧枢断桥港喘息巷与四层天穹
* **目标输出路径**：`assets/illustrations/act2/ill_m2_01_broken_span_gasp_alley.png`｜**优先级**：`P0`
* **出现节点**：第二幕中枢 / 首次深入旧枢星系·断桥港底层“喘息巷”夜市与抬头仰望四层垂直巨城奇观
* **导演镜头与光影**：星际九龙城寨 ×《银翼杀手 2049》级震撼垂直仰拍大景！前景中层是狭窄潮湿、头顶垂满冷凝水冷却管与偷接电线的“喘息巷”夜市：热腾腾白雾从铁皮大排档蒸腾而起，身着灰褐工装的搬运工排队刷黄铜“氧气计费闸机”、拐角守灯济贫堂亮着温暖黄铜油灯；沿着两旁直插上空的数千层废弃集装箱铁皮棚户抬头仰望，中空高悬着十二艘被钢缆吊起的巨型商船，最顶端遥不可及的玻璃天穹处，洁白耀眼的“白金清算廊桥”如神国般俯瞰人间！极强阶级视觉冲击与滚烫凡人烟火气。底部 18% 压暗成湿滑铁格栅通道阴影。
* **英文 Prompt (`1920x1080`)**：
```text
Breathtaking cinematic photorealistic sci-fi vertical megacity film still, Kowloon Walled City in space meets Blade Runner 2049 and The Expanse, dramatic wide-angle upward perspective on 24mm anamorphic lens. Standing inside "Gasp Alley", the cramped steel-grate night market of the suspended Rib-Slums inside Broken-Span Megaport: weary spaceport laborers in grease-stained grey work overalls gather around steaming iron food stalls selling sizzling algae-cake and glowing mushroom skewers under warm amber sodium lamps, beside a weathered brass oxygen-meter toll gate and a tiny Order-of-the-Wick soup kitchen glowing with a solitary steady oil lantern. Towering miles upward above the narrow humid chasm rise thousands of stacked, rusted shipping-container slums draped in dripping condensation pipes and tangled power cables; higher still hang the colossal silhouetted hulls of twelve retired cargo freighters suspended on giant cables; and at the impossibly distant dizzying zenith gleams the sterile, pristine white-and-glass Tri-Parity Skybridge glowing cold pale gold like an unreachable heaven. Rich atmospheric steam, lived-in human warmth amid vertical industrial oppression, bottom 18% dark wet iron-grate shadow safe zone for subtitles, 8k, --ar 16:9
```

---

### 08｜`ill_m2_02_salt_cairn_letters` — 盐冢晶体家书古战场
* **目标输出路径**：`assets/illustrations/act2/ill_m2_02_salt_cairn_letters.png`｜**优先级**：`P0`
* **出现节点**：第二幕 · 中环盐冢星系“百舰尸阵”废墟探索（铁幕补给舰“渡鸦-09”外漂浮的三百封镇静铅盐结晶家书）
* **导演镜头与光影**：极度诗意悲壮的太空静物与宏大残骸并置电影镜头。背景是盐冢星系暗红衰老恒星余晖下，数十艘长达数公里的铁幕铁律级与三曜螺旋级百年战舰残骸如巨型墓碑般斜插在纯白铅盐晶簇小行星矿带中；近景中，一艘从腰部被主炮折断的暗灰帝国补给舰破口外，成百上千张被薄薄一层银白镇静铅盐细晶完美封存的泛黄防辐射信纸，凝固成一条寂静缓旋的银白纸片星河；前景左侧一艘小型勘探穿梭机的暖白探照灯轻柔扫过近处几张泛着盐霜结晶光泽的飘浮手写家书（严禁出现可读乱码文字，保持自然模糊笔迹肌理）。底部 18% 暗色残骸剪影安全区。
* **英文 Prompt (`1920x1080`)**：
```text
Poetic heartbreaking cinematic photorealistic hard sci-fi space film still, aesthetic of Interstellar, Dune, and Homeworld 3, 35mm cinema lens. Deep inside the ancient Salt-Cairn battlefield bathed in the dim, melancholic dark-crimson light of an aging red-orange dwarf star: colossal shattered husks of century-old brutalist iron dreadnoughts and sleek broken white corporate cruisers jut like silent tombstones out of jagged, frost-white crystalline Calm-Salt asteroids. Drifting silently out of the sheared mailroom hull breach of a broken grey supply vessel stretches a haunting, frozen 800-meter river of hundreds of delicate yellowed synthetic paper letters suspended motionless in zero gravity—each sheet delicately frosted with sparkling micro-crystals of silver-white Calm-Salt preserving them forever outside of time. In the upper-left midground, the soft warm searchlight beam of a tiny approaching exploration shuttle illuminates floating salt-frosted sheets turning gently in the dark-red starlight, with only faint blurred illegible ink lines visible on the paper grain. Profound quiet grief and beauty, bottom 18% dark shadowed hull debris negative space for subtitles, 8k, --ar 16:9
```

---

### 09｜`ill_m2_03_alpha_smiling_cafeteria` — 阿尔法黑站微笑结晶雕像食堂
* **目标输出路径**：`assets/illustrations/act2/ill_m2_03_alpha_smiling_cafeteria.png`｜**优先级**：`P0`
* **出现节点**：第二幕 · `M2-5《微笑的船坞》` 阿尔法黑站区域 2（三十四具微笑黑曜石结晶雕像食堂）
* **导演镜头与光影**：全游戏最令人脊背发凉的高冷心理恐怖名场面！一尘不染、光洁雪白的无菌现代化三曜企业餐厅内，冷白顶灯微弱闪烁，精致的白色长桌与镀铬餐椅旁端坐着数十具由人类工程师瞬间转化而成的**光滑半透明漆黑多面体黑曜石结晶雕像**——有人端着凝成黑晶刺的咖啡杯，有人正起身推椅——最毛骨悚然的是：**全部漆黑雕像头颅违背坐姿精准向右偏转 37 度齐刷刷“望”向右侧厚金属墙后的干船坞，且每一张半透明黑晶面孔的嘴角都挂着完全一致、冰冷安详的诡异微笑**；前景左侧一名身着厚重铅衬宇航服的登站探索者僵立在玻璃门边，身后拖着一根粗铜硬线。底部 18% 为洁白地板投下的深暗前景暗影。
* **英文 Prompt (`1920x1080`)**：
```text
Deeply unsettling cinematic photorealistic sci-fi psychological horror film still, aesthetic of Annihilation, Prometheus, and Blade Runner 2049, shot on 35mm anamorphic lens. Inside the spotlessly sterile, brightly lit pearl-white corporate cafeteria of Alpha Site—sleek seamless white long tables, chrome chairs, espresso counter, pristine clinical architecture under flickering cold fluorescent ceiling strips. Seated naturally throughout the dining hall are dozens of eerie human figures transformed completely into smooth, faceted, semi-translucent pitch-black obsidian crystal statues—some still holding coffee mugs whose spilled liquid froze mid-air into jagged black crystal shards. With bone-chilling uniformity, every single obsidian-crystal head is twisted unnaturally 37 degrees to the right toward the thick armored bulkhead separating the drydock, and every dark crystalline face wears the exact same serene, gentle, terrifying smile. In the far left midground stands a tense human explorer in a bulky lead-lined EVA suit trailing a thick physical copper hardline cable, frozen in silent horror. Zero blood, zero gore—pure sterile uncanny terror. Bottom 18% shadowed low-contrast foreground floor for subtitles, 8k, --ar 16:9
```

---

### 10｜`ill_m2_04_babel_drydock_awakening` — 巴别号干船坞苏醒
* **目标输出路径**：`assets/illustrations/act2/ill_m2_04_babel_drydock_awakening.png`｜**优先级**：`P0`
* **出现节点**：第二幕 · `M2-6《巴别号降临》` 开场震撼演出（干船坞磁力卡扣释放，巴别号破壳苏醒）
* **导演镜头与光影**：透过悬空百米干船坞控制塔弧形防爆玻璃（或紧贴干船坞巨口外侧）的超广角仰拍史诗镜头。长达两公里的阿尔法黑站纯白三螺旋开放干船坞闸门无声滑裂，三条断裂回弹的赤红重型磁力拘束悬臂迸发火花；船台中央，禁忌原型主力舰**“巴别号（The Babel）”**在无引擎点火状态下自行悬浮升起——它原本优雅对称的三曜无菌白陶瓷流线外甲正被无形巨力从内部撑裂、数十块装甲板呈诡异几何悬停态飘浮于骨架之外，敞开的舰体中央露出**三道违背透视法则互锁逆转的巨大黑曜石星环**与环心脉动的紫金棱晶梦核，亿万点幽蓝绿与紫金相位光尘如逆流大雪升腾！底部 18% 为控制塔深暗钢架暗影区。
* **英文 Prompt (`1920x1080`)**：
```text
Monumental cinematic photorealistic cosmic sci-fi awe film still, visual fusion of Dune, Arrival, and EVE Online, 24mm anamorphic widescreen shot. Inside the cavernous two-kilometer open-frame electromagnetic drydock ("The Babel Cradle") of Alpha Site opening into the bruised violet twilight of twin compact stars, massive severed red magnetic mooring arms recoil in showers of white sparks as the forbidden prototype dreadnought "The Babel" levitates silently off its cradle without thruster flame. Its originally sleek, seamless pearl-white Tri-Helix ceramic hull plates have split apart from within, dozens of heavy white armor slabs hovering in eerie detached geometric formation around the core—exposing three colossal, interlocking pitch-black obsidian rings rotating against perspective around a pulsing, inverted violet-gold prismatic dream-core (#6A2C91 / #D4AF5A). Millions of shimmering pale teal-and-violet phase-light dust motes drift upward like reverse snowfall out of the fractured hull. Tiny silhouetted figures watch from a dark glass control gallery far to the upper-left for staggering megaship scale. Bottom 18% deep dark structural gantry shadow for subtitles, 8k, --ar 16:9
```

---

### 11｜`ill_m2_05_corridor_ark_baby_pod` — 回廊方舟 0.4% 电量小安娜生日婴儿舱
* **目标输出路径**：`assets/illustrations/act2/ill_m2_05_corridor_ark_baby_pod.png`｜**优先级**：`P0`
* **出现节点**：第二幕 · 回廊星系方舟-04“晨星保育舰”探索微观高光（全作最催泪道德抉择瞬间）
* **导演镜头与光影**：极度克制、细腻直击泪腺的电影静谧特写中景。结满两百年白霜的方舟幽暗圆弧家庭休眠舱室内，微弱应急绿光与婴儿舱即将耗尽的脆弱暖琥珀色心跳指示灯交织；中景中央是第 402 号微型透明低温婴儿舱，隔着薄薄霜雾，隐约可见里面裹在褪色鹅黄色绒毯里、怀抱少了一只纽扣眼毛绒小熊、微皱眉头的三岁小女孩安详沉睡；舱盖微亮的小状态灯呈残血微光，舱壁外用老化医用胶布歪斜贴着两张皱巴巴的旧手写纸条；左侧冷霜阴影里漂浮着几只瘪掉的褪色彩色生日气球、几粒失重冻住的奶油碎屑与一只停摆的发条八音盒。底部 18% 为冰霜深暗地面阴影。
* **英文 Prompt (`1920x1080`)**：
```text
Devastatingly tender cinematic photorealistic sci-fi drama film still, visual aesthetic of Interstellar, Children of Men, and Alien, shot on 50mm anamorphic cinema lens. Inside the frost-encrusted, zero-gravity family cryo-prep hall of the derelict 200-year-old Imperial Sleeper Ark-04 ("Morningstar Nursery"). Dim cold emergency teal lighting washes across frozen walls, while in the center a solitary miniature transparent infant cryo-pod flickers with a fragile, dying warm-amber low-battery indicator light. Through thin crystalline frost on the curved glass dome, a sleeping three-year-old toddler wrapped snugly in a faded pale-yellow fleece blanket peacefully clutches a worn plush teddy bear missing one button eye, brows slightly furrowed as if in a chilly nap. Taped crookedly to the frosted glass exterior with dried medical tape are two fragile, wrinkled hand-scribbled paper notes. In the shadowed air beside the pod float seven deflated, faded birthday balloons, tiny frozen crumbs of white cake suspended motionless in time, and an antique wind-up music box on a folding table. Quiet aching humanity in sub-zero silence, ultra-authentic ice crystals and worn textiles, bottom 18% dark frosted floor shadow for subtitles, 8k, --ar 16:9
```

---

### 12｜`ill_m2_06_frost_abyss_seven_fingers` — 霜渊冰下两万米七指手印
* **目标输出路径**：`assets/illustrations/act2/ill_m2_06_frost_abyss_seven_fingers.png`｜**优先级**：`P0`
* **出现节点**：第二幕 · 静水星系“霜渊”行星北极“零度穹顶”旧帝国科研站遗址探索（冰下两万米非人巨构预告）
* **导演镜头与光影**：幽闭、冰冷彻骨的深渊地质恐怖中景镜头。半塌废弃的“零度穹顶”极地钻井观测室内，厚重透明湛蓝高压冰板地板下方是一望无际的墨黑两万米液态深海；右侧锈断的旧深潜器吊缆旁，一台靠地热发电微弱闪烁的复古绿色声呐绘图仪屏幕上清晰绘出一道海底平坦盆地尽头拔地而起的完美光滑垂直巨墙；**视觉绝对焦点**：探索者手电筒冷白光束打向脚下三米厚的透明坚冰内部——清清楚楚冻着一排由**冰层下方朝上拍打出来**的修长诡异白霜印痕，每个掌印皆清晰分明地拥有**七根细长且关节微妙反向弯曲的手指**，笔直排成一线一路延伸进黑暗的穹顶卧室走廊下方！底部 18% 为深暗冰影暗角。
* **英文 Prompt (`1920x1080`)**：
```text
Bone-chilling cinematic photorealistic deep-ocean sci-fi horror film still, aesthetic of The Abyss, Arrival, and The Thing, shot on 35mm cinema lens. Inside the abandoned, frozen sub-zero geothermal observatory floor of "Dome-Zero" atop the ice planet Frost-Abyss. A harsh beam from a lone explorer's heavy industrial flashlight sweeps across a thick, translucent sapphire-blue glacial ice floor sealing a pitch-black 20-kilometer abyssal ocean directly beneath. Frozen deeply inside the clear solid ice from underneath—pressed upward from the dark water below—extends a chilling straight row of pale, slender handprint impressions marching directly toward the shadowed dormitory corridor: each eerie elongated handprint unmistakably bears seven thin, delicately reverse-jointed fingers pressed flat against the under-ice. In the upper-right dark midground beside a rusted broken bathyscaphe winch cable, a faintly glowing green vintage thermal-powered sonar plotter screen displays a stark vertical geometric wall rising abruptly from a flat abyssal seabed. Extreme tactile glacial ice refraction, frozen breath vapor, quiet ancient non-human dread, bottom 18% dark shadowed blue-black ice foreground safe zone for subtitles, 8k, --ar 16:9
```
> **QA 提醒**：生成本图 `ill_m2_06_frost_abyss_seven_fingers` 时，务必使用不含 `extra fingers` 的负向词，并人工查验掌印是否为清晰诡异的“七指修长冰印”，无任何卡通或血肉感。

---

## 第三部分：第三幕核心插画（6 张）

### 13｜`ill_m3_01_blind_ring_breach_pendulum` — 零号盲环撕裂苍白裂口与半毁钟摆站
* **目标输出路径**：`assets/illustrations/act3/ill_m3_01_blind_ring_breach_pendulum.png`｜**优先级**：`P0`
* **出现节点**：第三幕 · `M3-1《擅启之门》` 阶段 2（强启星门失控引发全星区总崩溃奇观）
* **导演镜头与光影**：末日级太空灾难奇观宽银幕全景！曾经死寂的 18 公里“零号盲环”正中央，现实空间像被无形巨指捅破的湿纸般绽开一道直径数百公里、狂暴喷吐苍白死雾 `#CBD2D9` 与紫黑星尘 `#5C2E91` 的**非欧裂口（The Pale Breach）**，周围星光诡异螺旋弯曲，后方苍白恒星一道暗红日珥正被裂口抽吸拉扯；中景左侧宏伟的黄铜钛合金陀螺仪**钟摆站**下半截科研环带如揉皱的锡箔纸般向内折叠解体、无数碎舱段无声悬浮，几艘微小的苍白回波残影舰正从裂口爬出，与前景紧急迫近救援的人类舰队形成撕裂般的灾难张力！底部 18% 为深暗破碎残骸暗区。
* **英文 Prompt (`1920x1080`)**：
```text
Apocalyptic cinematic photorealistic hard sci-fi catastrophe panorama, aesthetic of Interstellar, Dune, and Homeworld 3, 24mm anamorphic widescreen still. In the Echo System, the colossal 18-kilometer black ring of "Blind Ring Zero" is tearing reality open: instead of a clean blue portal, its hollow center has ruptured like wet paper into a terrifying jagged non-Euclidean rift ("The Pale Breach") hemorrhaging blinding plumes of pale ghost-white mist (#CBD2D9) and bruised abyssal-violet stardust (#5C2E91), violently warping surrounding starlight into dizzying gravitational spirals while siphoning a thin crimson plasma prominence directly off the dying star behind it. In the left midground, the intricate brass-and-titanium gyroscope architecture of "Pendulum Station" is catastrophically half-destroyed—its entire lower ring crumpled inward like crushed foil into silent floating geometric fragments glittering with dying tiny cabin lights and venting white plumes of liquid Calm-Salt. Eerie translucent Pale Echo phantom silhouettes emerge from the rift as tiny battered human rescue warships charge toward the collapsing upper hub. Overwhelming cosmic catastrophe, bottom 18% dark void and silhouette debris for subtitles, 8k, --ar 16:9
```

---

### 14｜`ill_m3_02_broken_span_six_faction_summit` — 断桥港六大派系紧急峰会
* **目标输出路径**：`assets/illustrations/act3/ill_m3_02_broken_span_six_faction_summit.png`｜**优先级**：`P0`
* **出现节点**：第三幕 · `M3-2《检疫令全面苏醒与星区烽火》` 阶段 2（旧枢·断桥港圆顶大议厅六大势力合纵连横摊牌）
* **导演镜头与光影**：《沙丘》×《奥本海默》式冷峻史诗政治群像宽银幕戏剧构图！原初帝国废墟改建的断桥港残破巨型玻璃圆顶议政大厅内，穹顶外泛着病态灰红暮光的衰变恒星下密布数以千计逃荒难民船灯火；环形全息战略巨桌正中央投射出全沉渊 21 星系危急星图与三把密钥标位，**六方巨头剑拔弩张围桌对峙**——左前身着硬挺铁灰大衣、左臂沉重义肢砸在桌上的**斯特恩元帅**与冷峻疤脸**维克托·哈洛**；左后缠着铅灰布条、手持青铜权杖的枯瘦**伊莱亚斯·沃德大司铎**与苦行袍**马修斯修士**；右前炭白高领无缝制服、左眼微闪紫金星环冷静举手反驳的**埃琳娜·万斯**；右后披深酒红镶金丝绒大衣甩出货单冷笑的**赛琳娜·维恩**；正中走上投影台、紧抱一摞纯棉打孔纸带据理力争的**索菲亚·陈**！各方荷枪卫兵与浮空全息账本在暗影立柱间形成令人屏息的火药桶张力。底部 18% 为深暗大厅石砖与会议桌底暗影区。
* **英文 Prompt (`1920x1080`)**：
```text
Dramatic monumental cinematic photorealistic sci-fi political thriller still, visual style of Dune (2021), Oppenheimer, and Blade Runner 2049, 35mm anamorphic widescreen ensemble framing. Inside the colossal ruined-Imperial glass-domed Grand Council Chamber atop Broken-Span Megaport—through towering cracked overhead skylights looms a sickly dim ash-crimson dying star and swarms of refugee ship lights outside. Gathered around a huge circular steel table projecting a glowing pale-cyan holographic star-sector crisis map stand the fiercely clashing leaders of six desperate factions: on the left, a scarred silver-haired Iron Directorate marshal with a heavy mechanical left arm slamming the table beside stern gunmetal-coated inquisitor Harlowe, backed by an austere gaunt blindfolded Order-of-the-Wick high priest gripping a tarnished bronze staff in heavy lead robes; on the right, cold corporate director Elena Vance in an immaculate sterile charcoal-and-white tailored uniform with a tiny eerie violet-gold ring glinting in her left eye calmly countering them, beside the sharp-eyed Syndicate matriarch Serena Vane in a gold-trimmed deep burgundy velvet cape; standing resolute at the center projection console, Dr. Sophia Chen holds thick punched paper tapes presenting the final lifeline. Armed armored guards lurk among towering brutalist pillars under moody chiaroscuro shafts of dying starlight. Authentic lived-in faces and fabrics, bottom 18% dark shadowed conference table edge and chamber floor safe zone for subtitles, 8k, --ar 16:9
```

---

### 15｜`ill_m3_03_ironclad_zero_amber_salute` — 熄星坟场铁誓初号重启琥珀灯敬礼
* **目标输出路径**：`assets/illustrations/act3/ill_m3_03_ironclad_zero_amber_salute.png`｜**优先级**：`P0`
* **出现节点**：第三幕 · `M3-3B《密钥二：铁血之锚》` 第三/四幕（三体死星下外部输血重启“铁誓初号”，两百年琥珀灯重明与冰封舰桥五千先烈最后敬礼）
* **导演镜头与光影**：极具历史重量与军人悲壮美学的双层视觉叙事镜头（主体为外部宏大重燃与舷窗透视/舰桥肃穆意象）：漆黑极寒的三体炭黑死星阴影下，两艘渺小的人类巡洋舰牵起炽热发光的高压脐带供电缆插入长达 9.4 公里冰封巨舰**“铁誓初号”**的腹甲——沉睡两百年的暗灰重铆钢舰体骤然自舰艏至舰艉依次重新亮起一整排悲凉温暖的**老式琥珀色甲板照明灯（`#D99326`）**，震落漫天闪烁的宇宙冰霜尘晶；透过正前方宏大冰结的主舰桥观景穹顶微光，隐约可见深蓝礼服笔挺、静静端坐战位两百年的先烈官兵剪影，如同一场跨越两世纪的无声帝国军礼！底部 18% 为深暗极寒真空阴影区。
* **英文 Prompt (`1920x1080`)**：
```text
Deeply moving monumental cinematic photorealistic hard sci-fi film still, aesthetic of Interstellar, Dune, and Band of Brothers in space, 35mm anamorphic lens. Deep within the pitch-black sub-zero Dead-Star Necropolis beneath the faint dying crimson fissures of three colossal burned-out charcoal-black dead stars, the ancient 9.4-kilometer frost-entombed Imperial super-dreadnought "ISS Ironclad-Zero" awakens one final time. Two tiny human escort cruisers in the upper-right foreground feed glowing orange-white umbilical power cables into its frozen underside hull—sending a breathtaking sequential wave of lonely, solemn warm-amber vintage deck and bridge lights (#D99326) flickering back to life down its massive bowed, heavily riveted gunmetal flanks, shaking loose shimmering clouds of two-century-old cosmic frost crystals into the void. Through the towering lit armored bridge bay windows, the dignified distant silhouettes of ancient Imperial officers in neat dark naval uniforms remain upright at their frozen posts in an eternal silent military salute. Tragic heroism and overwhelming industrial scale, crisp volumetric rim light from amber lamps and dying star cracks, bottom 18% deep pitch-black void safe zone for subtitles, 8k, --ar 16:9
```

---

### 16｜`ill_m3_04_sophia_unmasked_pale_tide` — 索菲亚摘下铅玻璃护目镜直视苍白潮汐
* **目标输出路径**：`assets/illustrations/act3/ill_m3_04_sophia_unmasked_pale_tide.png`｜**优先级**：`P0`
* **出现节点**：第三幕 · `M3-3C《密钥三：潮汐之锚》` 第三幕（索菲亚·陈史诗个人蜕变高光时刻）
* **导演镜头与光影**：令人热泪盈眶的人物弧光巅峰电影中近景！摇晃且溅满电火花的旗舰舰桥/科研台内，宽大的舷窗外是整个宇宙物理常数正在融化的狂暴**紫金、乳白与病态暗金苍白潮汐漩涡**（远景中可见失控展开三重黑曜石星环的“巴别号”剪影）；画面核心，34 岁的**索菲亚·陈**亲手将那副她躲在后面整整两年的厚重防折射铅玻璃护目镜重重拍在身旁桌面上——**双目毫无遮挡，清澈、疲惫却燃烧着属于人类最纯粹理性的炽热火焰**，脸颊映满窗外狂暴紫金潮光却绝无半分疯狂异变，双手十指如疾风骤雨般用力敲击着那台接入了铜丝脉冲电缆的**老式机械打字机键盘**，纯棉打孔纸带在风口狂舞！底部 18% 为控制台深暗铁壳阴影区。
* **英文 Prompt (`1920x1080`)**：
```text
Triumphant emotionally charged cinematic photorealistic sci-fi character film still, visual style of Arrival, Interstellar, and Blade Runner 2049, shot on 50mm anamorphic lens. Inside a shaking, dimly lit starship CIC bridge filled with drifting dust and console sparks, overlooking a vast panoramic viewport consumed by the swirling, reality-melting violet-gold and luminous pale-white vortex of the Pale Tide—where the distant fractured silhouette of a three-ringed dark dreadnought pulses violently. Standing defiant in the center-right midground, Dr. Sophia Chen (34-year-old East Asian engineer, wearing her weathered taped-up white lab coat over a dark under-suit, hair loose and windswept) has just set her heavy leaded-glass protective goggles down firmly onto the steel console beside her. Unmasked for the first time, she gazes straight into the blinding violet-white cosmic storm with clear, exhausted, fiercely human dark eyes—NO glowing mutation, pure unbreakable intellect and courage—while her fingers fly furiously across the heavy metal keys of a jury-rigged antique mechanical typewriter wired with raw braided copper cables, streaming fluttering white punched paper tape into the air. Stirring clash of cold cosmic violet-gold backlight against warm human tungsten console glow, hyper-realistic skin pores and sweat, bottom 18% dark steel console shadow for subtitles, 8k, --ar 16:9
```

---

### 17｜`ill_m3_05_ossuary_mirror_fleet` — 白骨镜海遭遇未来镜像舰队
* **目标输出路径**：`assets/illustrations/act3/ill_m3_05_ossuary_mirror_fleet.png`｜**优先级**：`P0`
* **出现节点**：第三幕 · `M3-4《白骨镜海：死战未来的自己》` 阶段 2（水银镜海分开，迎面驶出 100% 同型苍白结晶未来镜像舰队）
* **导演镜头与光影**：全作最具超现实元叙事冲击力的对称对峙广角镜头！无边银白色水银微粒镜尘组成的太空镜宫之中，左右两支完全镜像对称的舰队隔着一道发光银色空间折镜死死对峙——画面左下近景是伤痕真实、装甲冷硬带暖黄舰桥灯火的玩家实舰主力编队；迎面穿过缓缓裂开的银白镜海幕墙而出的，竟是一支**船型、炮塔位与战损划痕 100% 镜像复刻、却通体覆满千年白霜与半透明苍白骨晶、炮口与尾焰渗出幽冷紫黑雪雾的“未来苍白回波镜像舰队”**，四周空间隐约悬浮着循环解体又倒放还原的半透明历史失踪残影船！底部 18% 为暗色水银阴影区。
* **英文 Prompt (`1920x1080`)**：
```text
Surreal haunting cinematic photorealistic cosmic-horror space standoff still, aesthetic of Interstellar, Solaris, and Homeworld 3, 28mm anamorphic wide lens. Deep inside "The Ossuary Mirror"—a vast, luminous cosmic hall of mirrors formed by shimmering silver mercury-dust clouds and fractured crystalline space-time reflections. Separating the frame diagonally, an imposing battle-scarred human capital fleet in dark weathered steel with warm amber bridge lights advances from the upper-left foreground—only to come face-to-face with an uncanny, 100% geometrically identical mirror-copy fleet emerging silently out of the parted silver mist on the right: the exact same hull silhouettes, weapon batteries, and battle scars, yet entirely petrified beneath pale frost-white crystalline calcification (#CBD2D9) with eerie cold abyssal-violet snow-mist bleeding from its gun muzzles and engines. Faint ghost-like translucent afterimages of ancient vanished ships shimmer frozen in endless looping fragments across the surrounding mercury clouds. Profound psychological uncanny dread, photorealistic reflections on metal and mirror dust, bottom 18% dark mercury-shadow negative space for subtitles, 8k, --ar 16:9
```

---

### 18｜`ill_m3_06_observatory_seventh_loop` — 盲目观测站全息工程师变脸第七次轮回
* **目标输出路径**：`assets/illustrations/act3/ill_m3_06_observatory_seventh_loop.png`｜**优先级**：`P0`
* **出现节点**：第三幕 · `M3-5《盲目观测站》` 阶段 3（全作终极双重反转——原初总工程师全息像素重组为“第七次轮回的你”）
* **导演镜头与光影**：史诗殿堂感与元叙事惊悚完美合一的巅峰构图！盲目观测站宏伟死寂的环形黑钨总控大殿中央，地面完全由厚重透明防辐射铅玻璃铺就——**脚下靴底三寸处仿佛直面深邃缓慢旋转的庞大紫黑色超级死星“无光之瞳”与苍白尘环**！中央三槽星盘总控台上已插入三把微光原初密钥；从台心升起的淡金与冷青全息光柱正处于震撼人心的 **0.1 秒像素故障变脸瞬间**：半边仍是两百年前满面油污与绝望的原初帝国老总工程师，另一半已伴随锐利扫描线精准重组成**身穿与前景背影玩家一模一样旧舰长夹克的“另一个你”**，神情平静得仿佛穿越了六次轮回！近景左右微隐老副官格雷与索菲亚僵立震惊的背侧剪影。底部 18% 为深暗紫黑透视死星地板暗角区。
* **英文 Prompt (`1920x1080`)**：
```text
Mind-bending monumental cinematic photorealistic sci-fi revelation film still, aesthetic of Blade Runner 2049, Interstellar, and Dune, 35mm anamorphic lens. Inside the colossal, silent circular dark-tungsten grand chamber of "The Blind Observatory", whose entire floor is thick transparent radiation-leaded glass revealing the terrifyingly vast, silent violet-black supermassive singularity ("The Lightless Eye") and its pale ghost-white dust iris rotating directly beneath the boots of human visitors. At the center stands an ancient bronze-and-lead three-slot astrolabe console holding three inserted glowing anchor keys, projecting a towering volumetric pale-gold and icy-cyan hologram caught mid-glitch in a chilling 0.1-second transformation: the left half of the holographic figure is an exhausted 200-year-old Imperial chief engineer in oil-stained uniform, fracturing via crisp digital interference bands into the right half—a calm, hauntingly composed doppelganger wearing the exact same weathered space-captain flight jacket as the silhouetted protagonist standing directly across the console, flanked by the stunned silhouettes of an older veteran officer and a female engineer. Awesome existential revelation, realistic reflections on glass floor, bottom 18% deep dark violet-black abyss beneath the glass floor safe zone for subtitles, 8k, --ar 16:9
```

---

## 第四部分：《沉渊众生相》与经典奇遇事件插画（8 张）

### 19｜`ill_vig_01_censor_love_poem` — 老焚书员的旧帝国情诗
* **目标输出路径**：`assets/illustrations/vignettes/ill_vig_01_censor_love_poem.png`｜**优先级**：`P1`
* **出现节点**：《沉渊众生相》第 03 篇《灰烬里的第五行诗》 / 铁誓·缄默塔档案终端事件
* **导演镜头与光影**：《银翼杀手》× 古典油画伦勃朗明暗对比的极致人间孤寂特写中景。缄默塔地下三层冰冷厚重的铸铁电弧焚化间内，驼背瘦削的铁幕老文官**赫尔曼**穿着严肃褪色的冷灰制服，手持长柄黑铁钳停在半空；他低下满是皱纹的疲惫脸庞，凝视着一枚刚从滚烫电弧炉口滑落、边缘微微焦卷的泛黄棉纸诗页，火炉内一千两百度的炽烈橘红余烬与飘散的金色火星在他眼中映出三十八年来唯一偷来的一瞬温柔——然而炉口翻卷的灰烬与火星深处，却隐隐透出一股令人微寒的空洞死寂。底部 18% 为深暗铸铁地面阴影。
* **英文 Prompt (`1920x1080`)**：
```text
Deeply atmospheric cinematic photorealistic sci-fi drama film still, Chiaroscuro lighting of Rembrandt meets Blade Runner 2049 and Dune, shot on 50mm cinema lens. Inside the stark, brutalist underground arc-furnace incinerator chamber beneath the Vault of Silence—raw riveted iron walls, heavy blast doors, cold industrial gloom. Hermann, a stooped, quiet 62-year-old Iron Directorate clerk with thinning grey hair and deeply lined face wearing a severe buttoned gunmetal-grey bureaucratic uniform, pauses motionless holding long black iron furnace tongs. Gently gripped in the tongs' tip—salvaged half a second from the roar—is a single water-stained, yellowed cotton paper page of an ancient pre-Silence poem, its corners curling and glowing orange from heat. Fiery molten-amber glow and swirling embers spill from the massive open iron furnace mouth on the right, illuminating a rare, heartbreaking flicker of wistful longing across the old censor's tired eyes, while eerie dark ash drifts upward in the warm drafts like silent whispered syllables. Tactile weathered iron, paper fiber, glowing sparks, bottom 18% dark iron floor shadow safe zone for subtitles, 8k, --ar 16:9
```

---

### 20｜`ill_vig_02_blind_vendor_blank_sky` — 断桥港卖空白蓝天明信片的瞎眼小贩
* **目标输出路径**：`assets/illustrations/vignettes/ill_vig_02_blind_vendor_blank_sky.png`｜**优先级**：`P0`
* **出现节点**：《沉渊众生相》第 12 篇《空白明信片上的蓝天》 / 断桥港常驻 NPC 与终局前夜泪点回访
* **导演镜头与光影**：全游戏最具人文温度的情感锚点剧照！断桥港阴冷潮湿、充满机油蒸汽与匆匆路人剪影的第七换乘钢铁阶梯口，一根滴着冷凝水的旧暖气管旁，蹲坐着一位穿着洗得泛白褪色**旧帝国蓝邮政马甲**的瘦弱瞎眼老头，双目覆着淡淡白翳却对着镜头露出一抹让冰冷钢铁长廊都仿佛变暖的慈祥微笑；他布满冻疮与皱纹的枯手正穿过昏黄钠灯光晕，向前景温柔递出一张**褪得空无一物、只剩泛黄发白空白纸面与边缘模糊旧帝国邮戳框的明信片**，脚边灰帆布上整齐码着用橡皮筋捆好的几摞旧卡纸。底部 18% 为油腻深暗铁格栅阴影。
* **英文 Prompt (`1920x1080`)**：
```text
Heartwarmingly poignant cinematic photorealistic sci-fi human-interest film still, aesthetic of Children of Men and Blade Runner 2049, shot on 50mm anamorphic cinema lens with shallow depth of field. At the bustling, grimy iron-grate transfer stairwell of Broken-Span Megaport, veiled in drifting warm radiator steam and the blurred rushing silhouettes of spaceport workers in the background, a frail, gentle elderly blind vendor squats beside a thick rusty heating pipe. Dressed in a faded, threadbare antique Imperial-blue postal vest over patched grey workwear, his milky sightless eyes face forward with a tender, luminous smile that warms the harsh steel corridor. Sitting neatly on a small spread of grey canvas beside him are rubber-banded stacks of antique postcards; with trembling weathered hands, he holds out a single yellowed, sun-faded vintage card toward the viewer—its face completely blank pale cream except for faint worn antique postage border marks, representing a forgotten blue sky. Warm nostalgic amber overhead lamp contrasting with cold blue-grey corridor steam, hyper-realistic human skin and worn cotton, bottom 18% dark oil-stained metal deck shadow for subtitles, 8k, --ar 16:9
```

---

### 21｜`ill_vig_03_miner_real_pencil` — 灰烬矿工的真铅笔
* **目标输出路径**：`assets/illustrations/vignettes/ill_vig_03_miner_real_pencil.png`｜**优先级**：`P0`
* **出现节点**：《沉渊众生相》第 04 篇《真木头壳的铅笔》 / 灰烬四号矿港 B-7 蜂巢宿舍背景高光
* **导演镜头与光影**：极致的父爱温情与瞬间透骨寒意的极致反差电影镜头！逼仄昏暗的灰烬四号“石棺格”钢衬小寝室内，身穿满是铅灰矿尘工装、刚推开气密门回家的矿工父亲老周僵硬停在门框阴影里——前景近处一角可见他那只沾满矿渣、**十片指甲已因职业病呈冷硬金属铅灰色**的颤抖大手垂在身侧；狭小窄床的薄被里，七岁小女孩丫丫蜷缩熟睡，小手还紧紧攥着那一截削得只剩半寸长、满是牙印的**天然浅色松木真铅笔**；然而顺着微弱门廊顶灯望向女孩头顶的四面暗灰铁壁与天花板铆钉之间，没有太阳和花朵，而是密密麻麻用石墨铅笔画满成百上千座精确得如同圆规绘出的**倒悬白色尖塔**！底部 18% 压暗成床底与地板暗影。
* **英文 Prompt (`1920x1080`)**：
```text
Hauntingly poignant cinematic photorealistic sci-fi horror drama film still, aesthetic of Parasite meets Alien and Dead Space, 35mm anamorphic lens. Looking into a tiny, cramped steel-lined "coffin-bunk" miner's cabin inside Cinder-IV Mining Hub. Standing frozen in silhouette at the open heavy rubber-sealed doorway on the left is an exhausted miner father in dusty work coveralls, one rough calloused hand visible with dull metallic lead-grey occupational-stained fingernails trembling at his side. Inside the dim cabin illuminated by a cold corridor spill light, his seven-year-old East Asian daughter sleeps peacefully curled under a thin grey blanket, her tiny hand still clutching a half-inch stub of a real pale pine-wood graphite pencil chewed at the end. Covering every single square inch of the dark iron walls and low riveted ceiling directly above her bed—where a child should have drawn suns or flowers—are hundreds of chillingly precise, compass-perfect graphite pencil drawings of downward-pointing inverted spires stacked densely over one another. Heartbreaking contrast of tender paternal love and creeping cosmic intrusion, photorealistic steel, blanket fibers, and pencil graphite sheen, bottom 18% dark shadowed floor negative space for subtitles, 8k, --ar 16:9
```

---

### 22｜`ill_vig_04_silt_farmer_twelve_bells` — 素土老麦农仰望十二口铜钟
* **目标输出路径**：`assets/illustrations/vignettes/ill_vig_04_silt_farmer_twelve_bells.png`｜**优先级**：`P1`
* **出现节点**：《沉渊众生相》第 02 篇《第十三点反光》 / 净烛星系素土行星补给与读条名场面
* **导演镜头与光影**：苍凉辽阔的异星乡土史诗广角静帧（《星际穿越》玉米地夜空 ×《沙丘》荒原感）。净烛星系荒原星“素土”的秋分黄昏夜幕下，半人高的灰褐耐寒冬麦穗在稀薄微风中低伏，远处半地下夯土农舍铺着厚重灰黑防辐射铅瓦；画面左中前景，七十一岁满脸风霜的老麦农**巴伦**穿着厚补丁粗布农装、手持旱烟袋，独自坐在干涸田埂边抬头仰望苍茫冰冷的铅黑天幕——高空轨道弧线上，**十二颗细小却清晰的暗金黄铜反光亮点（守灯修会十二轨道巨钟）**排成优美星链缓缓滑过，而在十二口铜钟正中央极高极深的漆黑深空里，赫然悬着**第十三个纹丝不动、不反夕阳的惨白冰冷微光亮点**，宛如一只静静垂视麦田的苍白冷眼！底部 18% 压暗成麦田黑影泥土区。
* **英文 Prompt (`1920x1080`)**：
```text
Vast melancholic cinematic photorealistic frontier sci-fi film still, visual aesthetic of Interstellar's farmland twilight meets Dune arid desolation, 28mm anamorphic wide shot. On the windswept, semi-arid red-grey silica steppe of the agricultural planet "Silt" at cold twilight, sparse stunted stalks of pale winter wheat stretch toward a low semi-subterranean farmhouse roofed with heavy matte grey lead tiles against a distant rocky ridge. Sitting alone on a dusty dirt embankment in the lower-left midground, an old weathered 71-year-old frontier farmer in a heavy patched wool coat pauses with his unlit pipe lowered, staring silently upward in quiet dread into the thin, chilling dusk-black sky. Arcing cleanly across the upper heavens move twelve tiny, precise glinting antique-bronze points of orbital light (the Order's twelve orbital brass bells)—yet positioned dead center among them, impossibly high and motionless in the pitch-black zenith, glares an unnatural thirteenth pale bone-white pinpoint of cold light staring unblinkingly down at the wheat fields. Subtle poetic cosmic unease, authentic dry earth, wheat stalks, and crisp twilight sky gradient, bottom 18% dark silhouetted wheatfield ground safe zone for subtitles, 8k, --ar 16:9
```

---

### 23｜`ill_vig_05_shadowless_gambler` — 无影赌徒的延迟黑影
* **目标输出路径**：`assets/illustrations/vignettes/ill_vig_05_shadowless_gambler.png`｜**优先级**：`P1`
* **出现节点**：第一幕经典奇遇 `V-01《无影赌徒》`（明镜站 / 灰烬四号酒吧随机事件）
* **导演镜头与光影**：黑色电影（Film Noir）× 科幻悬疑质感极强的中景构图！烟雾缭绕、金属冷硬的星港酒馆卡座里，一盏炽烈惨白的高压吊灯垂直打在斑驳钢制赌桌上；桌子对面坐着一名神情淡漠、面色苍白瘦削的退役三曜财团折光级领航员，身穿洗得发白却仍留有无缝线条的旧折隙飞行服，左手刚把几枚冷钢色工业骰子松手掷向桌面，右手轻按着酒杯——**核心诡异视觉焦点**：在如此刺眼的强光顶灯下，他的身体在桌上和右侧铁壁上**完全没有符合当前姿态的正常影子**；相反，在他身后右侧冷灰墙面上，一道比他当前动作**整整慢了半拍、还保持着举手摇骰姿态的半透明模糊深灰延迟重影**正诡异地缓缓追赶上来！底部 18% 压暗成酒馆桌下阴影。
* **英文 Prompt (`1920x1080`)**：
```text
Eerie neo-noir cinematic photorealistic sci-fi thriller still, visual style of Blade Runner 2049 and Dark City, 35mm anamorphic lens. Inside a smoky, dimly lit gritty spaceport tavern booth beneath a single harsh, blinding overhead cold-white industrial pendant lamp. Seated across a scratched gunmetal card table, a gaunt, eerily calm former Tri-Helix phase-navigator in a faded, worn white seamless flight suit has just tossed metallic gambling dice flat onto the table with his palm now resting calmly on the tabletop. Despite the harsh overhead glare, his body casts NO normal shadow matching his current posture on the table or wall behind him—instead, projected distinctly across the cold riveted bulkhead wall slightly behind him lags an uncanny, delayed dark-grey shadow silhouette that is still half a second behind in time, frozen mid-motion with its hand raised high shaking the dice cup. Subtle haze of tavern smoke, realistic condensation on glasses, stark noir suspense, bottom 18% dark shadowed foreground table underside safe zone for subtitles, 8k, --ar 16:9
```

---

### 24｜`ill_vig_06_pod_three_thousand_watches` — 三千块停在 `03:17` 的怀表逃生舱
* **目标输出路径**：`assets/illustrations/vignettes/ill_vig_06_pod_three_thousand_watches.png`｜**优先级**：`P1`
* **出现节点**：第一幕经典奇遇 `V-03《三千块怀表的逃生舱》`（锈带 / 内环航路漂流残骸打捞事件）
* **导演镜头与光影**：令人目眩神迷又后背发凉的超现实硬科幻静物奇观！冰冷漆黑的太空打捞船失重对接舱内（或外太空零重力打捞现场），一名身着厚重灰褐色作业宇航服的打捞员刚刚用液压撬棍撬开一只密封完好、满身太空微霜的旧式单人圆筒逃生舱——里面没有遇难者也没有尸体，随着舱门弹开，**成百上千块来自不同世纪的黄铜怀表、老式不锈钢腕表、帝国天文秒表与缠绕的金银表链，如同一场寂静璀璨的金属星瀑在失重黑暗中无声涌出漂浮**！前景焦点处几枚清晰的大号黄铜怀表被头盔冷光灯照得纤毫毕现，**每一块表盘的机械指针都分毫不差地死死停在 `03:17`**！底部 18% 为深暗失重货舱阴影。
* **英文 Prompt (`1920x1080`)**：
```text
Surreal mesmerizing cinematic photorealistic sci-fi mystery film still, aesthetic of Interstellar, Inception, and Alien, shot on 35mm cinema lens. Inside the pitch-black zero-gravity salvage bay of a gritty deep-space recovery vessel, a lone astronaut in a bulky weathered utility EVA suit has just pried open the heavy frosted hatch of an intact vintage single-occupancy escape pod. Instead of a survivor or corpse, an astonishing silent avalanche of thousands of antique mechanical timepieces—tarnished brass pocket watches, steel naval chronometers, broken wristwatches, and tangled metallic watch chains from vanished centuries—spills effortlessly out of the open capsule into weightless space like a glittering cloud of metallic dust. Harsh cold helmet headlamp beams catch the floating watches in razor-sharp foreground macro detail, revealing that every single visible analog clock dial has its hands frozen identically at 3:17. Profound uncanny stillness and metallic brilliance, authentic scratched brass and glass reflections, bottom 18% dark shadowed salvage deck negative space for subtitles, 8k, --ar 16:9
```

---

### 25｜`ill_vig_07_frozen_artillery_shell` — 停在半空的时间气泡炮弹
* **目标输出路径**：`assets/illustrations/vignettes/ill_vig_07_frozen_artillery_shell.png`｜**优先级**：`P1`
* **出现节点**：第一幕经典奇遇 `V-07《凝固的炮弹》`（古代大缄默内战残骸探索事件）
* **导演镜头与光影**：极致硬核机械美学 × 冻结瞬间的太空物理奇观特写！远景黑暗中漂浮着两艘百年前互相开火摧毁的巨型古内战战舰漆黑断骸；画面视觉绝对中心，一颗**篮球大小、边缘泛着玻璃态引力折射虹彩与极细淡紫波纹的透明球形微型时间滞留气泡**悬停于冰冷真空中——气泡正中央，一枚长达一米五、弹壳刻满焦痕的**400 毫米巨型实弹穿甲炮弹**如标本般彻底凝固在半空，其弹头引信处迸射出的一朵炙白炽橙微型引爆火花、飞溅的金属碎粒与膨胀气浪完全定格在了**引爆前百万分之一秒**！右侧探入一只极其谨慎、微颤的打捞穿梭机机械取样爪，衬托出致命的危险张力。底部 18% 为深暗太空负空间。
* **英文 Prompt (`1920x1080`)**：
```text
Striking cinematic photorealistic hard sci-fi physics-anomaly film still, aesthetic of Interstellar, Tenet, and The Expanse, 50mm anamorphic close-wide composition. Floating in silent pitch-black space between the looming shattered silhouettes of two centuries-old dead civil-war warships hangs a mesmerizing localized spherical time-stasis bubble—a crisp, shimmering glassy gravitational-distortion sphere ringed by hair-thin pale violet and silver refraction ripples. Trapped dead center inside the frozen sphere hangs a massive 400mm heavy iron armor-piercing artillery shell suspended completely motionless in vacuum: at its brass nose-fuse, a brilliant blinding orange-white micro-ignition spark, razor-sharp flying steel splinters, and the first millisecond puff of detonation flash are frozen solid one microsecond before explosion. From the upper-right foreground, the delicate articulated steel manipulator claw of a human salvage shuttle inches cautiously toward the glowing anomaly edge. Breathtaking contrast of cold dead metal and frozen fire, bottom 18% pitch-black space negative space for subtitles, 8k, --ar 16:9
```

---

### 26｜`ill_vig_08_welded_ash_coffin_seven` — 铁幕焊死的“灰棺七号”
* **目标输出路径**：`assets/illustrations/vignettes/ill_vig_08_welded_ash_coffin_seven.png`｜**优先级**：`P0`
* **出现节点**：第一幕铁幕深度支线 `S1-1《迟到的检疫令》`（押送外部焊死的无标识船“灰棺七号”坠向铁誓恒星，声呐传来“救命，我们不是感染者”摩斯码）
* **导演镜头与光影**：极具道德煎熬与工业冷酷压迫感的太空惊悚大景！背景左侧占据大片画面的，是铁誓恒星灼热翻涌、令人窒息的橙白日冕火海边缘；在炽烈灼光与无尽深黑的生死边界线上，一艘暗灰锈蚀、抹去一切舷号的无标识铁幕运输船**“灰棺七号”**正被冷酷地推向焚毁坠落轨道——特写视角清晰可见它**所有的气闸舱门、逃生舱口甚至观察舷窗，全都被几厘米厚的粗暴补丁铁钢板从外部用丑陋凌乱的焦黑电焊缝死死焊封**，犹如一口绝望的太空铁棺材！在暗面那扇被焊死的钢板舱门正中央，隐约可见一圈细微却无比刺眼的冰霜水汽震纹（呼应内部 4 摄氏度无心跳模仿体敲击摩斯码的恐怖悬念），远景一艘冰冷无情的铁幕押运炮舰静静尾随监视。底部 18% 为暗色深空留白。
* **英文 Prompt (`1920x1080`)**：
```text
Grim morally harrowing cinematic photorealistic dark sci-fi thriller film still, aesthetic of Alien (1979), Sunshine (2007), and Dune, 35mm anamorphic lens. Drifting slowly toward the blinding, roaring molten golden-white solar corona horizon of a massive star filling the upper-left background floats "Ash-Coffin Seven"—a battered, completely unmarked dark gunmetal-grey industrial transport ship condemned to stellar incineration. Seen at a stark close-angled three-quarter view, every single docking airlock, escape pod hatch, and bridge viewport along its scarred iron hull has been brutally sealed shut from the outside with thick, crudely cut steel slabs fused permanently by jagged scorched industrial weld seams, transforming the vessel into a literal bolted iron coffin. Blazing harsh solar glare burns along its upper hull plates while its shadowed flank remains pitch cold, an ominous silent iron coffin drifting helplessly as a distant boxy Iron Directorate patrol frigate watches coldly from the upper-right darkness. Overwhelming sense of claustrophobia, paranoia, and totalitarian ruthlessness, bottom 18% pitch-black void safe zone for subtitles, 8k, --ar 16:9
```

---

## 第五部分：第四幕四大结局终章史诗定格 CG（4 张）

> **设计最高要求**：这 4 张是玩家 40~60 小时漫长征程的情感终点与终章独白画卷。**四张结局画面的色彩哲学、构图格局与精神情绪必须形成极致的四向史诗对撞**：
> - 结局 A：**冷铁暗橙暮色 · 孤独悲壮的凡人守望**
> - 结局 B：**刺目湛蓝白光 · 撕碎铁笼的新生曙光**
> - 结局 C：**柔和紫黑淡金 · 优雅非人的永恒星梦**
> - 结局 D：**荒诞翠绿商金 · 亵渎古神的暴富霓虹**

---

### 27｜`ill_end_a_eternal_jailer` — 结局 A【永恒守墓人】
* **目标输出路径**：`assets/illustrations/act4_endings/ill_end_a_eternal_jailer.png`｜**优先级**：`P0`
* **出现节点**：第四幕 · `M4-3` 结局 A《永恒守墓人》终章文学独白定格 CG
* **导演镜头与光影**：沉重、肃穆、悲壮如铁铸史诗碑文的冷色调暮色广角。远方盲目奇点那颗紫黑色超级死星正在缓缓合拢、沉入死寂黯淡的墨紫灰沉睡态，外围盲目观测站三座漆黑重铅浑天仪巨环重新死死锁合；中景处，一艘遍体焦黑弹痕与焊疤、厚重野兽派铁甲与守灯重铅铆接的人类主力旗舰，孤寂而坚定地悬停在一座重新稳定点亮着**昏暗却温暖的琥珀白微光（`#E89F38`）的残破轨道灯塔**一侧，静静面向深渊站岗；远空微寒的暗橙红暮色恒星停止了熄灭，几艘渺小的民用商船在灯塔温柔微光庇护下安稳驶向远方星港。底部 18% 为深暗铁黑宇宙留白区。
* **英文 Prompt (`1920x1080`)**：
```text
Solemn tragic epic cinematic photorealistic sci-fi finale painting-level film still ("The Eternal Jailer"), aesthetic of Dune, Interstellar, and Homeworld 3, 28mm anamorphic wide shot. In the vast cold twilight of a sealed cosmos, the colossal violet-black singularity far in the deep background is slowly dimming and closing into dormant shadow behind the permanently locked, massive black-tungsten and solid-lead armillary rings of the Blind Observatory. Standing eternal lonely vigil in the upper-left midground hangs a heavily battle-scarred, brutalist riveted gunmetal-and-lead human capital flagship—engines idling low, armor patched and scorched—silently guarding beside a battered orbital lighthouse beacon radiating a modest, steady, fiercely comforting warm-amber and pale-white light (#E89F38) into the gathering chill. Beneath the fading yet stabilized dark-amber twilight of distant stars, tiny peaceful civilian freighters glide safely along the lit corridor far behind the guardian ship. Monumental stoic sacrifice, earthly warmth holding back eternal night, rich cinematic film grain, bottom 18% deep pitch-black space negative space for epilogue narration, 8k, --ar 16:9
```

---

### 28｜`ill_end_b_prometheus_unbound` — 结局 B【破壁普罗米修斯】
* **目标输出路径**：`assets/illustrations/act4_endings/ill_end_b_prometheus_unbound.png`｜**优先级**：`P0`
* **出现节点**：第四幕 · `M4-3` 结局 B《破壁普罗米修斯》终章文学独白定格 CG
* **导演镜头与光影**：打破长达两百年暗黑压抑色调、令人瞬间热泪盈眶的破晓史诗大场面！中后景处，残破冒着金色电弧的检疫母舰“铁棺号”漆黑巨骸缓缓倾覆坠向暗影；正中央无比宏伟的**子午主环**彻底点燃，绽放出两百年来沉渊人类从未见过的**刺目耀眼、纯净圣洁的湛蓝白光星门通道**！迎着漫天撕裂黑暗的耀眼白昼强光，十余艘满载四十万平民的庞大民用改装方舟、三艘醒来后挂着褪色原初金鹰纹的古老低温休眠方舟，以及两翼护盾过载冒烟、伤痕累累却高昂舰艏的人类玩家主力舰队，正全速冲破刺目白光星门——**透过纯白光幕彼端隐约显露的新银河，三颗璀璨炽热的年轻恒星正温柔照亮一颗拥有蔚蓝海洋与洁白真实云层的崭新世界**！底部 18% 为暗色碎片剪影前景区。
* **英文 Prompt (`1920x1080`)**：
```text
Breathtaking triumphant cinematic photorealistic sci-fi finale film still ("Prometheus Unbound"), visual grandeur of Interstellar, Star Trek reboot scale, and Homeworld 3, 24mm anamorphic widescreen shot. Shattering two centuries of darkness, the titanic Prime Meridian Star-Gate blazes open at full power, tearing a dazzling, blindingly radiant aperture of pure sky-blue and incandescent white starlight straight through the pitch-black abyss while the smoking, shattered obsidian wreckage of the defeated Quarantine mothership drifts broken to the dark left edge. Surging heroically into the blinding white threshold light flies a vast exodus armada: twelve huge patched civilian colony arks and three colossal frost-shedding ancient Imperial golden-eagle sleeper arks, flanked closely by the battered, shield-scorched warships of the player's vanguard fleet pushing their engines to glorious bright-blue overdrive. Visible dimly through the radiant gate's shimmering center lies an untamed new galaxy—vibrant young golden-white suns illuminating the curved sapphire-blue ocean and real white clouds of a virgin habitable world. Overwhelming hope, freedom, and awe, dramatic blinding volumetric god-rays, bottom 18% dark silhouette foreground debris safe zone for epilogue narration, 8k, --ar 16:9
```

---

### 29｜`ill_end_c_horizon_resonance` — 结局 C【视界共鸣】
* **目标输出路径**：`assets/illustrations/act4_endings/ill_end_c_horizon_resonance.png`｜**优先级**：`P0`
* **出现节点**：第四幕 · `M4-3` 结局 C《视界共鸣 / 苍白飞升》终章文学独白定格 CG
* **导演镜头与光影**：致敬《群星：视界信号》的极致高冷诗意、神圣唯美却暗藏非人疏离感的超凡史诗定格！整个宇宙褪去了工业铁锈、硝烟与饥荒的粗粝色彩——深邃澄澈的暗紫夜空中，远处星系的所有恒星已全部温柔蜕变为**永恒永不枯竭的紫黑色深渊明珠（`#180B29` / `#5C2E91`），每颗皆环绕着优雅精准旋转的淡金色细密天使几何星环（`#E6C875`）**；宏大空间内，原本锈迹斑斑的空间站与战舰已无缝重塑为纯白玉石、抛光黑曜石与悬浮旋转金环构成的**宏伟优雅非欧几何星殿**；前景一座面向无垠星海敞开于真空中的无窗玉石露台上，几道修长优雅、**不再穿戴任何宇航服、皮肤泛着微弱温润玉光与极细星辰纹路、左眼隐约闪动紫金几何星环**的新人类共鸣体剪影，正无比宁静祥和地并肩眺望永恒宇宙。绝无血腥恶俗，美得令人心悸而怅然！底部 18% 压暗成平滑黑曜石露台阴影。
* **英文 Prompt (`1920x1080`)**：
```text
Transcendent sublime cinematic photorealistic cosmic-transcendence finale film still ("Horizon Resonance"), aesthetic of Arrival, Foundation, and Dune's monumental serenity, 28mm anamorphic lens. An entire star sector gracefully remade into a breathtaking, timeless non-Euclidean paradise of austere mathematical beauty: across a deep velvet obsidian-indigo sky, every distant star has transformed into a serene, luminous deep violet-black pearl orb encircled by razor-fine, slowly rotating halos of pale celestial gold dust (#E6C875). Vast, impossible floating geometric cathedrals of seamless white alabaster-like marble, mirror-black obsidian, and hovering interlocking gold astrolabe rings drift peacefully alongside transcendent sleek white-and-obsidian phase-ships in effortless harmony. On a sweeping open obsidian terrace exposed directly to weightless vacuum in the upper-mid foreground stand several calm, graceful ascended human figures—wearing NO spacesuits, their serene porcelain-like skin glowing faintly with subtle starlight filigree and a delicate luminous violet-gold geometric ring shining quietly within their left eyes—gazing peacefully out over eternity without pain, hunger, or fear. Hauntingly beautiful, icy divine poise, zero gore or ugliness, bottom 18% dark polished obsidian terrace floor negative space for epilogue narration, 8k, --ar 16:9
```

---

### 30｜`ill_end_d_blind_trade_route` — 结局 D【盲目商路】
* **目标输出路径**：`assets/illustrations/act4_endings/ill_end_d_blind_trade_route.png`｜**优先级**：`P0`
* **出现节点**：第四幕 · `M4-3` 结局 D《盲目商路》终章文学独白定格 CG（隐藏商业霸主结局巅峰黑色幽默奇观！）
* **导演镜头与光影**：全游戏最具荒诞奇观感与旺盛人类生命力的重工业商业盛世大场面（《无光之空》黑色幽默 ×《EVE Online》吉他贸易中心爆满盛况 ×《星际穿越》黑洞）！背景中央依然是那颗宏伟冷漠、缓缓旋转着苍白尘环的**紫黑色超级外神奇点“无光之瞳”**与半开星门裂口——**然而就在这头足以毁灭物理法则的宇宙古神鼻尖底下，人类极其嚣张粗犷地硬生生焊上了三座高耸数公里、刷满醒目黑黄工业防撞条纹、巨型工业防爆电表与自由航商金秤灯徽的“深渊能量抽吸灯塔”！** 粗如行星大动脉般的超导能量巨管从奇点边缘嗡嗡抽吸着耀眼夺目的**工业翠绿色高纯能源环流**汇入巨型免税贸易中转站；千百艘挂着暗金天平旗、涂满各派系商号、拖曳炽热暖黄钠灯与引擎尾焰的巨型武装大商船、货运驳船与护航佣兵舰，正挤成一条璀璨喧嚣的星际商贸大动脉，在沉睡古神冰冷巨大的阴影下热火朝天地通航交易！底部 18% 为深暗商船甲板与深空阴影区。
* **英文 Prompt (`1920x1080`)**：
```text
Audacious darkly humorous epic cinematic photorealistic hard sci-fi finale panorama ("The Blind Trade Route"), EVE Online Jita trade-hub bustle collides with Interstellar's Gargantua and industrial heavy-engineering realism, 24mm anamorphic widescreen shot. Looming massively across the deep background stares the ancient, terrifying violet-black supermassive singularity ("The Lightless Eye") and its fractured pale gate-rift—yet bolted audaciously right onto the cosmic entity's very event-horizon threshold stand three colossal, ruggedly welded industrial "Abyssal Siphon Pylons" painted with weathered black-and-yellow hazard stripes, giant industrial armored power-meter gauges, and blazing warm-gold Gilded Syndicate scale emblems. Colossal armored superconductor conduits siphon blinding streams of vibrant industrial emerald-green energy rings straight out of the ancient god's violet shadow into a booming, brightly lit megaport hub bristling with advertising sodium beacons and cargo cranes. Swarming across the entire midground like a roaring galactic highway stream hundreds of bustling commercial super-freighters, armed merchant liners, tiny tugboats, and golden-bannered Syndicate trade convoys trailing warm amber thruster plumes—energetically conducting cosmic business directly under the shadow of a slumbering elder god. Unforgettable clash of Lovecraftian cosmic terror and brazen gritty human commerce, hyper-detailed weathered steel and bustling ship lights, bottom 18% dark silhouetted foreground freighter shadow for epilogue narration, 8k, --ar 16:9
```

---

## 六、30 张核心插画与过场 CG 生产调度总表（Codex Manifest 对照）

| 序号 | `asset_id` | 中文标题 | 所属章节 / 节点 | 优先级 | 输出文件路径（`assets/illustrations/`） |
| :---: | :--- | :--- | :--- | :---: | :--- |
| 01 | `ill_m0_01_blind_ring_opening` | 死寂零号盲环开场 | 序章 · 开场序幕 | `P0` | `prologue/ill_m0_01_blind_ring_opening.png` |
| 02 | `ill_m0_02_null00_reversed_bridge` | `NULL-00` 逆转的七宇航服舰桥 | 序章 · M0-2 节点 D | `P0` | `prologue/ill_m0_02_null00_reversed_bridge.png` |
| 03 | `ill_m1_03_cinder_b_spire_graffiti` | 灰烬 B 区满墙倒悬白塔涂鸦宿舍 | 第一幕 · M1-3 阶段 2 | `P0` | `act1/ill_m1_03_cinder_b_spire_graffiti.png` |
| 04 | `ill_m1_04_seventeen_miners_procession` | 十七名矿工真空朝圣队列 | 第一幕 · M1-3 阶段 3 | `P0` | `act1/ill_m1_04_seventeen_miners_procession.png` |
| 05 | `ill_m1_05_k19_sophia_typewriter` | K-19 孤站索菲亚与机械打字机 | 第一幕 · M1-4 阶段 3 | `P0` | `act1/ill_m1_05_k19_sophia_typewriter.png` |
| 06 | `ill_m1_06_liquidator_rift_blockade` | 清算号折隙封锁战 | 第一幕 · M1-4 Boss 战 | `P0` | `act1/ill_m1_06_liquidator_rift_blockade.png` |
| 07 | `ill_m2_01_broken_span_gasp_alley` | 旧枢断桥港喘息巷与四层天穹 | 第二幕 · 断桥港初抵 | `P0` | `act2/ill_m2_01_broken_span_gasp_alley.png` |
| 08 | `ill_m2_02_salt_cairn_letters` | 盐冢晶体家书古战场 | 第二幕 · 盐冢星系废墟 | `P0` | `act2/ill_m2_02_salt_cairn_letters.png` |
| 09 | `ill_m2_03_alpha_smiling_cafeteria` | 阿尔法黑站微笑结晶雕像食堂 | 第二幕 · M2-5 区域 2 | `P0` | `act2/ill_m2_03_alpha_smiling_cafeteria.png` |
| 10 | `ill_m2_04_babel_drydock_awakening` | 巴别号干船坞苏醒 | 第二幕 · M2-6 开场 | `P0` | `act2/ill_m2_04_babel_drydock_awakening.png` |
| 11 | `ill_m2_05_corridor_ark_baby_pod` | 回廊方舟 0.4% 电量小安娜生日婴儿舱 | 第二幕 · 回廊方舟-04 | `P0` | `act2/ill_m2_05_corridor_ark_baby_pod.png` |
| 12 | `ill_m2_06_frost_abyss_seven_fingers` | 霜渊冰下两万米七指手印 | 第二幕 · 静水零度穹顶 | `P0` | `act2/ill_m2_06_frost_abyss_seven_fingers.png` |
| 13 | `ill_m3_01_blind_ring_breach_pendulum` | 零号盲环撕裂苍白裂口与半毁钟摆站 | 第三幕 · M3-1 擅启之门 | `P0` | `act3/ill_m3_01_blind_ring_breach_pendulum.png` |
| 14 | `ill_m3_02_broken_span_six_faction_summit` | 断桥港六大派系紧急峰会 | 第三幕 · M3-2 紧急峰会 | `P0` | `act3/ill_m3_02_broken_span_six_faction_summit.png` |
| 15 | `ill_m3_03_ironclad_zero_amber_salute` | 熄星坟场铁誓初号重启琥珀灯敬礼 | 第三幕 · M3-3B 铁誓初号 | `P0` | `act3/ill_m3_03_ironclad_zero_amber_salute.png` |
| 16 | `ill_m3_04_sophia_unmasked_pale_tide` | 索菲亚摘下铅玻璃护目镜直视苍白潮汐 | 第三幕 · M3-3C 苍白潮汐 | `P0` | `act3/ill_m3_04_sophia_unmasked_pale_tide.png` |
| 17 | `ill_m3_05_ossuary_mirror_fleet` | 白骨镜海遭遇未来镜像舰队 | 第三幕 · M3-4 白骨镜海 | `P0` | `act3/ill_m3_05_ossuary_mirror_fleet.png` |
| 18 | `ill_m3_06_observatory_seventh_loop` | 盲目观测站全息工程师变脸第七次轮回 | 第三幕 · M3-5 反转二 | `P0` | `act3/ill_m3_06_observatory_seventh_loop.png` |
| 19 | `ill_vig_01_censor_love_poem` | 老焚书员的旧帝国情诗 | 众生相 03 · 缄默塔 | `P1` | `vignettes/ill_vig_01_censor_love_poem.png` |
| 20 | `ill_vig_02_blind_vendor_blank_sky` | 断桥港卖空白蓝天明信片的瞎眼小贩 | 众生相 12 · 断桥港 | `P0` | `vignettes/ill_vig_02_blind_vendor_blank_sky.png` |
| 21 | `ill_vig_03_miner_real_pencil` | 灰烬矿工的真铅笔 | 众生相 04 · 灰烬 B-7 | `P0` | `vignettes/ill_vig_03_miner_real_pencil.png` |
| 22 | `ill_vig_04_silt_farmer_twelve_bells` | 素土老麦农仰望十二口铜钟 | 众生相 02 · 素土行星 | `P1` | `vignettes/ill_vig_04_silt_farmer_twelve_bells.png` |
| 23 | `ill_vig_05_shadowless_gambler` | 无影赌徒的延迟黑影 | 奇遇 V-01 · 星港酒馆 | `P1` | `vignettes/ill_vig_05_shadowless_gambler.png` |
| 24 | `ill_vig_06_pod_three_thousand_watches` | 三千块停在 `03:17` 的怀表逃生舱 | 奇遇 V-03 · 漂流残骸 | `P1` | `vignettes/ill_vig_06_pod_three_thousand_watches.png` |
| 25 | `ill_vig_07_frozen_artillery_shell` | 停在半空的时间气泡炮弹 | 奇遇 V-07 · 内战废墟 | `P1` | `vignettes/ill_vig_07_frozen_artillery_shell.png` |
| 26 | `ill_vig_08_welded_ash_coffin_seven` | 铁幕焊死的“灰棺七号” | 支线 S1-1 · 铁誓恒星 | `P0` | `vignettes/ill_vig_08_welded_ash_coffin_seven.png` |
| 27 | `ill_end_a_eternal_jailer` | 结局 A【永恒守墓人】 | 第四幕 · M4-3 结局 A | `P0` | `act4_endings/ill_end_a_eternal_jailer.png` |
| 28 | `ill_end_b_prometheus_unbound` | 结局 B【破壁普罗米修斯】 | 第四幕 · M4-3 结局 B | `P0` | `act4_endings/ill_end_b_prometheus_unbound.png` |
| 29 | `ill_end_c_horizon_resonance` | 结局 C【视界共鸣】 | 第四幕 · M4-3 结局 C | `P0` | `act4_endings/ill_end_c_horizon_resonance.png` |
| 30 | `ill_end_d_blind_trade_route` | 结局 D【盲目商路】 | 第四幕 · M4-3 结局 D | `P0` | `act4_endings/ill_end_d_blind_trade_route.png` |
