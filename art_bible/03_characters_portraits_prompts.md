# 03｜《沉渊航路（Sunken Meridian）》全角色肖像与众生相生产文档及英文 Prompt 库

> **文档定位**：交付给 Codex 及自动化图像生成管线的全游戏通讯肖像与立绘权威生产手册。  
> **正典对齐**：严格对齐 [00_art_direction_master_and_qa_rules.md](./00_art_direction_master_and_qa_rules.md)、[00_universe_canon_and_40_60h_pacing.md](../docs/00_universe_canon_and_40_60h_pacing.md)、[02_characters_and_officers.md](../docs/act1/02_characters_and_officers.md)、[01_officers_colonies_and_progression_60h.md](../docs/systems/01_officers_colonies_and_progression_60h.md) 及八大派系与四幕剧本档案，确保年龄、伤疤、服装材质、配饰、眼部异化与背景 100% 忠于正典。  
> **资产总量**：覆盖 5 大类共 **47 张独立肖像资产卡**（14 名领袖/主线关键 NPC + 16 名可招募军官 17 张[含索菲亚双形态] + 6 张玩家出身肖像 + 4 张结局 C 黄金标杆变体卡[附全量 Img2Img 批处理管线] + 6 组派系路人/杂兵通用模板[可扩展 24+ 变体]）。

---

## 零、全角色肖像统一摄影规格与 QA 红线（Codex 必读）

### 1. 硬性输出规格与构图锚点
| 规格维度 | 强制执行标准 |
| :--- | :--- |
| **源图与目标分辨率** | 源图生成 `1024 x 1024` px（1:1 正方形）→ 经 Lanczos 锐化缩采样导出为 **`512 x 512` px 无损 PNG**（sRGB，无 Alpha 透明底，全画面实景景深背景）。 |
| **电影摄影基准** | `85mm anamorphic cinema lens film still realism`，视觉基准严格对标 **《银翼杀手 2049（Blade Runner 2049）》×《沙丘（Dune）》×《死亡搁浅（Death Stranding）》×《异形（Alien 1979）》**。 |
| **黄金眼线与安全区** | 人物双眼中心严格位于画面**上方 1/3 黄金水平线**（`Y ≈ 170 px` @ `512 px`）；胸肩以上中近景特写（Head-and-shoulders close-up），头顶保留 `10%~14%` 呼吸空间，四边预留 `6%` 通讯 UI 金属边框安全裁切区。 |
| **真实皮肤与材质要求** | 保留真实皮肤毛孔、细纹、胡茬、油污、矿尘、焊痕、织物粗麻/羊毛/金属磨痕；使用柔和克制的 35mm 胶片颗粒与电影明暗对比（Chiaroscuro / Rim Lighting）。 |
| **绝对零卡通红线** | **严禁任何卡通描边、二次元大眼、美颜磨皮网红脸、塑料 CG 感、廉价赛博霓虹泛光或低俗血腥烂肉！** |

### 2. 八大派系肖像布光与背景识别矩阵（严防视觉串味）
| 派系 / 阵营 | 主光色温与背景基调 | 核心材质与服饰锚点 | 严禁出现的串味元素 |
| :--- | :--- | :--- | :--- |
| **铁幕统合局** | 审讯室单盏冷白顶灯 + 微弱琥珀/橙红火控反光；无窗粗钢/混凝土壁 | 深铁灰 `#3A3F44` 高领军大衣、褪色暗红 `#7A2828` 徽章、冷钢机械义肢 | 禁止透明舷窗星空、流线白甲、霓虹灯 |
| **三曜财团** | 无菌冷白 + 锐利电青 `#5CE6FF` 数据反光；抛光黑曜石玻璃宫殿/舰桥 | 珍珠白 `#E4E8EC` 与暗钛黑 `#20242A` 极简高领制服、银色神经直连口、暗金三螺旋 | 禁止铁锈铆钉、粗糙油污工装、粗大黑黄警示条 |
| **守灯修会** | 温暖低压钠灯琥珀 `#E89F38` + 淡淡焚香尘雾；铆接氧化铅壁/巨铜钟虚影 | 素土灰褐 `#6B5E52` 粗帆布防辐射铅衬苦行袍、磨损呼吸阀、氧化黄铜小钟 | 禁止蓝白全息投影、能量护盾光、洁净实验室 |
| **自由航商行会** | 脏琥珀霓虹 `#F2C14E` + 矿港暗橙探照灯；交易所玻璃/货舱/矿道 | 磨损焦棕/赭铜 `#7C5A3C` 皮夹克或暗金 `#B58D3D` 商旅长袍、铅盐晶体戒、补丁工装 | 禁止整齐划一的制式军装、无菌冷白背景 |
| **回声研究院** | 仪表面板冰蓝 `#78B7D0` + 暖台灯/频谱白光；天文仪/纸卷/铅箔窗 | 深炭灰学术大衣或米白实验服、氧化黄铜仪器、机械秒表、防辐射眼镜 | 禁止重甲武器装饰、宗教苦行元素 |
| **裂瞳教派** | 下方幽冷碧绿 `#6FE3A6` 生物膜微光 + 暗红巨星背光；锈铁与干白骨肋穹顶 | 褪色焦灰旧袍/工装 + 干燥光滑象牙白 `#D2CCB8` 钙化骨甲 + 黑钛微钉与细神经丝、纵向裂瞳 | **严禁粘腻血浆、脓包烂肉、卡通触手怪** |
| **原初帝国遗民 / AI** | 低温休眠舱冷冰蓝 / 旧铸船坞电焊微光；古典军徽或复古示波器屏幕 | 古典深海军蓝银饰旧军礼服，或 70 年代重工业复古钛灰机械头壳与磷光 CRT 屏幕 | 禁止浮夸流光机械姬、动漫拟人化表情 |
| **苍白飞升（结局 C）** | 深渊幽紫黑 `#5C2E91` + 苍白死雾 `#CBD2D9` + 悬浮淡金水银光尘 | 原服装微冷淡化 + **微光瓷玉皮肤** + **瞳孔化作精密紫金几何星环** | 禁止血腥裂口、面目全非换脸、夸张光污 |

### 3. 全局通用负向提示词（Master Negative Prompt — 全部肖像必加）
```text
cartoon, comic, anime, manga, cel shading, thick black outlines, lineart, hand-drawn sketch, digital painting brushstrokes, glossy plastic CGI, airbrushed beauty filter, porcelain doll anime eyes, exaggerated sci-fi neon cyberpunk, lens flare spam, deformed face, asymmetrical weird eyes, extra fingers, cropped forehead, extreme wide full-body shot, text, watermark, UI, HUD, dialogue frame, border, logo, blurry, low resolution
```
* **裂瞳教派额外追加负向词**：`cheap gore, wet red blood splatter, rotting zombie flesh, oozing pus, slimy octopus tentacles, goofy monster, horror jumpscare`
* **赫尔墨斯-7（AI 机械头）额外追加负向词**：`human face, organic skin, anime robot girl, glowing neon eyes, sleek apple-style white plastic toy`

---

## 全量 47 张角色资产总索引表（Codex Manifest Index）

| # | `asset_id` | 角色名称（中/英） | 所属类别 / 编号 | 优先级 | 目标输出路径 |
| :-: | :--- | :--- | :--- | :-: | :--- |
| 01 | `PRT_LDR_ALAIN_MOREAU` | 阿兰·莫罗院长 (Alain Moreau) | 领袖与关键 NPC | `P0` | `assets/portraits/leaders/prt_ldr_alain_moreau.png` |
| 02 | `PRT_LDR_REINHARD_STERN` | 雷纳德·斯特恩元帅 (Reinhard Stern) | 领袖与关键 NPC | `P0` | `assets/portraits/leaders/prt_ldr_reinhard_stern.png` |
| 03 | `PRT_LDR_VIKTOR_HARLOWE` | 维克托·哈洛监察官 (Viktor Harlowe) | 领袖与关键 NPC | `P0` | `assets/portraits/leaders/prt_ldr_viktor_harlowe.png` |
| 04 | `PRT_LDR_ARTHUR_WINSLOW` | 阿瑟·温斯洛主席 (Arthur Winslow) | 领袖与关键 NPC | `P1` | `assets/portraits/leaders/prt_ldr_arthur_winslow.png` |
| 05 | `PRT_LDR_ELENA_VANCE` | 埃琳娜·万斯执行董事 (Elena Vance) | 领袖与关键 NPC | `P0` | `assets/portraits/leaders/prt_ldr_elena_vance.png` |
| 06 | `PRT_LDR_MARCUS_KLEIN` | 马库斯·克莱恩核销官 (Marcus Klein) | 领袖与关键 NPC | `P0` | `assets/portraits/leaders/prt_ldr_marcus_klein.png` |
| 07 | `PRT_LDR_ELIAS_WARD` | 伊莱亚斯·沃德大司铎 (Elias Ward) | 领袖与关键 NPC | `P0` | `assets/portraits/leaders/prt_ldr_elias_ward.png` |
| 08 | `PRT_LDR_SERENA_VANE` | 赛琳娜·维恩会长 (Serena Vane) | 领袖与关键 NPC | `P0` | `assets/portraits/leaders/prt_ldr_serena_vane.png` |
| 09 | `PRT_LDR_HORACE_LEDGER` | “无名账房”霍勒斯 (Horace) | 领袖与关键 NPC | `P1` | `assets/portraits/leaders/prt_ldr_horace_ledger.png` |
| 10 | `PRT_LDR_CASSIUS_VEYL` | 盲眼先知卡西乌斯·维尔 (Cassius Veyl) | 领袖与关键 NPC | `P0` | `assets/portraits/leaders/prt_ldr_cassius_veyl.png` |
| 11 | `PRT_LDR_HECTOR_VALENTIN` | 赫克托·瓦伦丁博士 (Hector Valentin) | 领袖与关键 NPC | `P1` | `assets/portraits/leaders/prt_ldr_hector_valentin.png` |
| 12 | `PRT_LDR_GREGORY_THORNE` | 格雷戈里·索恩 (Gregory Thorne) | 领袖与关键 NPC | `P2` | `assets/portraits/leaders/prt_ldr_gregory_thorne.png` |
| 13 | `PRT_LDR_VULTURE_BARRETT` | 讨债人“秃鹫”巴雷特 ("Vulture" Barrett) | 领袖与关键 NPC | `P0` | `assets/portraits/leaders/prt_ldr_vulture_barrett.png` |
| 14 | `PRT_LDR_SERAPHINA_MOREL` | 塞拉菲娜·莫尔舰长 (Seraphina Morel) | 领袖与关键 NPC | `P1` | `assets/portraits/leaders/prt_ldr_seraphina_morel.png` |
| 15 | `PRT_OFF_01_RODERICK_GREY` | 罗德里克·格雷 (Roderick Grey) | 军官 `OFF_01` | `P0` | `assets/portraits/officers/prt_off_01_roderick_grey.png` |
| 16 | `PRT_OFF_02_MARCO` | 老矿工马尔科 (Marco) | 军官 `OFF_02` | `P0` | `assets/portraits/officers/prt_off_02_marco.png` |
| 17 | `PRT_OFF_03_LINUS_VALE` | 莱纳斯·维尔 (Linus Vale) | 军官 `OFF_03` | `P0` | `assets/portraits/officers/prt_off_03_linus_vale.png` |
| 18 | `PRT_OFF_04_EVELYN_KOSS` | 伊芙琳·科斯 (Evelyn Koss) | 军官 `OFF_04` | `P0` | `assets/portraits/officers/prt_off_04_evelyn_koss.png` |
| 19 | `PRT_OFF_05_MATTHIAS` | 马修斯修士 (Brother Matthias) | 军官 `OFF_05` | `P0` | `assets/portraits/officers/prt_off_05_matthias.png` |
| 20 | `PRT_OFF_06A_SOPHIA_GOGGLES` | 索菲亚·陈（戴铅玻璃护目镜版） | 军官 `OFF_06` 常态 | `P0` | `assets/portraits/officers/prt_off_06a_sophia_goggles.png` |
| 21 | `PRT_OFF_06B_SOPHIA_UNMASKED` | 索菲亚·陈（第三幕摘镜蜕变版） | 军官 `OFF_06` 蜕变 | `P0` | `assets/portraits/officers/prt_off_06b_sophia_unmasked.png` |
| 22 | `PRT_OFF_07_KATARINA_WOLF` | 卡特琳娜·沃尔夫 (Katarina Wolf) | 军官 `OFF_07` | `P1` | `assets/portraits/officers/prt_off_07_katarina_wolf.png` |
| 23 | `PRT_OFF_08_VASILY_KROV` | “黑帆”瓦西里·克罗夫 (Vasily Krov) | 军官 `OFF_08` | `P1` | `assets/portraits/officers/prt_off_08_vasily_krov.png` |
| 24 | `PRT_OFF_09_SILAS_ORNE` | 赛拉斯·奥恩 (Silas Orne) | 军官 `OFF_09` | `P1` | `assets/portraits/officers/prt_off_09_silas_orne.png` |
| 25 | `PRT_OFF_10_MIRA_SORENSEN` | 米拉·索伦森 (Mira Sorensen) | 军官 `OFF_10` | `P1` | `assets/portraits/officers/prt_off_10_mira_sorensen.png` |
| 26 | `PRT_OFF_11_ISABELLE_MOURNE` | 伊莎贝尔·莫恩 (Isabelle Mourne) | 军官 `OFF_11` | `P1` | `assets/portraits/officers/prt_off_11_isabelle_mourne.png` |
| 27 | `PRT_OFF_12_ADRIAN_HAWKE` | 阿德里安·霍克上尉 (Adrian Hawke) | 军官 `OFF_12` | `P1` | `assets/portraits/officers/prt_off_12_adrian_hawke.png` |
| 28 | `PRT_OFF_13_VERA_NOVAK` | 维拉·诺瓦克 (Vera Novak) | 军官 `OFF_13` | `P1` | `assets/portraits/officers/prt_off_13_vera_novak.png` |
| 29 | `PRT_OFF_14_BALTHAZAR_ANVIL` | “铁砧”巴尔塔萨 (Balthazar) | 军官 `OFF_14` | `P1` | `assets/portraits/officers/prt_off_14_balthazar_anvil.png` |
| 30 | `PRT_OFF_15_HERMES_7` | 赫尔墨斯-7 (Hermes-7 AI Core) | 军官 `OFF_15` | `P1` | `assets/portraits/officers/prt_off_15_hermes_7.png` |
| 31 | `PRT_OFF_16_NOAH_LIN` | 诺亚·林 (Noah Lin) | 军官 `OFF_16` | `P1` | `assets/portraits/officers/prt_off_16_noah_lin.png` |
| 32 | `PRT_PLY_CARTOGRAPHER_M` | 玩家舰长·除名测绘员（男） | 玩家出身默认 | `P0` | `assets/portraits/player/prt_ply_cartographer_m.png` |
| 33 | `PRT_PLY_CARTOGRAPHER_F` | 玩家舰长·除名测绘员（女） | 玩家出身默认 | `P0` | `assets/portraits/player/prt_ply_cartographer_f.png` |
| 34 | `PRT_PLY_GUNNER_M` | 玩家舰长·退役炮手长（男） | 玩家出身默认 | `P0` | `assets/portraits/player/prt_ply_gunner_m.png` |
| 35 | `PRT_PLY_GUNNER_F` | 玩家舰长·退役炮手长（女） | 玩家出身默认 | `P0` | `assets/portraits/player/prt_ply_gunner_f.png` |
| 36 | `PRT_PLY_SMUGGLER_M` | 玩家舰长·铅盐走私贩（男） | 玩家出身默认 | `P0` | `assets/portraits/player/prt_ply_smuggler_m.png` |
| 37 | `PRT_PLY_SMUGGLER_F` | 玩家舰长·铅盐走私贩（女） | 玩家出身默认 | `P0` | `assets/portraits/player/prt_ply_smuggler_f.png` |
| 38 | `PRT_ASC_01_RODERICK_GREY` | 罗德里克·格雷（苍白飞升标杆） | 结局 C 异化变体 | `P2` | `assets/portraits/ascended_variants/prt_off_01_roderick_grey_ascended.png` |
| 39 | `PRT_ASC_02_SOPHIA_CHEN` | 索菲亚·陈（苍白飞升标杆） | 结局 C 异化变体 | `P2` | `assets/portraits/ascended_variants/prt_off_06b_sophia_unmasked_ascended.png` |
| 40 | `PRT_ASC_03_ELENA_VANCE` | 埃琳娜·万斯（完全共鸣标杆） | 结局 C 异化变体 | `P2` | `assets/portraits/ascended_variants/prt_ldr_elena_vance_ascended.png` |
| 41 | `PRT_ASC_04_SERENA_VANE` | 赛琳娜·维恩（苍白飞升标杆） | 结局 C 异化变体 | `P2` | `assets/portraits/ascended_variants/prt_ldr_serena_vane_ascended.png` |
| 42 | `PRT_GEN_IRON_TROOPER` | 铁幕巡逻兵（通用模板） | 路人与杂兵库 | `P1` | `assets/portraits/generics/prt_gen_iron_trooper.png` |
| 43 | `PRT_GEN_TRIHELIX_STAFF` | 三曜企业雇员（通用模板） | 路人与杂兵库 | `P1` | `assets/portraits/generics/prt_gen_trihelix_staff.png` |
| 44 | `PRT_GEN_WICK_MONK` | 守灯苦行僧（通用模板） | 路人与杂兵库 | `P1` | `assets/portraits/generics/prt_gen_wick_monk.png` |
| 45 | `PRT_GEN_SYNDICATE_CIVILIAN` | 自由行会矿工/酒保（通用模板） | 路人与杂兵库 | `P1` | `assets/portraits/generics/prt_gen_syndicate_civilian.png` |
| 46 | `PRT_GEN_RUSTBELT_PIRATE` | 锈带拾荒海盗（通用模板） | 路人与杂兵库 | `P1` | `assets/portraits/generics/prt_gen_rustbelt_pirate.png` |
| 47 | `PRT_GEN_SPLIT_PUPIL_INITIATE` | 裂瞳底阶信徒（通用模板） | 路人与杂兵库 | `P1` | `assets/portraits/generics/prt_gen_split_pupil_initiate.png` |

---

## 一、八大势力核心领袖与主线关键 NPC（14 张）

### 1.1 阿兰·莫罗院长（Provost Alain Moreau）
* **`asset_id`**：`PRT_LDR_ALAIN_MOREAU`
* **输出路径**：`assets/portraits/leaders/prt_ldr_alain_moreau.png`
* **优先级**：`P0`（序章 M0-3 起核心雇主）
* **人物视觉要点**：64 岁，回声研究院院长。瘦削矍铄，银发向后一丝不苟地梳理整齐，面颊清癯、眼角细纹深刻，眼神锐利精明却隐含精英主义的沉重执念；鼻梁架着一副老式薄钛金属框防辐射眼镜；身着剪裁严谨、袖口微磨的深炭灰研究院学术海军大衣，左胸翻领别着一枚**停转的氧化银质环形星门徽章**；背景为钟摆站幽暗的天文观测办公室，虚化处可见氧化黄铜星盘仪、成摞纸质星历日志与玻璃隔断后淡淡发光的冰青色恒星衰减图表。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Dune, Oppenheimer, and Blade Runner 2049, eyes positioned precisely on the upper-third horizontal line. Provost Alain Moreau, a sharp, gaunt 64-year-old male academic director of the Echo Institute. Neatly combed-back silver hair, weathered ascetic cheekbones with authentic skin pores and deep age lines, piercing calculating dark eyes behind vintage thin brushed-titanium anti-radiation spectacles. Wearing a severe tailored dark charcoal-grey scholarly naval greatcoat with slightly worn cuffs and a small oxidized silver stationary ring-gate lapel pin on the left collar. Background shows a dimly lit orbital observatory office in shallow depth of field with antique oxidized brass astrolabes, stacked paper star-logs, and a faint glowing ice-cyan stellar decay graph behind thick glass. Composed, quietly obsessive intellect carrying a secret burden, dramatic cool rim lighting mixed with subtle warm desk-lamp fill, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 1.2 雷纳德·斯特恩元帅（Marshal Reinhard Stern）
* **`asset_id`**：`PRT_LDR_REINHARD_STERN`
* **输出路径**：`assets/portraits/leaders/prt_ldr_reinhard_stern.png`
* **优先级**：`P0`（铁幕统合局最高执政官）
* **人物视觉要点**：69 岁，高大枯瘦如一截烧过头的铸铁柱。极短铁灰寸头，深陷的花岗岩般冷硬灰瞳里写满长期失眠与替四百万人扛起死刑判决的悲剧重压；脸部沧桑带旧伤与深刻法令纹；严峻厚重的高领暗铁灰粗呢野兽派元帅大衣，**绝无浮华金穗或繁复勋章**，仅在左胸别一枚磨得发白的旧帝国氧化铜锚章；画面下缘可见其左前臂是一具拒绝仿生皮肤、外露液压杆的**粗笨冷钢机械义肢**；背景为铸铁堡完全无窗的野兽派粗钢指挥掩体，上方冷白工业顶灯与微弱琥珀战术微光构成高反差明暗。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Dune, Oppenheimer, and Blade Runner 2049, eyes positioned precisely on the upper-third horizontal line. Marshal Reinhard Stern, a gaunt, towering 69-year-old male authoritarian Supreme Archon of the Iron Directorate. Closely cropped iron-grey military hair, deeply sunken granite-hard grey eyes heavy with sleepless existential burden, deeply weathered scarred face with authentic skin pores and stark age creases. Wearing an austere heavy dark gunmetal-grey brutalist military marshal greatcoat with a stiff high collar and a single worn oxidized bronze old-imperial anchor pin—zero gold braid or ornate medals. Resting near the lower frame edge is his utilitarian bulky cold-steel prosthetic left forearm with exposed hydraulic pistons, rejecting synthetic flesh. Standing inside a stark, completely windowless brutalist steel command bunker lit from above by harsh cold industrial lamps and faint dim amber tactical telemetry. Tragic, unyielding authoritarian endurance, dramatic chiaroscuro shadows, subtle 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 1.3 维克托·哈洛监察官（Inspector Viktor Harlowe）
* **`asset_id`**：`PRT_LDR_VIKTOR_HARLOWE`
* **输出路径**：`assets/portraits/leaders/prt_ldr_viktor_harlowe.png`
* **优先级**：`P0`（第一幕 M1-2 关键对手与跨幕核心内线）
* **人物视觉要点**：47 岁，铁幕净世与档案稽查署高级监察官。修剪整齐的铁灰短发，眼神如探照灯般冷硬锐利却暗藏深深疲惫；**左颊自眉尾斜向颌角留有一道早期清剿裂瞳自杀船时留下的细长高温破片旧疤**；身着一丝不苟扣至领口的深铁灰厚重风衣式军官大衣，肩章边缘略显磨损，高领扣着褪色暗红铁闸徽章与铜质军衔星；背景为缄默塔无窗钢板与混凝土审讯档案室，单盏冷白审讯顶灯在眉骨下投下冷酷阴影。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Dune, Children of Men, and Blade Runner 2049, eyes positioned precisely on the upper-third horizontal line. Inspector Viktor Harlowe, a stern 47-year-old male inquisitor of the Iron Directorate. Cropped iron-grey hair, harsh cold vigilant eyes carrying deep hidden exhaustion, authentic weathered skin pores, and a distinct thin healed high-temperature shrapnel scar slanting down his left cheek from brow to jawline. Wearing a heavy, impeccably buttoned dark gunmetal-grey brutalist military greatcoat with a stiff high collar, slightly frayed shoulder boards, and weathered dark crimson iron-gate collar insignia. Standing inside a stark, completely windowless concrete-and-riveted-steel interrogation archive chamber lit harshly from above by a single cold-white industrial lamp casting deep shadows beneath his brow. Unyielding grim discipline and quiet moral fatigue, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 1.4 阿瑟·温斯洛主席（Chairman Arthur Winslow）
* **`asset_id`**：`PRT_LDR_ARTHUR_WINSLOW`
* **输出路径**：`assets/portraits/leaders/prt_ldr_arthur_winslow.png`
* **优先级**：`P1`（三曜财团董事会主席 / 幕后资本寡头与终局路线 A 阶段一 Boss）
* **人物视觉要点**：67 岁，三曜财团最高掌门人。外表优雅考究却透出一股“握手如真空铸铁般冰冷”的细思极恐非人疏离感（正典暗线：已被共鸣核心 REM 频段悄然反客为主）；一丝不苟向后梳拢的银白背头，皮肤苍白紧绷近乎缺乏活人血色，浅冰灰色的双眼冷静傲慢而略显空洞静止（切忌画成夸张邪神发光眼，保持极度克制的冷悚感）；身着三曜最顶级无菌珍珠白与镜黑纳米织物剪裁的高领主席礼服，衣领饰极细哑光金三螺旋几何纹章，耳后隐约可见抛光铂金神经直连微接口；背景为明镜站巅峰环·董事云廊的抛光黑曜石落地窗，窗外是一片略显虚假冰冷的人造蓝天全息穹顶与极细电青证券投影。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Blade Runner 2049, Succession, and Ex Machina, eyes positioned precisely on the upper-third horizontal line. Chairman Arthur Winslow, a gaunt, imperious 67-year-old male corporate megaconglomerate chairman of Tri-Helix Corp. Immaculately combed-back silver-white hair, unnaturally pale bloodless taut aristocratic skin with realistic fine wrinkles, cold pale ice-grey eyes with an unsettlingly still, calculating, subtly vacant gaze devoid of human warmth. Wearing an ultra-tailored sterile pearl-white and mirror-black nano-weave high-collar corporate executive coat accented with hairline matte-gold tri-helix geometric trim, a sleek platinum neural micro-port nestled discreetly behind his left ear. Standing inside the sterile Apex Spire obsidian-glass penthouse overlooking a subtly artificial cold holographic blue-sky dome and faint razor-thin cyan financial telemetry in shallow depth of field. Chilling sterile corporate hubris and faint uncanny detachment, crisp cool architectural lighting, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 1.5 埃琳娜·万斯执行董事（Director Elena Vance）
* **`asset_id`**：`PRT_LDR_ELENA_VANCE`
* **输出路径**：`assets/portraits/leaders/prt_ldr_elena_vance.png`
* **优先级**：`P0`（第一幕压轴现身 / 贯穿全篇的三曜核心对手与引路人）
* **人物视觉要点**：38 岁，三曜财团执行董事、“方尖碑计划”总负责人。极度冷静、优雅、充满压迫感，深栗黑长发利落束起；**左鬓角无缝嵌入一枚精密拉丝银色外置神经直连接口**；双眼异色对比极具辨识度——**右眼呈理智冰冷的浅灰色，左眼瞳孔深处永久烙印着一枚极细微、优雅旋转的紫金色星环（`#6A2C91` / `#D4AF5A`）**，眼下隐现极轻微的无梦失眠倦意；身着一尘不染的炭灰与无菌珍珠白拼接高领极简企业制服，领口绣极细哑光金三螺旋几何纹章；背景为明镜站暗黑曜石玻璃观测室，电青全息折线微光与冰冷星光映在无菌陶瓷墙面上。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Blade Runner 2049, Dune, and Death Stranding, eyes positioned precisely on the upper-third horizontal line. Director Elena Vance, a poised, razor-sharp 38-year-old female executive director of Tri-Helix Corp. Sleek dark hair pulled tightly back, pale sculpted aristocratic features with authentic fine skin pores and faint hidden trace of chronic sleeplessness. A precision brushed-silver neural data-link interface embedded cleanly along her left temple. Her right eye is cool analytical pale grey, while deep inside the iris of her left eye shimmers an ultra-delicate, razor-thin violet-and-pale-gold geometric concentric star-ring anomaly. Wearing an immaculate, razor-tailored charcoal-grey and sterile pearl-white high-collar minimalist corporate naval uniform with hairline gold tri-helix collar geometry. Standing inside a dark polished obsidian-glass orbital observation suite lit by cold starlight and faint sterile cyan holographic reflections in shallow depth of field. Cold pragmatic elegance and chilling cosmic composure, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 1.6 马库斯·克莱恩核销官（Commander Marcus Klein）
* **`asset_id`**：`PRT_LDR_MARCUS_KLEIN`
* **输出路径**：`assets/portraits/leaders/prt_ldr_marcus_klein.png`
* **优先级**：`P0`（第一幕关底 Boss / 三曜资产回收部清道夫指挥官）
* **人物视觉要点**：41 岁，冷血无情的特种外勤指挥官，“清算号”舰长。**左下颌至左半边面颊无缝包覆着一具冷峻无表情的哑光碳黑碳纤维战术半面甲**（表面带极细的嵌入式生物遥测缝与极微弱冷青指示微光，严禁做成笨重防毒面具）；暴露的右半张脸整洁冷峻，浅灰右眼完全扁平无情绪，宛如正在核销坏账的冷酷审计员；身着剪裁锐利、一尘不染的高领哑光黑与冷白三曜企业特种作战制服；背景为“清算号”折光级驱逐舰无菌暗玻璃舰桥，锐利电青全息锁定线与深空微光。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Blade Runner 2049 and Death Stranding, eyes positioned precisely on the upper-third horizontal line. Commander Marcus Klein, a cold, utterly emotionless 41-year-old male corporate special-ops liquidator of Tri-Helix Corp. Neatly trimmed dark hair; the lower-left jaw and left cheek of his face are seamlessly encased in a sleek, expressionless matte-black carbon-fiber tactical half-mask with hairline recessed biometric sensors and a microscopic cold-cyan telemetry slit. His exposed right pale grey eye is completely flat, clinical, and analytical like an auditor reviewing a balance sheet, showing authentic skin texture. Wearing a crisp, spotless high-collar matte obsidian-black and pearl-white tailored futuristic corporate combat uniform. Standing inside a sterile dark-glass stealth destroyer bridge illuminated by crisp cyan holographic targeting grids and cold starlight in shallow depth of field. Chilling emotionless corporate lethality, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 1.7 伊莱亚斯·沃德大司铎（High Vigil-Prior Elias Ward）
* **`asset_id`**：`PRT_LDR_ELIAS_WARD`
* **输出路径**：`assets/portraits/leaders/prt_ldr_elias_ward.png`
* **优先级**：`P0`（守灯修会最高领袖 / 第七任守夜大司铎）
* **人物视觉要点**：74 岁，清瘦微佝偻却极具悲悯尊严的老苦行司铎。整齐修剪的银白长须，清澈坚定而带深深哀愁的暗色双眸（注：常态立绘采纳 `02_order_of_the_wick.md` 74 岁双目清明版；若第三幕峰会需战损变体，可局部叠覆半眼铅灰亚麻布条），风霜深刻的皱纹间沾染极淡的细微铅粉灰尘；身披洗得发白、补丁摞补丁的素土灰褐粗帆布防辐射铅衬苦行大袍，颈肩套着老式磨损工业呼吸阀，胸前悬垂一只由 `S.C. 1` 旧帝国工业压力表外壳改装的氧化黄铜小钟坠；背景为长明修道院幽暗钢铅巨钟殿堂，纯以暖琥珀低压钠灯光与淡淡艾草焚香微烟布光，虚化背景可见庞大氧化黄铜钟弧面。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Dune, Silence, and Children of Men, eyes positioned precisely on the upper-third horizontal line. High Vigil-Prior Elias Ward, a gaunt, deeply dignified 74-year-old male ascetic industrial abbot of the Order of the Wick. Neatly trimmed silver-white beard, clear steadfast sorrowful dark eyes, deeply weathered wrinkled skin faintly dusted with fine grey metallic lead grit. Wearing a heavily patched, faded ash-brown coarse canvas and linen monastic great-robe lined internally with thick flexible radiation-lead matting, a battered utility breather collar resting around his shoulders, and an antique tarnished brass miniature bell pendant fashioned from an old industrial pressure-gauge housing hanging at his chest. Standing inside a cavernous dim riveted-steel and lead orbital bell-chamber lit purely by warm amber low-pressure sodium lamps and subtle drifting incense smoke, with the immense weathered curve of a solid tarnished brass resonance bell softly visible in shallow depth of field. Profound quiet humility and tragic stoic wisdom, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 1.8 赛琳娜·维恩会长（Chairwoman Serena Vane，“镀金寡妇”）
* **`asset_id`**：`PRT_LDR_SERENA_VANE`
* **输出路径**：`assets/portraits/leaders/prt_ldr_serena_vane.png`
* **优先级**：`P0`（自由航商行会七星理事会轮值会长 / 灰烬四号掌权者）
* **人物视觉要点**：45 岁，精明凌厉且自带商海杀伐雍容气场的行会巨头。深栗色卷发一丝不苟地盘于脑后，锐利深邃的榛褐色审视眼眸、紧抿的精算嘴角与真实岁月细纹；身穿裁剪凌厉的深浓缩咖啡棕重型防辐射商旅大衣，衣襟饰褪色暗鎏金刺绣与氧化黄铜扣；**左手微抬轻抵下颌或衣领附近，清晰展露三枚古旧暗金印戒——每枚戒面镶嵌一颗泛着微冷灰白光泽的半透明原生镇静铅盐晶体**；背景为厚重装甲玻璃隔断的轨道大宗商品交易所，窗外暗橙矿港探照灯与货运巨船轮廓若隐若现，虚化的琥珀色老式行情显示牌点缀暗处。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Dune, Blade Runner 2049, and Succession, eyes positioned precisely on the upper-third horizontal line. Serena Vane, known as "The Gilded Widow", a razor-sharp, calculating 45-year-old female merchant syndicate chairwoman of the Gilded Syndicate. Dark chestnut hair swept back into an immaculate severe twist, poised aristocratic bone structure with cold appraising hazel eyes and authentic fine fatigue lines revealing ruthless survival. Wearing an impeccably tailored dark espresso-brown heavy radiation-weave mercantile coat trimmed with faded muted-gold embroidery and oxidized bronze clasps. Her raised left hand rests thoughtfully near her chin, clearly showcasing three antique tarnished-gold signet rings each inlaid with pale translucent raw calm-salt crystal facets. Standing inside a gritty opulent orbital commodities exchange overlooking dim orange mining floodlights and dusty freighter silhouettes through thick armored glass, analog amber ticker boards glowing softly in shallow depth of field. Dangerous elegance and pragmatic steel, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 1.9 “无名账房”霍勒斯（Horace, "The Nameless Ledger"）
* **`asset_id`**：`PRT_LDR_HORACE_LEDGER`
* **输出路径**：`assets/portraits/leaders/prt_ldr_horace_ledger.png`
* **优先级**：`P1`（盲角黑市实际统治者 / 全星区地下情报与暗网清算之王）
* **人物视觉要点**：对外年龄不详（约 58~64 岁），**极具标志性的黑色电影（Noir）隔窗剪影构图**！观众隔着一扇满是微划痕的厚重磨砂防弹铅玻璃柜台栅栏与一只锈蚀黄铜传声孔向内窥视；**上半张脸深埋在老式会计深绿半透明遮光帽檐（bookkeeper's eyeshade）投下的浓郁阴影中**，仅于上 1/3 眼线处隐约透出一双冷峻深邃的微光瞳影，一盏压低悬垂的暖黄台灯照亮他满是深壑沧桑的下颌、褪色深褐羊毛开衫领口，以及一只干枯修长、沾染旧蓝黑墨迹的左手——正精准拨动一架厚重纯手工氧化黄铜算盘，旁叠泛黄纸质黑账与冲压铜质信用筹码；空气尘埃浮光，幽闭而令人敬畏的暗网法则化身。
* **完整英文 Prompt**：
```text
Cinematic photorealistic noir dark sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Blade Runner 2049, Alien, and Tinker Tailor Soldier Spy, eye-line positioned on the upper-third horizontal line. Horace, "The Nameless Ledger", enigmatic 60-year-old black-market kingpin seen inside a cramped dim lead-lined derelict tax-barge teller room through a thick scratched security glass partition framed by tarnished iron bars and a vintage brass speaking-tube grille. His upper face and sharp watchful eyes remain heavily shrouded in deep noir shadow beneath the translucent dark-green visor of an antique bookkeeper's eyeshade; harsh warm amber desk-lamp light illuminates his deeply lined weathered lower jaw, collar of a worn dark wool cardigan, and a thin gnarled ink-stained hand deftly sliding solid tarnished-brass beads across an antique mechanical abacus near stacked paper ledgers. Claustrophobic shadowy atmosphere, drifting dust motes in warm lamp beams, chilling quiet authority, heavy 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 1.10 盲眼先知卡西乌斯·维尔（Prophet Cassius Veyl）
* **`asset_id`**：`PRT_LDR_CASSIUS_VEYL`
* **输出路径**：`assets/portraits/leaders/prt_ldr_cassius_veyl.png`
* **优先级**：`P0`（裂瞳教派创立者 / 守灯修会百年叛教大执事 / 核心哲学劲敌）
* **人物视觉要点**：68 岁（深度共鸣令外貌停留在瘦削枯槁如中世纪圣像的五十余岁）。苍白如干燥风化瓷石的皮肤，面容却透出一种令人脊背发凉的悲悯温柔与苦修尊严；身披早已褪色发黑的**旧守灯修会大执事长袍**，衣领与接缝处用极其精细干燥的象牙白钙化骨丝与骨扣重新缝合；**最核心异化：眼睑缺失/极度退化，苍白而异常平静的双目虹膜清晰纵向裂开为极细长的双缝裂瞳；太阳穴旁对称垂落三根纤细、洁净干燥的象牙白神经丝，轻贴凹陷颧骨宛如古老神圣垂饰（绝对零血腥脓液！）**；背景为无睑圣座幽暗的锈铁与苍白巨型骨肋圣殿，下方透出冷幽绿（`#6FE3A6`）生物灯膜微光与遥远红巨星微弱暗红轮廓光。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark sci-fi cosmic horror character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Dune, Scorn, and Prometheus, eyes positioned precisely on the upper-third horizontal line. Prophet Cassius Veyl, an austere, gaunt 68-year-old biomechanical cult prophet with dry weathered porcelain-pale skin and hauntingly serene, sorrowful ascetic dignity. Wearing a heavily faded blackened ancient monastic high-deacon robe cleanly stitched along the collar seams with delicate dry ivory calcified bone-filament clasps. His eyelids are absent, revealing stark, eerily calm pale eyes whose irises are each cleanly split vertically into narrow twin-slit pupils; three fine, dry, sterile ivory-white neural filaments emerge neatly from each temple and drape delicately along his hollow cheekbones like ancient ceremonial jewelry. Standing inside a cavernous shadowy cathedral chamber of rusted industrial iron ribs and pale dry bone arches lit softly from below by cold pale-mint bioluminescent membrane glow and faint crimson rim light. Sacred eerie tragedy, zero cheap gore or wet blood, hyper-realistic skin and dry bone micro-textures, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 1.11 赫克托·瓦伦丁博士（Dr. Hector Valentin）
* **`asset_id`**：`PRT_LDR_HECTOR_VALENTIN`
* **输出路径**：`assets/portraits/leaders/prt_ldr_hector_valentin.png`
* **优先级**：`P1`（回声研究院激进派首席星门工程师 / 第三幕 M3-1 擅启星门元凶）
* **人物视觉要点**：48 岁，绝望而狂热的普罗米修斯式科学家。身材瘦长棱角分明，凌乱斑白的深灰黑头发，深陷眼窝里燃烧着近乎病态的炽烈理智与长期失眠红丝，脸颊隐现工程舱热汗与油渍；身着半敞的磨损深炭灰学术工程大衣，内衬深色阻燃工装，肩腰处隐约可见向上延伸的**粗重钛合金与液压机械外骨骼支撑背带**（当年星门电弧烧毁双腿膝下所致）；胸前紧握一支边缘焦黑的黄铜星门图纸筒；背景为钟摆站幽暗高能星门导管舱，粗大黑钢高压电缆与闪烁的苍白电弧蓝光在脸上投下剧烈明暗对比。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Dune, Oppenheimer, and Blade Runner 2049, eyes positioned precisely on the upper-third horizontal line. Dr. Hector Valentin, a fierce, gaunt 48-year-old male radical star-gate physicist of the Echo Institute. Sharp angular cheekbones, unkempt dark greying hair, deeply hollowed eyes burning with sleep-deprived Promethean obsession and tragic intensity, subtle sheen of sweat and authentic skin pores. Wearing a weathered dark charcoal academic engineering coat left half-open over a rugged dark flame-retardant work shirt and heavy titanium-and-hydraulic mechanical exoskeleton harness straps visible across his torso, gripping a scorched brass ring-gate schematic cylinder near the lower frame. Standing inside a dim cavernous star-gate power conduit bay lined with thick matte-black steel cables, flickering pale ice-blue electric arc reflections cutting across his face. High-contrast chiaroscuro drama, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 1.12 格雷戈里·索恩（Gregory Thorne）
* **`asset_id`**：`PRT_LDR_GREGORY_THORNE`
* **输出路径**：`assets/portraits/leaders/prt_ldr_gregory_thorne.png`
* **优先级**：`P2`（回声研究院资产与外联主任 / 功利派幕后推手与三曜内鬼）
* **人物视觉要点**：53 岁，在象牙塔里精于政治与资金交易的官僚学者。梳理得油亮规整的银灰鬓发、略微浮肿却保养精致的面庞、习惯性挂着礼貌虚伪微抿弧度的嘴角，细长双眼中藏着精明算计与暗怀鬼胎的冷漠；身着剪裁考究胜过普通研究员的深蓝灰研究院礼服长袍，**颈间醒目地系着一条昂贵的明镜产珍珠白真丝领巾与细金别针**，暗示其与三曜财团的秘密金钱往来；背景为钟摆站上环明亮体面的玻璃隔断办公室，虚化的财务拨款终端冷蓝微光与整齐装订的采购卷宗。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Succession, Dune, and Blade Runner 2049, eyes positioned precisely on the upper-third horizontal line. Gregory Thorne, a polished, calculating 53-year-old male academic bureaucrat and logistics director of the Echo Institute. Meticulously slicked-back salt-and-pepper hair, slightly soft well-kept face with realistic pores, shrewd narrow eyes behind a thin rehearsed polite half-smile masking cynical opportunism. Wearing an immaculately tailored dark slate-blue institutional greatcoat noticeably finer than standard academic wear, paired prominently with an expensive pearl-white silk cravat imported from Specular Station fastened by a slim gold pin. Standing inside a tidy upscale upper-ring orbital glass-walled administrative office with faint cool cyan procurement spreadsheets and neat archival folders in shallow depth of field. Subtle corporate duplicity inside an academic ivory tower, crisp neutral-cool lighting, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 1.13 讨债人“秃鹫”巴雷特（"Vulture" Barrett）
* **`asset_id`**：`PRT_LDR_VULTURE_BARRETT`
* **输出路径**：`assets/portraits/leaders/prt_ldr_vulture_barrett.png`
* **优先级**：`P0`（序章 M0-1 沉锚废港开场第一位对峙 NPC）
* **人物视觉要点**：46 岁，沉锚废港令人厌恶的高利贷放贷人。瘦削阴鸷、鹰钩鼻、脸色带着底层缺氧空间的蜡黄油光，下巴蓄着凌乱灰褐胡茬，冷笑时眼神刻薄贪婪如盯上腐肉的秃鹫；身穿油污斑驳、领口发亮的重型暗褐人造革与粗帆布防寒夹克，脖颈挂一条磨损的廉价暗铜链，一只手微抬在画面下沿轻轻敲击一块屏幕裂角的黑色重工债务清算数据板；背景为锈带星系·沉锚废港四号泊位气闸，昏黄闪烁的低压钠灯、满是焊疤滴漏冷却液的暗锈钢壁与阴冷薄雾。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Alien (1979), The Expanse, and Outland, eyes positioned precisely on the upper-third horizontal line. "Vulture" Barrett, a gaunt, predatory 46-year-old male orbital loan shark of Anchor-Down Scrapyard. Sharp aquiline nose, sallow oxygen-deprived gritty skin with authentic pores, oily brow, scraggly grey-brown stubble, and cold sneering dark eyes appraising human flesh like scrap tonnage. Wearing a grease-stained dark brown heavy industrial leather-and-canvas dock jacket over a worn thermal henley with a tarnished brass chain at his neck, one scarred hand near the bottom frame holding a battered black datapad with a cracked corner screen. Standing at a grim rusted spaceship docking airlock lit by flickering dirty amber sodium vapor lamps, corroded welded steel bulkheads, and cold venting coolant mist in shallow depth of field. Gritty ruthless working-class noir realism, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 1.14 塞拉菲娜·莫尔舰长（Captain Seraphina Morel）
* **`asset_id`**：`PRT_LDR_SERAPHINA_MOREL`
* **输出路径**：`assets/portraits/leaders/prt_ldr_seraphina_morel.png`
* **优先级**：`P1`（裂瞳教派先锋突击舰“破布号”舰长 / 第三阶剥皮圣徒）
* **人物视觉要点**：36 岁，昔日灰烬矿女、如今以阶级复仇为燃料的冷酷裂瞳女舰长。剃极短的深色发茬，神情决绝凌厉；**左半边脸颊、下颌与锁骨干净利落地改造融铸为光滑、干燥、哑光象牙白的钙化骨甲板，边缘以细小暗钛金属微钉精确紧固（严禁血肉模糊或粘液！）**，三根哑光黑编织神经电缆从剃光的后颈稳稳连入背后铁质指挥椅；完好的右半张脸保留风霜冷硬的底层矿工肤质，右眼虹膜是一道泛着极微冷光的纵向裂瞳；穿着补丁重工暗灰宇航服领口与骨肋护胸；背景为暗红恒星背光与冷幽绿仪器光交织的裂睑级战舰昏暗舰桥。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark sci-fi biomechanical character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Blade Runner 2049, Alien, Scorn, and Dead Space, eyes positioned precisely on the upper-third horizontal line. Captain Seraphina Morel, a fierce, hardened 36-year-old female Split-Pupil rebel warship commander. Shaved dark hair and an incandescent, bitter glare. The left side of her cheek, jawline, and collarbone are cleanly fused with sculpted, dry, matte ivory-white calcified bone plating precision-bolted with tiny dark titanium micro-pins—completely sterile and dry with zero gore; three matte-black braided neural conduits curve from behind her neck into a stark dark-iron bridge chair. Her intact right side displays weathered former-miner skin texture and a sharp, cold eye with a crisp vertically split pupil catching faint bioluminescent light. Wearing a patched dark industrial pressure-suit collar layered beneath dry bone-ribbed chest armor. Dramatic crimson red-giant rim lighting colliding with cold pale-mint bridge telemetry in shallow depth of field. Tragic revolutionary fury and cold biomechanical elegance, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

## 二、全周期 16 名可招募军官肖像（16 名军官 / 17 张，精确对应 `OFF_01` ~ `OFF_16`）

> **设计说明**：严格与 `docs/systems/01_officers_colonies_and_progression_60h.md` 全 16 名军官档案一一映射。其中 **`OFF_06` 索菲亚·陈博士** 按主线核心视觉弧光拆分为 **双规格资产卡**（`06A` 第一/二幕戴防折射铅玻璃护目镜版、`06B` 第三幕 M3-3C 亲手摘镜蜕变版），Codex 制作时须锁定同一张面部参考图或同一 Seed + FaceID 保障两人为 100% 同一人物！

### 2.1 `OFF_01`｜罗德里克·格雷（Roderick Grey）
* **`asset_id`**：`PRT_OFF_01_RODERICK_GREY`
* **输出路径**：`assets/portraits/officers/prt_off_01_roderick_grey.png`
* **优先级**：`P0`（序章初始首席大副 & 轮机长 / 玩家人性锚点）
* **人物视觉要点**：52 岁，满脸花白胡茬的老牌星际轮机长，眼角深刻笑纹与疲惫却极其忠实稳重的灰色双眼，鼻梁与额头留有多年机舱风霜痕迹；身穿褪色、领口与肩头沾着些许机油污渍的深橄榄灰重型帆布舰用连体工装服，内搭磨损暖灰高领打底衫，左胸口袋夹着一根氧化旧黄铜怀表链；背景为狭小却透着烟火暖光的旧式工业旗舰舰桥，模糊钢板舱壁、模拟压力仪表盘与温和琥珀控台反光映在脸上。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Alien (1979) and The Expanse, eyes positioned precisely on the upper-third horizontal line. Roderick Grey, a weathered, dependable 52-year-old male veteran deep-space chief engineer and first officer. Thick salt-and-pepper stubble, rugged honest face with deep laugh lines, authentic skin pores, and tired steadfast grey eyes. Wearing a faded grease-smudged dark olive-grey heavy canvas shipboard jumpsuit over a worn charcoal thermal turtleneck, an antique tarnished brass pocket-watch chain tucked neatly into his chest pocket. Standing inside a cramped, lived-in industrial spaceship bridge with riveted steel bulkheads, analog dial gauges, and soft warm amber console glow illuminating one side of his weathered face in shallow depth of field. Grounded, fiercely loyal working-class warmth, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.2 `OFF_02`｜老矿工马尔科（Marco）
* **`asset_id`**：`PRT_OFF_02_MARCO`
* **输出路径**：`assets/portraits/officers/prt_off_02_marco.png`
* **优先级**：`P0`（第一幕 M1-3 灰烬四号矿港幸存者 / 高抗压损管官）
* **人物视觉要点**：58 岁，在灰烬四号 B-7 深井挖了三十年镇静铅盐的老实人。微驼背、皮肤粗糙黝黑带深邃皱纹与洗不净的细微灰白铅盐粉尘，略带“灰肺”病容的温和乌青眼底却藏着极为质朴坚韧的父爱神情；身穿沾满矿渣尘渍的褪色暗橙褐重工矿井帆布作业服，颈间挂着擦伤严重的旧式防尘过滤呼吸面罩，左胸口袋露出一角用黑电工胶带粘修过的巴掌大**蓝格子记工小本**；背景为幽暗温暖的灰烬矿井通道/战舰轮机舱，昏黄防爆矿灯与工业蒸汽微光。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Alien (1979), Outland, and Children of Men, eyes positioned precisely on the upper-third horizontal line. Marco, a humble, weathered 58-year-old male veteran asteroid salt-miner from Cinder-IV. Deeply creased sunless working-class face dusted faintly in the pores with pale grey mineral grit, tired dark-rimmed honest brown eyes radiating quiet stubborn resilience and gentle paternal warmth, thinning greying hair. Wearing a dust-stained faded rust-orange and charcoal heavy canvas mining work-jacket with a scratched industrial dust-respirator hanging loosely around his neck; the corner of a battered blue-checkered pocket ledger held together with black electrical tape peeks from his breast pocket. Background shows a dim humid spaceship engine-room bulkhead lit by warm dusty amber work-lamps and subtle steam haze in shallow depth of field. Profound ordinary human dignity, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.3 `OFF_03`｜莱纳斯·维尔（Linus Vale）
* **`asset_id`**：`PRT_OFF_03_LINUS_VALE`
* **输出路径**：`assets/portraits/officers/prt_off_03_linus_vale.png`
* **优先级**：`P0`（第一幕 M1-1 天体测绘学者 / 领航与异常测绘官）
* **人物视觉要点**：31 岁，重度咖啡因与铅盐依赖、语速极快的神经质年轻天体物理学家。凌乱的棕色卷发，眼袋与黑眼圈极深，眼神焦虑敏锐而闪烁着纯粹的科学赤诚；穿着皱巴巴的深海蓝灰研究院针织毛衣，外罩一件敞开的米白色实验室多口袋背心（塞满卷起的纸质星图与记录笔，指尖略沾蓝墨水）；**标志性配饰：脖颈上用三条磨损皮绳并排挂着三块不同款式的老式机械秒表**；背景为钟摆站拥挤的天文测绘室，贴着银灰防辐射铅箔条的舷窗、淡青色星图曲线与墙上老式机械挂钟。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Arrival, Interstellar, and Blade Runner 2049, eyes positioned precisely on the upper-third horizontal line. Linus Vale, a nervous, hyper-intelligent 31-year-old male astrophysicist of the Echo Institute. Messy tousled brown hair, pronounced dark sleepless eye-bags, authentic pale skin pores, and wide anxious searching eyes filled with earnest scientific curiosity. Wearing a crumpled navy-grey knit sweater beneath an open weathered off-white technical lab vest stuffed with rolled paper star-charts and drafting pens; prominently hanging around his neck on worn leather cords are three distinct vintage analog mechanical stopwatches. Standing inside a cramped orbital observatory bridge with pale ice-cyan star-decay plots, old mechanical wall clocks, and silver anti-radiation lead-foil strips taped along a viewport in shallow depth of field. Exhausted academic authenticity, cool-warm mixed cinema lighting, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.4 `OFF_04`｜伊芙琳·科斯（Evelyn Koss）
* **`asset_id`**：`PRT_OFF_04_EVELYN_KOSS`
* **输出路径**：`assets/portraits/officers/prt_off_04_evelyn_koss.png`
* **优先级**：`P0`（第一幕 M1-2 缄默塔暗线档案员 / 电子战黑客与潜行情报官）
* **人物视觉要点**：29 岁，曾在铁幕无窗缄默塔底层录入磁带卷宗的年轻女性文官，因执着追查失踪兄长而叛逃。瘦削敏捷、长期不见阳光的清冷白皙肤色，利落深褐短发别在耳后，眼神高度警觉、隐忍锋利而藏着深切悲伤；身着洗旧的深铁灰低阶文官高领工作夹克，斜挎一条装有微型解码插头的暗色皮带，**颈间半藏半露地垂挂着一只老式便携微缩胶片放大镜，以及一枚磨损擦亮的旧铁幕军籍金属身份牌（失踪兄长遗物线索）**；背景为幽暗隐秘的黑市隔间或旧式磁带数据机柜，冷淡绿蓝频谱指示微光勾勒侧脸。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Blade Runner 2049, Children of Men, and Tinker Tailor Soldier Spy, eyes positioned precisely on the upper-third horizontal line. Evelyn Koss, a sharp, guarded 29-year-old female former archive clerk turned covert intelligence hacker. Slender pale face from years inside windowless bunkers, dark brown short hair tucked neatly behind one ear, watchful intelligent dark eyes carrying quiet grief and steely resolve, realistic skin texture. Wearing a faded dark iron-grey utilitarian high-collar clerk jacket with a slim matte-black data-patch strap across her shoulder, a compact vintage microfilm loupe and a scratched steel military dog-tag resting against her collarbone. Standing inside a shadowy subterranean data-vault corridor with vintage magnetic tape reels and dim pale-teal signal analyzer reflections in shallow depth of field. Tense covert espionage atmosphere, dramatic chiaroscuro rim lighting, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.5 `OFF_05`｜马修斯修士（Brother Matthias）
* **`asset_id`**：`PRT_OFF_05_MATTHIAS`
* **输出路径**：`assets/portraits/officers/prt_off_05_matthias.png`
* **优先级**：`P0`（第一幕 M1-3 慈悲巡礼司铎 / 舰队牧师与铅封稳压官）
* **人物视觉要点**：56 岁，出身矿船焊工的硬汉温和派修士。宽肩敦实，经历太空风霜的沉稳宽阔面庞，整齐灰褐短须，温和悲悯而极其坚定的深色双眸；身披厚重粗糙的素土灰褐防辐射铅衬苦行兜帽与缝补粗帆布长袍（下摆肩头带微尘耐磨感），领口套着磕掉漆的旧工业防尘呼吸阀，**左肩带显眼地悬垂一柄被常年握持磨亮的实心小黄铜醒钟**；背景为铆接厚铅板的工业修道院船舱走廊，暖琥珀色低压钠灯如黑暗中的微弱烛火映亮半边脸颊。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Dune, Silence, and Alien, eyes positioned precisely on the upper-third horizontal line. Brother Matthias, a sturdy, battle-weathered 56-year-old male ascetic space-monk and former ship welder of the Order of the Wick. Broad honest weathered face with authentic skin pores, neat greying short beard, and steady compassionate dark eyes carrying quiet hard-won strength. Wearing a heavy coarse ash-brown radiation-shielded lead-lined monastic cowl and rough stitched utility robe over a battered industrial breather collar, with a small hand-polished solid tarnished brass hand-bell hanging prominently from his leather shoulder strap. Standing inside a dim industrial cathedral-like spaceship corridor lined with thick riveted matte lead plates illuminated softly by warm amber candle-like sodium lamps in shallow depth of field. Stoic human warmth against cosmic darkness, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.6A `OFF_06`（常态版）｜索菲亚·陈博士 · 防折射铅玻璃护目镜版（Dr. Sophia Chen — Goggled）
* **`asset_id`**：`PRT_OFF_06A_SOPHIA_GOGGLES`
* **输出路径**：`assets/portraits/officers/prt_off_06a_sophia_goggles.png`
* **优先级**：`P0`（第一幕 M1-4 营救目标 / 第一至二幕常态立绘）
* **人物视觉要点**：34 岁东亚裔女性，原三曜财团“方尖碑计划”叛逃首席架构师。疲惫消瘦、凌乱黑发仓促束在脑后、颊边碎发微乱，嘴唇略干紧绷；**最核心标志：正戴着一副厚重的工业金属框防折射铅玻璃护目镜（镜片呈极淡灰绿抗折射重玻璃质感，略微透出其后高度警觉且藏着创伤阴影的棕黑双眸）**；身着皱巴巴、在肩袖与翻领处胡乱贴着哑光黑色防静电绝缘胶带的旧白色科研大褂，内套深灰宇航作业内服，胸前微露老式机械打孔纸带卷；背景为昏暗废弃的 K-19 孤站/贴满铅箔的隔音实验舱，零星故障暗红应急灯与失焦老式机械打字机轮廓。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Arrival, Blade Runner 2049, and Alien, eyes positioned precisely on the upper-third horizontal line. Dr. Sophia Chen, an exhausted, intensely alert 34-year-old East Asian female fugitive quantum resonance engineer. Tousled dark hair hastily tied back with loose strands framing her tense pale face, authentic natural skin texture and faint under-eye fatigue. Wearing a pair of thick, heavy industrial brushed-steel anti-refraction leaded-glass protective goggles directly over her eyes, the slightly grey-green tinted thick lenses dimly revealing her haunted, sharp intelligent gaze behind them. Dressed in a crumpled white corporate lab coat messily patched along the collar and lapels with matte-black anti-static insulation tape over a rugged dark charcoal EVA under-suit, punched paper data-tape tucked near her chest pocket. Standing inside a shadowy lead-foiled orbital relay server room with dark powered-off monitors and faint flickering emergency red-amber indicator lights in shallow depth of field. Paranoid survival realism, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.6B `OFF_06`（第三幕蜕变版）｜索菲亚·陈博士 · 摘镜直视深渊版（Dr. Sophia Chen — Act 3 Unmasked）
* **`asset_id`**：`PRT_OFF_06B_SOPHIA_UNMASKED`
* **输出路径**：`assets/portraits/officers/prt_off_06b_sophia_unmasked.png`
* **优先级**：`P0`（第三幕 M3-3C 苍白潮汐蜕变高光 & 第四幕战前告别专用立绘）
* **人物视觉要点**：**必须与 `PRT_OFF_06A_SOPHIA_GOGGLES` 保持 100% 同一人物面容一致性（建议 Codex 使用 `06A` 的 FaceID / IP-Adapter 锁定五官）！** 34 岁东亚裔女性，**已亲手彻底摘下那副戴了两年的厚重铅玻璃护目镜（护目镜解开松松垂挂在颈间衣领上，不再遮蔽双眼）**，完整展露一双极其清澈、虽带长途远征疲惫却燃烧着炽烈人类理性与倔强勇气的棕黑色眼睛（**绝无紫金狂乱畸变**，呈现纯粹清醒的人类锋芒与释然坚毅）；同样穿着贴有哑光黑绝缘胶带的旧白大褂与深灰宇航内服；背景为舰桥实验室暖黄台灯与窗外遥远苍白潮汐冷蓝微光交错映照，充满史诗级人物弧光的温暖与力量。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Arrival, Blade Runner 2049, and Interstellar, eyes positioned precisely on the upper-third horizontal line. Dr. Sophia Chen, the exact same 34-year-old East Asian female quantum resonance engineer, now transformed with quiet unshakable resolve. Tousled dark hair loosely tied back, natural realistic skin pores with faint fatigue yet luminous fierce clarity. Her heavy thick anti-refraction leaded-glass protective goggles are completely removed and hang loosely around her neck against her collar, fully revealing clear, unclouded, intensely determined dark brown human eyes burning with pure rational defiance and hard-won courage—zero cosmic eye mutation. Wearing her signature crumpled white lab coat patched with matte-black anti-static insulation tape over a dark charcoal EVA under-suit. Lit gently on one side by a warm yellow desk lamp near an analog typewriter and rim-lit on the other by cool distant blue-silver nebula light through a ship viewport in shallow depth of field. Triumphant human resilience and emotional catharsis, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.7 `OFF_07`｜卡特琳娜·沃尔夫（Katarina Wolf）
* **`asset_id`**：`PRT_OFF_07_KATARINA_WOLF`
* **输出路径**：`assets/portraits/officers/prt_off_07_katarina_wolf.png`
* **优先级**：`P1`（第二幕初 · 铁誓铸铁堡招募 / 退役重炮上校与战列舰长）
* **人物视觉要点**：49 岁，因在 `S.C. 174` 盐冢战役抗命掩护民船而被冷藏十年的铁幕重炮女上校。冷峻硬朗的骨骼线条，深灰褐短发利落束紧，眼神犀利沉着、自带久经沙场与十年冷板凳磨出的冷傲坚毅，右眉尾至太阳穴留有细小弹片旧痕；身穿一件卸去现役军衔星却依旧笔挺厚重的磨损暗铁灰铁幕海军重炮夹克（翻领处保留褪色暗红内衬与一枚旧炮术准星磨损压印）；背景为铸铁堡厚钢无窗舰桥，模拟黄铜炮控仪表与炽橙实弹发射提示微光。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Dune, Battlestar Galactica, and The Expanse, eyes positioned precisely on the upper-third horizontal line. Katarina Wolf, a formidable, battle-hardened 49-year-old female cashiered heavy-artillery colonel of the Iron Directorate. Sharp Nordic-Slavic bone structure, practical salt-and-pepper hair pulled tightly back, authentic weathered skin pores, a faint faded shrapnel scar near her right temple, and fierce steely blue-grey eyes marked by ten years of proud defiance. Wearing a heavy worn dark gunmetal-grey brutalist fleet officer jacket with stripped rank shoulder-tabs showing darker stitched outlines, faded dark crimson high collar trim beneath. Standing inside a cramped windowless armored battleship fire-control room surrounded by dull steel bulkheads, analog mechanical range dials, and warm fiery-orange ballistic telemetry glow in shallow depth of field. Unflinching veteran lethality and quiet honor, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.8 `OFF_08`｜“黑帆”瓦西里·克罗夫（Vasily "Black-Sail" Krov）
* **`asset_id`**：`PRT_OFF_08_VASILY_KROV`
* **输出路径**：`assets/portraits/officers/prt_off_08_vasily_krov.png`
* **优先级**：`P1`（第二幕 · 断桥港与黑礁招安 / 前海盗头目与突袭掠夺官）
* **人物视觉要点**：44 岁，二十年前曾抢财团藻胶救济废港饥荒的江湖枭雄与前海盗王。粗犷精悍，凌乱深棕长发混着些许灰丝、修剪随性的络腮短须、横过鼻梁的一道陈年硬朗刀疤，灰蓝双眼闪烁着野狼般的狡黠与刀尖舔血的胆气，嘴角带一丝玩世不恭的冷笑；身着拼接打补丁的暗炭黑与锈棕重型宇航皮夹克，缝着褪色的黑帆/黑市旧臂章，脖颈松松挂着一副擦花镀铬防眩风镜与老旧实弹挂带；背景为断桥港三不管昏暗酒馆或改装快船驾驶舱，脏琥珀钠灯与暗红雷达微光。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of The Expanse, Alien, and Outland, eyes positioned precisely on the upper-third horizontal line. Vasily "Black-Sail" Krov, a rugged, charismatic 44-year-old male former space-pirate captain and raider of the outer fringes. Unkempt dark brown hair streaked with grey, scruffy rugged beard, a distinct weathered blade scar across the bridge of his nose, and shrewd reckless pale blue-grey eyes paired with a wry half-smirk. Wearing a heavily worn patched matte-black and rust-brown heavy flight leather jacket stitched with faded salvage-yard patches, a pair of scratched steel anti-glare aviator goggles hanging loosely around his neck over a dark utility harness. Standing inside the gritty dim cabin of a retrofitted blockade-runner lit by dirty amber overhead bulbs and faint crimson tactical console glow in shallow depth of field. Roguish frontier charisma and dangerous cunning, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.9 `OFF_09`｜赛拉斯·奥恩（Silas Orne）
* **`asset_id`**：`PRT_OFF_09_SILAS_ORNE`
* **输出路径**：`assets/portraits/officers/prt_off_09_silas_orne.png`
* **优先级**：`P1`（第二幕 · 明镜站/双子锁密会招募 / 叛逃三曜折隙战术官与无人机大师）
* **人物视觉要点**：35 岁，克莱恩昔日副手，因在“资产核销顺序表”上看见自己名字而携密钥叛逃。瘦削冷峻、五官立体克制，极短深色寸发，苍白冷峻的眼底透着极致理性精算与挣脱枷锁后的紧张戒备；**右耳后下方清晰可见一处手动强行拔除三曜神经绑定芯片后留下的微红金属插口伤痕（体现切断财团主脑契约的叛逃印记）**；身着抹去三曜徽标痕迹的哑光黑与冷灰高领战术内甲，外搭一件深色无标识民间防寒外衣以掩盖前身份；背景为昏暗轨道机库与微弱电青无人机群遥测光纹。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Blade Runner 2049, Death Stranding, and Ex Machina, eyes positioned precisely on the upper-third horizontal line. Silas Orne, a lean, razor-focused 35-year-old male defected Tri-Helix phase-tactics officer and drone commander. Closely buzzed dark hair, pale angular features with realistic fine skin pores, intensely guarded analytical grey eyes showing restrained tension of a hunted operative. Visible behind his right ear and upper neck is a small muted titanium neural socket with subtle faint redness where a corporate control chip was forcibly disconnected. Wearing a stripped-insignia matte obsidian-black and cool-grey high-collar corporate flight under-suit layered beneath an unbranded dark charcoal civilian utility jacket. Standing inside a dimly lit orbital hangar bay with cool electric-cyan autonomous drone telemetry grids glowing softly in shallow depth of field. Cool tactical precision and quiet rebellion, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.10 `OFF_10`｜米拉·索伦森（Mira Sorensen）
* **`asset_id`**：`PRT_OFF_10_MIRA_SORENSEN`
* **输出路径**：`assets/portraits/officers/prt_off_10_mira_sorensen.png`
* **优先级**：`P1`（第一幕末/第二幕初 · 旧枢断桥港招募 / 行会军需贸易大副）
* **人物视觉要点**：28 岁，“镀金寡妇”赛琳娜·维恩叛逆的养女兼前首席账房，因痛恨行会放任掺假铅盐致穷人丧命而出走。精干明快、充满锋利朝气与底层同理心，利落的深金棕齐肩短发，双眸清亮犀利带着顶级精算师的敏锐与不肯妥协的倔强；身穿剪裁干练实用的工业赭棕与炭灰双排扣商旅马甲夹克，搭配磨损白棉高领衫，胸袋别着复古黄铜计算尺/钢笔夹，**刻意不佩戴干妈那种奢华的铅盐金戒**，只露出一块实用的老式机械清算计时表；背景为喧嚣的旧枢断桥港期货大厅边缘，温暖琥珀灯光与集装箱铁架光斑。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of The Expanse, Dune, and Blade Runner 2049, eyes positioned precisely on the upper-third horizontal line. Mira Sorensen, a sharp, spirited 28-year-old female former guild chief accountant and quartermaster from Broken-Span Megaport. Neat shoulder-length dark honey-brown hair, expressive intelligent hazel eyes combining razor-sharp mercantile acumen with fierce moral defiance, authentic natural skin texture and subtle freckles. Wearing a crisp practical ochre-brown and charcoal tailored merchant utility vest-jacket over a soft worn off-white high-neck shirt, brass drafting pen clipped to her lapel—deliberately devoid of aristocratic jewelry. Standing near the bustling edge of a gritty orbital trade exchange balcony with warm amber market ticker lights, steel shipping girders, and drifting port haze in shallow depth of field. Grounded pragmatic competence and principled grit, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.11 `OFF_11`｜伊莎贝尔·莫恩（Isabelle Mourne）
* **`asset_id`**：`PRT_OFF_11_ISABELLE_MOURNE`
* **输出路径**：`assets/portraits/officers/prt_off_11_isabelle_mourne.png`
* **优先级**：`P1`（第二幕中 · 断钟星系获救 / 半异化“白塔盲女”与超空间盲航领航员）
* **人物视觉要点**：30 岁，在无锚定漂流小艇上直视苍白漂流层而双目失明却保留清醒人类心智的奇迹幸存者。消瘦清冷、皮肤如缺乏日光却细腻苍白的月下静雕，柔顺深黑长发自然披落肩头，面容安详悲悯、微侧耳畔宛如正倾听不可见的重力井低语；**最核心标志：失明的双眼瞳孔与虹膜完全化为纯净微光的乳白结晶态（milky-white opalescent crystalline blind eyes），不带痛苦或狰狞，只透出空灵静谧的悲伤与穿透迷雾的深邃感**；身穿厚重深灰亚麻防寒领航披风与遮光高领内衫（呼应畏光创伤）；背景为彻底熄灭强灯的幽暗舰船观测舱，仅一缕冷银苍白星雾微光柔和勾勒面庞轮廓。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark sci-fi cosmic mystery character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Arrival, Dune, and Solaris, eyes positioned precisely on the upper-third horizontal line. Isabelle Mourne, an ethereal, serene 30-year-old female blind hyperspace navigator rescued from the Pale Drift. Delicate pale complexion with realistic fine skin pores, long dark hair framing her still, listening face with quiet human tenderness and profound calm. Her blind eyes are completely transformed into luminous, smooth milky-white opalescent crystalline irises with faint prismatic depth—serene and otherworldly, zero pain or horror gore. Wearing a heavy dark ash-grey woven wool navigation shawl and high protective linen collar suited to dimly lit quarters. Seated inside a pitch-dim light-shielded astrogation chamber lit softly from one side by pale cool silver-white nebula mist glowing faintly through distant frosted glass in shallow depth of field. Haunting quiet poetic grace, soft low-key cinema lighting, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.12 `OFF_12`｜阿德里安·霍克上尉（Captain Adrian Hawke）
* **`asset_id`**：`PRT_OFF_12_ADRIAN_HAWKE`
* **输出路径**：`assets/portraits/officers/prt_off_12_adrian_hawke.png`
* **优先级**：`P1`（第二幕后 · 回廊星系低温方舟唤醒 / 原初帝国舰队战术官）
* **人物视觉要点**：生理年龄 37 岁（自 `S.C. 0` 大缄默前夜沉睡两百零四年苏醒的旧时代军人）。五官端正古典、自带沉渊星区已绝迹两百年的黄金时代海军军官仪态与深沉的隔世悲怆；梳理规整的深棕微卷发，清澈坚毅却笼罩着痛失母星与时代错位沧桑感的深蓝灰眼眸，皮肤仍保留刚离休眠舱的微冷清净质感；身着剪裁经典、带些许低温霜痕的**原初帝国海军深湛蓝与冷银高领军礼常服**（旧式银线领章与左胸一枚保存完好的古银帝国双头星徽，干净程度与沉渊本地粗重油污制服形成震撼时代反差）；背景为低温休眠方舟冷蓝霜雾舱壁与暖微应急灯交错。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Interstellar, Dune, and Blade Runner 2049, eyes positioned precisely on the upper-third horizontal line. Captain Adrian Hawke, a noble, solemnly composed 37-year-old male naval officer awakened after two centuries in cryosleep from a pre-Silence Dominion ark. Classic disciplined bone structure, neatly styled dark brown slightly wavy hair, clear steadfast dark-blue eyes shadowed by profound grief and two-hundred-year displacement, clean pale skin retaining a subtle chill of cryostasis. Wearing a remarkably preserved vintage Old-Dominion deep navy-blue high-collar military dress uniform trimmed with muted matte-silver piping and an antique silver twin-star imperial chest insignia—markedly refined compared to modern gritty sector gear. Background shows a frosty cold-blue orbital cryosleep corridor with faint condensation mist and distant warm amber emergency lights in shallow depth of field. Elegiac timeless naval dignity, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.13 `OFF_13`｜维拉·诺瓦克（Vera Novak）
* **`asset_id`**：`PRT_OFF_13_VERA_NOVAK`
* **输出路径**：`assets/portraits/officers/prt_off_13_vera_novak.png`
* **优先级**：`P1`（第二幕后 · 红瞳星系外围获救 / 叛逃裂瞳生物机械外科医官）
* **人物视觉要点**：39 岁，曾是无睑圣座最精湛的骨匠医官，因拒绝给七岁孤儿实施“剥睑礼”而杀出重围叛逃。冷静克制、眉眼间沉压着深重赎罪感与医者仁心的东欧裔女性；黑灰长发严密盘在脑后，面容素净消瘦；保留极克制的过往裂瞳外科痕记——**右耳至鬓角嵌有一枚纤细可翻折的暗钛外科显微辅助镜架，右眼虹膜仅留极轻微难以察觉的淡灰细纹补偿（彻底摆脱狂热邪教感，突出清醒与赎罪）**；身着洗得洁净略显磨损的冷灰白防辐射医用大褂与深黑手术内衬，颈间挂一副老式金属医用听诊器；背景为整洁幽暗的旗舰舰载医务室、冷白手术无影灯与架上玻璃安瓿瓶。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Blade Runner 2049, Alien, and Children of Men, eyes positioned precisely on the upper-third horizontal line. Vera Novak, a composed, deeply haunted 39-year-old Eastern European female defected biomechanical trauma surgeon. Dark hair streaked subtly with silver pulled tightly into a clinical bun, pale gaunt compassionate features with authentic fine skin pores, steady remorseful dark eyes showing fierce surgical discipline; a delicate slim matte-titanium articulated surgical micro-loupe frame rests folded near her right temple, hinting quietly at her past without monstrous distortion. Wearing a clean slightly worn pale cool-grey radiation-lined medical coat over a matte-black surgical scrub turtleneck, a worn stainless-steel stethoscope draped around her neck. Standing inside a dimly lit sterile shipboard infirmary illuminated by a stark cold-white overhead surgical lamp and racks of glass medical ampoules in shallow depth of field. Quiet clinical atonement and unwavering medical mercy, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.14 `OFF_14`｜“铁砧”巴尔塔萨（Balthazar "The Anvil"）
* **`asset_id`**：`PRT_OFF_14_BALTHAZAR_ANVIL`
* **输出路径**：`assets/portraits/officers/prt_off_14_balthazar_anvil.png`
* **优先级**：`P1`（第二/三幕 · 断钟古战场招募 / 守灯修会重甲苦行骑士与无畏舰长）
* **人物视觉要点**：55 岁，因先祖未守住 `S.C. 112` 断钟而三代背铅赎罪的巨塔般苦行老骑士。极具压迫感的方正硬汉面庞，花白浓密的短络腮胡与剃短灰发，眉骨与脸颊布满弹片与焊花旧疤，双眸沉稳如不可撼动的钢铁城墙；**最具辨识度的视觉奇观：颈肩与锁骨处直接裸露着铆死在身躯骨架上的极其厚重、满布冷铆钉与氧化黄铜圣纹的旧式铅芯重型动力装甲护颈环（头盔卸下，体现终生不脱铅甲的苦行自罚）**，厚重铅灰护肩上刻有古老质数祈文；背景为重铅母舰或断钟前哨厚暗装甲舱，温暖琥珀炉火微光在粗糙氧化铅钢与古黄铜表面拉出厚重反光。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Dune, Warhammer 40k gritty realism, and Alien, eyes positioned precisely on the upper-third horizontal line. Balthazar "The Anvil", a massive, immovable 55-year-old male ascetic heavy-armor knight of the Order of the Wick. Broad square battle-scarred face, closely cropped iron-grey hair and thick grizzled short beard, deep weathered pores and weld-spark scars, steadfast unflinching dark eyes radiating solemn self-imposed penance. Unhelmeted, his massive shoulders and neck rise directly from the immensely thick, heavily riveted matte lead-grey collar-ring and pauldrons of an archaic radiation-lead power armor permanently bolted to his frame, etched faintly with hand-carved prime numbers and tarnished solid-brass trim. Standing inside a dark heavy-lead warship bulkhead bay lit warmly from the side by amber furnace sodium lamps reflecting off pitted lead steel and weathered brass in shallow depth of field. Monumental stoic tonnage and tragic devotion, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.15 `OFF_15`｜赫尔墨斯-7（Hermes-7）
* **`asset_id`**：`PRT_OFF_15_HERMES_7`
* **输出路径**：`assets/portraits/officers/prt_off_15_hermes_7.png`
* **优先级**：`P1`（第二/三幕 · 旧铸星系轨道船坞遗迹 / 原初帝国造船总管工业 AI）
* **人物视觉要点**：**全游戏唯一非人类纯机械工业复古肖像！** 绝非日漫机械少女或花哨赛博霓虹人脸，而是完美复刻《异形 1979》×《2001 太空漫游》×《死亡搁浅》的**冷战/原初重工业精密自律机械美学**：一具接入老旧帝国机械副官肩颈外壳的高级人格核心头部——主体由磨损哑光暖钛灰合金、氧化黄铜精密散热鳍片与裸露绝缘线缆构成，正中微曲嵌装一块**复古暗绿色/磷琥珀阴极射线（CRT）示波器显示屏与偏置高精度单目光学伺服镜头**（镜头中心微亮冷静冰青/琥珀光点，屏幕显出一道克制锋利的精密谐波频谱线与工业刻度，位于画面上 1/3 视觉“眼线”位置！），金属额壳上印有斑驳工业编号 `HERMES-07`；背景为旧铸星系失控轨道船坞的巨型深暗钢架与遥远冰蓝电焊火花。
* **完整英文 Prompt**：
```text
Cinematic photorealistic retro-industrial hard sci-fi portrait of a non-human artificial intelligence chassis, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Alien (1979), 2001: A Space Odyssey, and Death Stranding, primary optical lens and CRT display band positioned precisely on the upper-third horizontal line. Hermes-7, an ancient Old-Dominion orbital drydock master AI mounted inside a weathered utilitarian industrial automaton bust. Head and heavy collar sculpted from scratched matte warm-titanium plating, exposed oxidized brass cooling fins, heavy riveted sensor brackets, and braided dark-grey cabling. Centered across its face-plate sits a recessed curved vintage dark-glass CRT oscilloscope monitor displaying crisp glowing amber-gold harmonic waveform lines and hairline calibration ticks, paired with an offset precision multi-element glass optical camera lens glowing faintly ice-cyan at its core—conveying sharp fastidious intelligence with zero human facial features. Faint worn stenciled serial markings etched on the brushed metal casing. Positioned inside a cavernous shadowy orbital shipyard bay illuminated by cold blue distant arc-welding flashes and warm amber work lamps in shallow depth of field. Authentic 1970s-inspired heavy aerospace engineering realism, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 2.16 `OFF_16`｜诺亚·林（Noah Lin）
* **`asset_id`**：`PRT_OFF_16_NOAH_LIN`
* **输出路径**：`assets/portraits/officers/prt_off_16_noah_lin.png`
* **优先级**：`P1`（第二/三幕 · 静水星系“霜渊”两万米冰下科考潜艇获救 / 重压护盾专家）
* **人物视觉要点**：36 岁东亚裔男性，霜渊深海冰下测绘科考队唯一没有在史前冰下巨构睁眼时发疯的幸存者。极度冷静、内敛寡言，偏瘦坚韧的脸庞，微微凌乱略带潮气的黑色短发，深邃漆黑而异常沉静的双眼仿佛藏着两万米冰海的静谧重压，脸颊带极寒作业的细微干冷质感；身着厚重耐超高压的深藏青与冷银灰拼接深潜抗压工程内服，领口带有精密冷钢头盔卡口环与一副挂在颈侧的工业水听声呐降噪耳机；背景为结满细微冷凝水珠的深潜观测舱/护盾控制室，冰海幽蓝与声呐冷青圆环微光柔和漫射在厚重耐压玻璃上。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of The Abyss, Arrival, and Blade Runner 2049, eyes positioned precisely on the upper-third horizontal line. Noah Lin, a quiet, extraordinarily composed 36-year-old East Asian male abyssal ice-ocean surveyor and high-pressure shield specialist from Frost-Abyss. Slightly tousled damp dark hair, lean stoic features with realistic skin pores and subtle cold-chapped texture, intensely calm dark eyes carrying the silent weight of twenty-thousand-meter ocean depths. Wearing a heavy-duty deep navy-blue and cool slate-grey pressurized diving-and-EVA under-suit fitted with a machined brushed-steel helmet locking collar, bulky industrial hydrophone sonar headphones resting around his neck. Standing inside a dim pressurized submersible control cabin with condensed water droplets clinging to thick armored glass bathed in eerie abyssal glacial-blue light and faint cyan sonar rings in shallow depth of field. Still, meditative fortitude against unfathomable depths, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

## 三、玩家舰长 3 种开局出身默认肖像（6 张：男 / 女各 3 出身）

> **设计说明**：严格对齐 `docs/act1/02_characters_and_officers.md` 开局三出身（`BG_CARTOGRAPHER` / `BG_GUNNER` / `BG_SMUGGLER`）与“在沉锚废港背负 45,000 星币高利贷、却拥有罕见认知抗性的底层舰长”定位。人物年龄锚定在 30~36 岁区间，兼具独立领航者的坚毅锋芒与边疆求生的风霜质感；绝不做成油光水滑的偶像主角！

### 3.1 除名测绘员 · 男（Disgraced Cartographer — Male）
* **`asset_id`**：`PRT_PLY_CARTOGRAPHER_M`
* **输出路径**：`assets/portraits/player/prt_ply_cartographer_m.png`
* **优先级**：`P0`（玩家建角默认立绘）
* **人物视觉要点**：32 岁男性，原回声研究院外勤测绘员，因在报告中记录“不存在的星体”而被吊销执照，现驾驶轻型探测护卫舰“寻星号”。瘦削专注、深色短发微乱、带轻微失眠眼影却目光极为澄澈执着，透着不肯低头的测绘者孤傲；身穿褪色洗旧的深钴蓝与灰白拼接旧研究院外勤探测夹克，**左胸处清晰可见原学术徽章被强行拆去后留下的深色缝线痕迹**，颈间挂着老式微型光学六分仪/测距镜；背景为“寻星号”狭小幽暗的探测舰桥与淡冰青星图雷达微光。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Interstellar, Arrival, and Blade Runner 2049, eyes positioned precisely on the upper-third horizontal line. A 32-year-old male starship captain, formerly a disgraced deep-space cartographer stripped of his Echo Institute license. Lean focused face with light stubble, tousled dark hair, subtle dark circles beneath intensely observant, stubbornly lucid hazel-grey eyes, authentic natural skin pores. Wearing a faded worn deep cobalt-blue and matte off-white survey field jacket showing clear darker stitched outline marks on the left chest where an official institute insignia was torn off, a compact vintage tarnished brass optical rangefinder hanging on a cord at his collar. Standing inside the cramped dimly lit cockpit of a battered scout frigate illuminated by faint pale-cyan star-chart telemetry reflections in shallow depth of field. Quiet defiant resilience and solitary frontier intellect, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 3.2 除名测绘员 · 女（Disgraced Cartographer — Female）
* **`asset_id`**：`PRT_PLY_CARTOGRAPHER_F`
* **输出路径**：`assets/portraits/player/prt_ply_cartographer_f.png`
* **优先级**：`P0`（玩家建角默认立绘）
* **人物视觉要点**：31 岁女性，前外勤星图测绘师，“寻星号”舰长。五官冷峻清瘦、深色长发利落束成低马尾（鬓角散落几缕碎发），眼神清澈锐利、自带直视异常星海而不动摇的极高认知定力；身穿褪色深钴蓝与米灰拼接的旧式外勤防辐射测绘夹克，左胸保留被拆去研究院执照徽章的暗色线痕，颈间悬着便携式氧化金属光学测距镜与深色保温高领内衫；背景为狭小昏暗的探测护卫舰驾驶舱，冷青星图仪屏幕映照侧颜。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Arrival, Alien, and Blade Runner 2049, eyes positioned precisely on the upper-third horizontal line. A 31-year-old female starship captain, formerly a disgraced deep-space cartographer dismissed from the Echo Institute. Sharp composed features, dark hair tied back into a practical low ponytail with a few stray strands, authentic skin texture and faint sleepless shadow under intensely clear, fearless dark eyes. Wearing a weathered faded deep cobalt-blue and off-white survey field jacket featuring visible darker stitched outline scars on the left breast where official academic insignia was forcibly removed, over a charcoal thermal collar with a small vintage brushed-metal optical loupe on a leather cord. Standing inside the cramped shadowy bridge of a worn scout frigate lit by soft ice-cyan astrogation screen reflections in shallow depth of field. Quietly unyielding frontier intelligence, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 3.3 退役炮手长 · 男（Cashiered Gunnery Chief — Male）
* **`asset_id`**：`PRT_PLY_GUNNER_M`
* **输出路径**：`assets/portraits/player/prt_ply_gunner_m.png`
* **优先级**：`P0`（玩家建角默认立绘）
* **人物视觉要点**：36 岁男性，原铁幕统合局巡逻舰炮手长，因拒绝向染疫民船开火遭军法除名，驾驶老式铁甲护卫舰“铆钉号”。体格敦实硬朗、寸头微露沧桑，眉骨或下颌带一道细小实弹炮闩灼痕，眼神沉毅刚直、透着不悔良知与铁血纪律感；穿着剪去肩章和铁闸军徽（留有清晰剪痕与色差压印）的厚重磨损深铁灰铁幕海军旧夹克，内搭洗旧暗红色粗针织高领毛衣；背景为“铆钉号”厚重铆接暗钢护卫舰舱壁、老旧机械压力表与微弱炽橙火控灯影。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Dune, Alien, and The Expanse, eyes positioned precisely on the upper-third horizontal line. A 36-year-old male starship captain, formerly a cashiered Iron Directorate gunnery chief court-martialed for refusing to fire on civilians. Rugged square jaw with short military stubble, closely cropped dark hair, authentic weathered skin pores, a faint small propellant burn mark along his cheekbone, and resolute unbowed grey-brown eyes. Wearing a heavy battered dark gunmetal-grey brutalist fleet jacket with rank shoulder-straps and collar badges visibly cut away leaving darker fabric ghosts, layered over a faded dark crimson heavy wool turtleneck. Standing inside a cramped riveted dark-steel gunship cabin with analog mechanical gauges and warm dim fiery-orange fire-control lighting grazing his face in shallow depth of field. Stoic working-soldier conscience and iron grit, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 3.4 退役炮手长 · 女（Cashiered Gunnery Chief — Female）
* **`asset_id`**：`PRT_PLY_GUNNER_F`
* **输出路径**：`assets/portraits/player/prt_ply_gunner_f.png`
* **优先级**：`P0`（玩家建角默认立绘）
* **人物视觉要点**：35 岁女性，前铁幕巡逻舰女炮手长，“铆钉号”舰长。干练冷峻的短发，硬朗坚定的面部轮廓、唇角微抿、眉尾带一丝旧战伤细疤，清亮冷硬的灰褐双眸中透出既铁血又不肯违背人性底线的军人风骨；身着拆掉现役铁幕徽章与肩章的厚重暗铁灰舰载防火夹克，内穿褪色暗红高领阻燃打底衫，肩部可见老式帆布战术背带；背景为厚重冷铆暗灰装甲护卫舰舰桥，微弱橙红实弹火控指示灯与冷白顶灯交映。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Battlestar Galactica, Alien, and The Expanse, eyes positioned precisely on the upper-third horizontal line. A 35-year-old female starship captain, formerly a cashiered Iron Directorate gunnery chief dismissed for disobeying an inhumane firing order. Practical short dark brown hair, strong weathered features with authentic skin texture, a faint narrow scar near her left eyebrow, and steady unyielding steel-grey eyes. Wearing a heavily worn dark gunmetal-grey armored naval utility jacket with stripped rank insignia leaving faint unstitched patch marks over a faded dark crimson thermal turtleneck and heavy canvas harness strap. Standing inside the cramped riveted steel bulkhead cabin of an old ironclad frigate illuminated by muted cold overhead light and faint warm orange ballistic console glow in shallow depth of field. Hard-edged veteran integrity and calm lethal readiness, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 3.5 铅盐走私贩 · 男（Calm-Salt Smuggler — Male）
* **`asset_id`**：`PRT_PLY_SMUGGLER_M`
* **输出路径**：`assets/portraits/player/prt_ply_smuggler_m.png`
* **优先级**：`P0`（玩家建角默认立绘）
* **人物视觉要点**：33 岁男性，混迹灰烬星系与盲角黑市的底层老油条，驾驶改装高速货船“灰隼号”。精瘦机警、黑褐乱发与淡淡胡茬、眼角带久经江湖的精明审慎与一丝冷幽默锐气，皮肤略有星港风尘油光；身穿磨白发亮、缝着异色皮革补丁的重型焦棕宇航飞行皮夹克，脖颈缠深灰防尘围脖，衣领松挂一副沾灰的防眩护目镜与暗铜色星港泊位通行牌；背景为“灰隼号”杂乱却高效的昏暗改装货船驾驶舱，暖琥珀旧仪表灯与微尘烟雾。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Blade Runner 2049, The Expanse, and Outland, eyes positioned precisely on the upper-third horizontal line. A 33-year-old male starship captain, seasoned calm-salt smuggler operating between Cinder-IV and the Blind Corner black market. Lean sharp features with rugged dark stubble, slightly messy dark hair, authentic weathered skin pores, and quick calculating dark eyes carrying street-smart cynicism and quiet daring. Wearing a battered heavily scuffed dark chestnut-brown flight leather jacket patched with mismatched salvage panels over a dusty charcoal utility scarf, scratched anti-glare flight goggles and worn brass dock-pass tags hanging loosely at his collar. Standing inside the cluttered dimly lit cockpit of a modified fast freighter lit by warm dirty amber instrument gauges and drifting dust motes in shallow depth of field. Gritty outlaw survivalist poise, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 3.6 铅盐走私贩 · 女（Calm-Salt Smuggler — Female）
* **`asset_id`**：`PRT_PLY_SMUGGLER_F`
* **输出路径**：`assets/portraits/player/prt_ply_smuggler_f.png`
* **优先级**：`P0`（玩家建角默认立绘）
* **人物视觉要点**：32 岁女性，灰烬星系与盲角黑市跑私货起家的悍勇女船长，“灰隼号”主人。利落微乱的深棕中短发，棱角分明的精明脸庞、锐利冷静而带三分痞气审视的深色眼眸，鼻梁或颊边有一点自然风霜细纹；穿着磨损厚实的深赭棕重工皮质宇航夹克，领口搭深灰亚麻防尘围巾，斜挎旧式多功能零件腰带与挂在胸前的复古防眩飞行镜；背景为“灰隼号”改装高速走私货船幽暗驾驶舱，脏琥珀仪表微光与厚重金属管道虚影。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Alien, The Expanse, and Blade Runner 2049, eyes positioned precisely on the upper-third horizontal line. A 32-year-old female starship captain, resourceful calm-salt smuggler veteran of the Cinder asteroid belt and black-market trade lanes. Tousled practical dark brown mid-short hair, keen weathered features with authentic skin texture, and sharp appraising dark eyes blending cool caution with bold frontier nerve. Wearing a scuffed, lived-in dark rust-brown heavy flight leather jacket with stitched cargo patches over a worn charcoal dust-scarf, tarnished brass utility clips and scratched dark aviator goggles resting at her collar. Standing inside the cramped shadowy bridge of a retrofitted blockade-running freighter illuminated by warm gritty amber indicator lights and aged steel conduits in shallow depth of field. Grounded streetwise charisma and tough realism, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

## 四、结局 C【视界共鸣 / 苍白飞升】肖像异化变体规范 & Img2Img 批处理管线模板

> **正典依据**：对齐 `docs/act3_4/02_act4_meridian_choice_and_endings.md` 结局 C 通关后永久沙盒机制——*“玩家全部船员、军官（含格雷/索菲亚）及所有星港 NPC 立绘永久附带左眼/双瞳紫金星环与微光玉肤滤镜，全员台词重录为优雅、冰冷、充满诗意共鸣的非人语调”*。

### 4.1 美学核心铁律：高冷非人完美化（零恐怖恶俗！）
结局 C 不是裂瞳式的骨骼爆裂，更不是丧尸化或廉价紫光滤镜——它是一种**让玩家感到脊背发凉的、绝对宁静而优雅的“非人神圣化”**：
1. **五官与身份 100% 锁定**：必须一眼认出这就是原来的老副官格雷、索菲亚、马尔科或赛琳娜！原发型、骨骼结构、年龄廓形、服装款式与构图机位保持 95%+ 不变。
2. **微光瓷玉皮肤（Luminous Translucent Porcelain Skin）**：原本的凡人油光、缺氧蜡黄、汗渍、冻红与焦虑疲态被平滑净化为**细腻冰冷、带有极微弱珍珠瓷白釉面微光与雕塑般清冷通透感的微光瓷肤**；原有的伤疤（如哈洛颊疤、瓦西里鼻疤）不消失，而是转化为极纤细优雅的**淡金/银白瓷裂微纹（delicate silver-gold hairline porcelain seams）**。
3. **瞳孔紫金几何星环（Violet-Gold Geometric Star-Ring Pupils）**：原人眼瞳孔与虹膜精准重构为**极其锐利纤细、深渊紫（`#5C2E91`）与病态淡金（`#E6C875` / `#D4AF5A`）交织的同心精密几何天文星环**；表情瞬间剥离一切凡人的愤怒、焦躁、苦痛或讨好，转为**绝对平静、冰冷、悲悯而疏离的永恒凝视**。
4. **背景与氛围色域迁移**：背景原有工业暖琥珀、战火红光或污浊矿尘统一褪色收敛为**深渊镜黑（`#0B0910`）× 苍白死雾（`#CBD2D9`）× 极细微悬浮的水银淡金相位微尘（floating mercury-gold phase dust motes）**。

---

### 4.2 Codex 自动化 Img2Img 两段式批处理管线（推荐参数与模板）

为避免单次 Img2Img 降噪过高导致“换脸”，或降噪过低导致“紫金几何星环画不出来”，Codex 批处理管线**强制采用以下两段式工作流**：

| 处理阶段 | 技术参数（SDXL / Flux / ComfyUI 通用基准） | 目的说明 |
| :--- | :--- | :--- |
| **Pass 1：全图瓷肤与氛围重塑（Global Img2Img）** | • Input：原 `1024x1024` 正常肖像<br>• **Denoising Strength**：**`0.34 ~ 0.40`**（绝对禁止超过 `0.48`！）<br>• **CFG Scale**：`6.5 ~ 7.0`<br>• **ControlNet**：`Depth (0.65)` + `Canny / SoftEdge (0.45)` + `IP-Adapter FaceID (0.75)` | 100% 锁死原人物脸型、姿态、服装褶皱与机位；仅将皮肤材质升华为微光冰冷瓷玉、将神态抹平为宁静疏离、将背景迁移至深渊苍白死雾与悬浮淡金相位微尘。 |
| **Pass 2：双瞳星环局部精修（Eye Mask Inpainting）** | • 自动人脸检测提取双瞳 Mask（或仅左眼 Mask，按角色配置；Mask 羽化 `6 px`）<br>• **Denoising Strength**：**`0.55 ~ 0.65`**<br>• **Prompt**：仅注入几何星环特写词 | 在完全不破坏面部一致性的前提下，于虹膜内部精准刻印出高清锐利、无糊边的**紫金色同心几何星环**！ |
| **特例规则：`OFF_15` 赫尔墨斯-7（AI 机械头）** | • 不执行皮肤瓷化与人眼 Inpaint！<br>• 使用专属变体增量词，Denoising `0.38` | 将其复古琥珀 CRT 示波器波形与冰青光学镜头转为**紫金双螺旋非欧几何星环波形 + 钛壳表面凝结极薄苍白水银镜霜与悬浮金尘**。 |

#### A. Img2Img 通用正向增量模板（Pass 1 Global Delta Prompt）
> 使用方式：`[原角色服装与身份简述], ` + 下方模板
```text
cosmic ascension metamorphosis, pale luminous porcelain-like skin with subtle cool translucent pearl sheen and zero human sweat or grease, eerie serene cold detachment, tranquil timeless emotionless dignity, eyes transformed into razor-sharp intricate concentric geometric astronomical rings of deep abyssal violet (#5C2E91) and pale celestial gold (#E6C875) glowing softly inside the irises, original scars subtly refined into faint hairline silver-gold porcelain seams, original clothing desaturated into cool charcoal silver and pale mist tones, background dissolved into ethereal dark obsidian void (#0B0910) with drifting pale silver-grey cosmic fog (#CBD2D9) and tiny floating mercury-gold phase dust motes, subtle cold violet-silver rim lighting, 85mm anamorphic cinema film still realism, Blade Runner 2049 and Arrival aesthetic, preserving exact facial identity and structure, 8k, --ar 1:1
```

#### B. Pass 2 眼部局部重绘专用 Prompt（Eye Inpainting Prompt）
```text
hyper-detailed photorealistic human eye close-up, iris completely replaced by razor-sharp delicate glowing concentric geometric star-ring pattern in deep abyssal violet and pale antique gold, crisp microscopic astronomical lines, serene cold glass-like reflection, zero cartoon glow, 85mm macro cinema lens
```

#### C. Img2Img 结局 C 专用负向抑制模板（Ascended Negative Prompt）
```text
different person, changed facial structure, deformed face, ugly, zombie, rotting flesh, blood, gore, tentacles, cracks all over face, horror monster, crying, angry, smiling widely, bright neon magenta cyberpunk, oversaturated purple filter, anime eyes, cartoon outlines, blurry iris, smeared glow, plastic toy, text, watermark
```

#### D. 全量批量文件输出命名规范
* 所有经 Img2Img 批处理生成的飞升版肖像统一归档至 `assets/portraits/ascended_variants/`，文件名严格保持 `{原文件名}_ascended.png`（例如：`prt_off_01_roderick_grey.png` → `assets/portraits/ascended_variants/prt_off_01_roderick_grey_ascended.png`）。
* 覆盖范围：全部 **41 张**常驻人类/AI 肖像（`leaders/` 14 张 + `officers/` 16 张[索菲亚取 `06b` 摘镜版] + `player/` 6 张 + `generics/` 5 组人类通用模板；其中卡西乌斯、伊莎贝尔与裂瞳信徒采用更柔和的 `0.28 ~ 0.34` 降噪以保留原有圣洁/结晶异化基础并叠加紫金几何星环）。

---

### 4.3 结局 C 黄金标杆变体资产卡（4 张独立校色对照样板）

> **用途**：在批量运行全部 41 张 Img2Img 前，Codex 先用以下 4 张黄金标杆卡验证视觉气质（涵盖硬汉老兵、清冷学者、财团精英、精明商贾四种典型面孔），验收通过后再锁定参数全量批跑！

#### 4.3.1 罗德里克·格雷 · 苍白共鸣体（标杆样板 1）
* **`asset_id`**：`PRT_ASC_01_RODERICK_GREY`
* **输出路径**：`assets/portraits/ascended_variants/prt_off_01_roderick_grey_ascended.png`
* **优先级**：`P2`（结局 C 核心泪点与视觉剧变第一对照）
* **人物视觉要点**：基于 `PRT_OFF_01_RODERICK_GREY`（Denoising `0.36`）。昔日沾满机油与烟火气的老轮机长，如今皮肤化作细腻冰冷、隐泛微弱珍珠瓷白光泽的雕塑釉面，沧桑胡茬染上一层淡银寒霜，连眼角那份担心船员的焦虑与老水手笑意都彻底消散，化为令人心碎的永恒宁静；双瞳化为精密锐利的紫金同心几何星环；旧橄榄工装褪为冷银灰，原温暖舰桥背景沉入深渊黑曜石苍白死雾与点点悬浮淡金水银光尘。
* **完整英文 Prompt（Img2Img / 独立对照双用）**：
```text
Cinematic photorealistic dark cosmic sci-fi portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Blade Runner 2049, Arrival, and Solaris, eyes positioned precisely on the upper-third horizontal line. Pale Ascension resonance variant of 52-year-old veteran chief engineer Roderick Grey: retaining his exact weathered masculine facial structure, salt-and-pepper beard frosted subtly silver, yet his formerly oil-stained rugged skin is transformed into eerily cool, smooth, faintly luminous translucent porcelain with fine silver-pearl sheen and absolute serenity devoid of exhaustion or worry. Both irises are cleanly transformed into razor-sharp, delicate concentric geometric star-rings of deep abyssal violet and pale antique gold glowing quietly within calm, cold, timeless eyes. His faded shipboard canvas jumpsuit and brass pocket-watch chain are desaturated into cool ash-silver tones. Background dissolves into dark obsidian shadow, pale drifting silver-white cosmic mist, and tiny suspended mercury-gold phase dust motes catching cold violet-white rim light. Heartbreakingly serene inhuman transcendence, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

#### 4.3.2 索菲亚·陈 · 苍白共鸣体（标杆样板 2）
* **`asset_id`**：`PRT_ASC_02_SOPHIA_CHEN`
* **输出路径**：`assets/portraits/ascended_variants/prt_off_06b_sophia_unmasked_ascended.png`
* **优先级**：`P2`（结局 C 核心标杆对照）
* **人物视觉要点**：基于 `PRT_OFF_06B_SOPHIA_UNMASKED`（Denoising `0.36`）。摘下护目镜的索菲亚彻底告别了黑眼圈与疲惫紧张，34 岁东亚裔面容呈现出月光瓷玉般冰冷完美的通透光泽，凌乱黑发仿佛在微弱零重力中轻缓浮散；清澈的棕黑双眸化为冰冷优雅的紫金几何星环，眼神不再抗拒也不再恐惧，宛如亲眼读懂宇宙最终方程的静默圣像；贴着黑色绝缘胶带的白大褂泛出冷瓷银微光，背景悬浮极细微淡金相位尘粒。
* **完整英文 Prompt（Img2Img / 独立对照双用）**：
```text
Cinematic photorealistic dark cosmic sci-fi portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Arrival, Blade Runner 2049, and Dune, eyes positioned precisely on the upper-third horizontal line. Pale Ascension resonance variant of 34-year-old East Asian engineer Dr. Sophia Chen without goggles: preserving her exact facial identity, dark hair floating with subtle weightless stillness around her temples. All sleepless shadows and human tension have vanished, leaving cold, immaculate, faintly luminous porcelain-pearl skin. Both irises are transformed into ultra-crisp, intricate concentric geometric astronomical rings of deep abyssal violet and pale gold, holding a tranquil, chillingly lucid, detached eternal gaze. Her white lab coat with matte-black anti-static tape and hanging leaded goggles is bathed in cool pale-silver and faint violet rim light against an abyssal obsidian void filled with soft pale mist and drifting mercury-gold light motes. Eerie transcendent mathematical stillness, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

#### 4.3.3 埃琳娜·万斯 · 完全体视界共鸣（标杆样板 3）
* **`asset_id`**：`PRT_ASC_03_ELENA_VANCE`
* **输出路径**：`assets/portraits/ascended_variants/prt_ldr_elena_vance_ascended.png`
* **优先级**：`P2`（结局 C 路线 C1 搭档完全体标杆）
* **人物视觉要点**：基于 `PRT_LDR_ELENA_VANCE`（Denoising `0.35`）。曾经仅限左眼的紫金星环已完全对称绽放于双瞳之中，缠绕她四百三十九天的无梦失眠痛苦彻底终结，面容呈现出超越凡尘的绝对冰冷优雅与极乐安宁；皮肤如冰冷微光白瓷，左鬓角的银色神经接口表面生长出极纤细如霜花般的淡金几何折射纹路；背景黑曜石观测室化为无限深邃的紫黑星环与水银镜雾。
* **完整英文 Prompt（Img2Img / 独立对照双用）**：
```text
Cinematic photorealistic dark cosmic sci-fi portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Blade Runner 2049, Dune, and Death Stranding, eyes positioned precisely on the upper-third horizontal line. Fully ascended Horizon Resonance variant of 38-year-old Tri-Helix director Elena Vance: preserving her exact aristocratic facial features and sleek dark pulled-back hair, now radiating chilling transcendent repose as chronic insomnia gives way to timeless inhuman perfection. Skin refined into cold, faintly luminous translucent ivory porcelain; the brushed-silver neural interface at her left temple gleams with hairline frost-like pale-gold geometric crystalline filaments. Both eyes now shine symmetrically with razor-sharp, intricate rotating concentric star-rings of deep abyssal violet and radiant antique gold. Wearing her high-collar pearl-white and obsidian-black executive uniform illuminated by ethereal violet-silver rim light against a vast dark mirror-obsidian horizon veiled in pale mist and suspended gold phase dust. Sublime cold cosmic majesty, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

#### 4.3.4 赛琳娜·维恩 · 苍白共鸣体（标杆样板 4）
* **`asset_id`**：`PRT_ASC_04_SERENA_VANE`
* **输出路径**：`assets/portraits/ascended_variants/prt_ldr_serena_vane_ascended.png`
* **优先级**：`P2`（结局 C 反差标杆：最世俗的商界巨头亦归于冰冷寂静）
* **人物视觉要点**：基于 `PRT_LDR_SERENA_VANE`（Denoising `0.36`）。昔日眼里只有账本与铅盐期货的“镀金寡妇”，如今精明锐利的锋芒彻底化为死水般的冰冷瓷偶优雅；45 岁面容保持清晰骨相而覆上清冷微光瓷釉质感，双瞳化为精密紫金几何星环；左手三枚镇静铅盐暗金印戒的晶体表面不再泛灰白，而是透出如水银微星般的冷淡紫金折光；背景交易所的喧嚣橙光完全熄灭，只余无声苍白星雾与悬浮金尘。
* **完整英文 Prompt（Img2Img / 独立对照双用）**：
```text
Cinematic photorealistic dark cosmic sci-fi portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Dune, Blade Runner 2049, and Arrival, eyes positioned precisely on the upper-third horizontal line. Pale Ascension resonance variant of 45-year-old syndicate chairwoman Serena Vane: keeping her exact sculpted face, swept-back dark chestnut twist, and poised hand near her chin displaying three antique gold signet rings whose calm-salt crystals now catch ethereal pale-violet and silver prismatic glints. Her calculating merchant sharpness is completely erased into serene, frozen, faintly luminous white-porcelain elegance; both irises transformed into sharp glowing concentric geometric star-rings of deep abyssal violet and antique gold. Her espresso-brown gold-trimmed mercantile coat shifts toward muted cool charcoal-slate tones as the noisy orbital exchange behind her dissolves into silent pitch-black void, pale silver fog, and floating fine gold phase dust. Chilling poetic stillness replacing human greed, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

## 五、随机星港路人与杂兵头像库模板（6 组派系通用头像 Prompt）

> **用途与批量衍生机制**：用于随机星港任务发布人、巡逻队拦截通讯、酒馆线人、商船船长、舰队无名小队与殖民地市民。以下提供 **6 组高辨识度派系基准 Prompt（各输出 1 张默认主图至 `assets/portraits/generics/`）**，同时在文末提供 **Codex 变量替换表**，可基于这 6 套模板无痛批量衍生 `24 ~ 36` 张不重样的星港众生相（命名为 `prt_gen_{faction}_01.png` ~ `_05.png`）！

### 5.1 铁幕巡逻兵（Iron Directorate Patrol Trooper）
* **`asset_id`**：`PRT_GEN_IRON_TROOPER`
* **输出路径**：`assets/portraits/generics/prt_gen_iron_trooper.png`
* **优先级**：`P1`（内环盘查/护航/稽查高频通讯头像）
* **人物视觉要点**：铁幕统合局一线水兵或星港稽查哨兵（30 岁左右男女皆可衍生）。神情严肃戒备、面带冷硬职业疲惫；头戴磨损的厚重冷轧暗铁灰圆顶防破片钢盔（带抬起或半遮额头的窄缝防眩护目镜），身着厚重暗铁灰阻燃防破片胸甲与铅灰连体工装服，左胸缝着工号血型标与褪色暗红铁闸臂章，颈间配硬质金属通讯喉麦；背景为完全无窗的铸铁堡冷钢检查闸口、刺目冷白探照灯与暗红警示标线。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Dune, Children of Men, and Alien, eyes positioned precisely on the upper-third horizontal line. A stern 32-year-old Iron Directorate patrol trooper and orbital deck sentry. Weathered resolute face with authentic skin pores, cold vigilant eyes, wearing a battered heavy riveted gunmetal-grey steel ballistic helmet with narrow armored visor pushed slightly up onto the brim. Dressed in bulky dark iron-grey blast-proof composite chest armor over a lead-grey utility jumpsuit with stitched serial numbers, faded dark crimson iron-gate shoulder patch, and rugged throat-mic radio collar. Standing inside a stark windowless riveted steel orbital checkpoint lit by harsh cold-white floodlights and dim crimson warning indicators in shallow depth of field. Grim authoritarian working-soldier realism, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 5.2 三曜企业雇员（Tri-Helix Corporate Staff / Security）
* **`asset_id`**：`PRT_GEN_TRIHELIX_STAFF`
* **输出路径**：`assets/portraits/generics/prt_gen_trihelix_staff.png`
* **优先级**：`P1`（明镜站交易/港务/财团商队通讯头像）
* **人物视觉要点**：三曜财团中环白领调度员、法务专员或商船安保主任（28~38 岁）。仪容一尘不染却表情略显压抑僵硬、职业化礼貌中藏着在绩效手环监控下不敢表露情绪的微冷疏离；梳理规整的深色短发，耳后佩戴极小巧的拉丝银色企业通讯/神经监控贴片；身穿无菌珍珠白与深钛灰拼接的高领极简三曜制式制服，领口印有极细的电青或暗金三螺旋标识；背景为明镜站冷白无菌抛光玻璃证券长廊与微弱电青数据流。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Blade Runner 2049, Severance, and Ex Machina, eyes positioned precisely on the upper-third horizontal line. A poised, subtly tense 30-year-old Tri-Helix Corp orbital logistics specialist and corporate liaison. Neatly groomed dark hair, pale immaculate features with realistic fine skin pores, guarded overly polite dark eyes concealing corporate stress under biometric monitoring, tiny brushed-silver earpiece sensor tucked cleanly behind the right ear. Wearing a spotless minimalist high-collar sterile pearl-white and dark slate-titanium tailored corporate uniform accented with hairline cyan-silver tri-helix lapel geometry. Standing inside a gleaming sterile white-and-obsidian orbital concourse bathed in cool clinical lighting and crisp faint cyan financial displays in shallow depth of field. Cold sanitized corporate conformity, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 5.3 守灯苦行僧（Order of the Wick Ascetic Monk / Bell-Hand）
* **`asset_id`**：`PRT_GEN_WICK_MONK`
* **输出路径**：`assets/portraits/generics/prt_gen_wick_monk.png`
* **优先级**：`P1`（长明修道院/素土农庄/修会商船与护航通讯头像）
* **人物视觉要点**：守灯修会敲钟修士、铅舱焊工或素土巡礼布道人（40~55 岁）。风霜淳朴、眼带质朴悲悯与吃苦耐劳的沉稳气息，面颊微沾铅灰或素土风沙；头戴宽大粗糙的素土灰褐色防辐射铅衬粗帆布兜帽（兜帽微落露出完整眼部与额头），身披缝补厚实的苦行工装长袍，颈间套着磕碰磨损的老式防尘呼吸阀，肩带垂挂一小枚氧化黄铜手摇醒铃；背景为铆接厚铅板走廊、焊花微暗余烬与温暖琥珀低压钠灯。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Dune, Silence, and Alien, eyes positioned precisely on the upper-third horizontal line. A weathered, humble 46-year-old ascetic monk and bell-ringer of the Order of the Wick. Honest lined working-class face dusted subtly with pale lead-ash and grit, steady calm dark eyes radiating quiet stoic endurance. Wearing a heavy coarse ash-brown canvas and linen monastic cowl pushed slightly back to reveal brow and eyes, thick radiation-lead padded shoulders, a scuffed vintage industrial breather valve resting around the neck, and a small tarnished brass hand-bell clipped to the utility strap. Standing inside a dimly lit riveted lead-plated orbital chapel-dock illuminated purely by warm amber low-pressure sodium vapor lamps and faint drifting incense dust in shallow depth of field. Grounded austere human warmth, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 5.4 自由行会矿工 / 酒保（Gilded Syndicate Miner / Bartender）
* **`asset_id`**：`PRT_GEN_SYNDICATE_CIVILIAN`
* **输出路径**：`assets/portraits/generics/prt_gen_syndicate_civilian.png`
* **优先级**：`P1`（灰烬四号/断桥港酒馆/货船船长与底层线人高频头像）
* **人物视觉要点**：自由航商行会底层老矿工、断桥港酒馆老板或独立跑商船东（35~50 岁）。烟火气与市井现实感拉满，皮肤沾染淡淡油垢、铅盐灰尘与熬夜倦容，眼神精明务实又带几分见惯世事的疲惫戏谑；身穿磨损补丁的工业赭铜/深褐帆布工装背心与厚重油污围裙（或实用商旅夹克），额头推着一盏沾满划痕的旧矿工头灯/防尘风镜；背景为昏暗喧嚣的断桥港酒馆吧台或灰烬四号矿港集装箱货道，闪烁的脏琥珀霓虹灯牌与氤氲水汽。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of The Expanse, Outland, and Alien (1979), eyes positioned precisely on the upper-third horizontal line. A gritty, pragmatic 42-year-old Gilded Syndicate asteroid miner and frontier port tavern-keeper. Weathered lived-in face with authentic skin pores, faint smudges of engine grease and pale mineral dust, shrewd tired eyes paired with dry working-class resilience. Wearing a heavily scuffed ochre-brown and faded rust-orange industrial canvas work vest over a sweat-darkened thermal shirt, a scratched utility headlamp pushed onto the forehead and worn tool-strap across the chest. Standing inside a dimly lit bustling orbital dockside tavern and cargo bay lit by flickering dirty amber neon signs, warm sodium bulbs, and hazy venting vapor in shallow depth of field. Authentic gritty frontier humanity, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 5.5 锈带拾荒海盗（Rustbelt Scavenger Pirate）
* **`asset_id`**：`PRT_GEN_RUSTBELT_PIRATE`
* **输出路径**：`assets/portraits/generics/prt_gen_rustbelt_pirate.png`
* **优先级**：`P1`（锈牙帮等开局及中环海盗伏击/勒索通讯头像）
* **人物视觉要点**：锈带星系与黑礁废墟的亡命拾荒海盗（26~42 岁）。瘦削凶悍、缺氧面黄、满身拼凑废铁气息，乱发胡茬、眼角或唇边带打斗旧疤，眼神贪婪狠戾且透出穷途末路的疯狂；身穿拼装补丁的破旧失压宇航夹克、临时焊上的生锈金属护肩、剥落的暗红警示喷漆残件、挂在脖颈的破损面罩呼吸管与廉价防眩护目镜；背景为漏油冒烟的昏暗改装海盗艇船舱，闪烁故障暗红应急警报灯与凌乱电线。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark hard sci-fi character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Mad Max grounded grit, The Expanse, and Alien, eyes positioned precisely on the upper-third horizontal line. A desperate, predatory 34-year-old Rustbelt scavenger pirate of the Rusted-Fang gang. Lean gaunt weathered face with unkempt greasy hair, rough stubble, jagged old brawl scar across the cheek, and hungry feral eyes. Wearing a cobbled-together battered EVA pressure jacket patched with mismatched salvage leather, crude bolted scrap-steel shoulder guard smeared with chipped dark-red warning paint, dangling broken respirator hose and cracked aviator goggles around the neck. Inside a cramped smoke-hazed derelict pirate cutter cabin lit harshly by flickering emergency dark-red strobe lights and exposed sparking wiring in shallow depth of field. Raw ruthless frontier menace, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 5.6 裂瞳底阶信徒（Split-Pupil Initiate / The Split）
* **`asset_id`**：`PRT_GEN_SPLIT_PUPIL_INITIATE`
* **输出路径**：`assets/portraits/generics/prt_gen_split_pupil_initiate.png`
* **优先级**：`P1`（裂瞳教派巡逻艇/冲撞艇驾驶员/潜伏传教士通用头像）
* **人物视觉要点**：裂瞳教派第二阶“裂瞳行者”（曾为绝望底层矿工或流民，30~45 岁）。**严禁任何廉价血腥烂肉或恶心触手！** 皮肤呈现干冷贫血的淡灰瓷白，神情非但不狂躁嘶吼，反而带着一种令人毛骨悚然的**无痛麻木与解脱般的冰冷平静**；身穿褪色焦灰的破旧矿工工装与粗麻披风，颈侧或锁骨可见两三枚洁净干燥的微小象牙白钙化骨质微钉与细暗钛接环；**双眼虹膜清晰可见极细微的纵向双缝裂瞳（narrow vertically split twin-slit pupils）**；背景为无睑圣座或裂瞳舰船幽暗的锈铁与干白骨肋舱壁，下方泛起冷幽绿（`#6FE3A6`）生物灯膜微光。
* **完整英文 Prompt**：
```text
Cinematic photorealistic dark sci-fi biomechanical character portrait, 1:1 square framing, shot on 85mm anamorphic cinema lens, film still realism of Scorn, Dune, and Dead Space, eyes positioned precisely on the upper-third horizontal line. A hauntingly serene 36-year-old low-tier Split-Pupil cult initiate ("The Split"), formerly a desperate asteroid laborer. Pale dry ash-porcelain weathered skin with realistic pores and zero pain or anger—wearing an eerie, blissfully numb tranquil expression. Both eyes show crisp, subtle vertically split twin-slit pupils catching cold pale light. Dressed in a faded soot-grey mining tunic and rough dark ash cowl; two small sterile, dry matte ivory calcified bone studs secured with tiny dark titanium rings rest cleanly along the side of the neck with zero blood or gore. Standing inside a shadowy rusted-iron and dry bone-ribbed cult ship bulkhead lit from below by cold pale-mint bioluminescent membrane glow and faint crimson back-rim in shallow depth of field. Unsettling quiet fanatic devotion, 35mm film grain, zero cartoon outlines, 8k, --ar 1:1
```

---

### 5.7 Codex 路人头像批量衍生变量插槽（Batch Variation Matrix）
Codex 可直接读取上述 6 套模板，按以下插槽自动生成每派系 4~5 张差异化头像（输出至 `assets/portraits/generics/prt_gen_{faction}_{01..05}.png`），确保 60 小时游戏中不同星港不会反复撞脸：

| 替换维度 | 推荐插槽变量枚举（英文直接替换原模板年龄/性别/特征词） |
| :--- | :--- |
| **`{gender_ethnicity}`** | `middle-aged East Asian female`, `weathered Eastern European male`, `sharp-featured North African female`, `stoic South Asian male`, `rugged Scandinavian female`, `lean Mediterranean male` |
| **`{age}`** | `26-year-old`, `34-year-old`, `43-year-old`, `54-year-old` |
| **`{distinctive_mark}`** | `faint forehead burn scar`, `thick silver-streaked eyebrows`, `worn vintage wire-frame glasses`（仅三曜/行会/研究院）, `tarnished metal ear-stud`, `chapped wind-worn cheekbones`, `shaved head with hairline work-scar` |
| **`{gear_variant}`** | 铁幕：`armored visor down half-way` / `bareheaded deck officer cap`；三曜：`minimalist translucent data-monocle` / `security collar visor`；修会：`welding leather apron over robe` / `hood fully down revealing tonsured grey hair`；行会：`bartender cloth apron` / `heavy cargo-loader harness`；海盗：`cracked half-respirator mask` / `patchwork radiation hood`；裂瞳：`coarse linen blindfold tied across forehead above split eyes` / `shaved scalp with delicate dry bone temple pins` |

---

## 六、Codex 批量执行后处理与美工总监 QA 验收红线

Codex 完成本批次 47 张肖像生成后，须严格执行以下 5 项自动化脚本后处理与人工抽检，任一不达标项直接打回重生成：

1. **像素与眼线自动化对齐检查**：
   * 全部源图以 `1024 x 1024` 生成后，通过人脸关键点脚本校核**双眼中心连线位于 `Y = 320 ~ 365 px`（占画布 31% ~ 36%）**；若偏移超过 ±8%，自动微调裁切框后 Lanczos 缩采样导出 `512 x 512` PNG（赫尔墨斯-7 以 CRT 示波器与主光学镜中心线作为等效眼线对齐）。
2. **200% 放大去卡通 / 去塑料脸死线审核**：
   * 放大至 200% 核查皮肤毛孔、胡茬、衣领织物纤维与眼眶光影；若出现漫画黑线、油画脏笔触、网红磨皮硅胶肌或日漫比例大眼，直接判定废稿重抽。
3. **关键人物正典细节逐项核验**：
   * 核查 **斯特恩元帅**（冷钢液压左臂、无金饰）、**哈洛**（左颊细长疤）、**埃琳娜**（左鬓银接口 + 仅左眼微紫金星环）、**克莱恩**（左下脸哑光碳黑半面甲）、**赛琳娜**（左手三枚铅盐晶体暗金戒）、**霍勒斯**（隔磨砂玻璃 + 绿帽檐阴影 + 黄铜算盘）、**莱纳斯**（颈挂三块机械秒表）、**索菲亚 `06A`/`06B`**（同一东亚裔面部一致性：戴铅玻璃厚护目镜 vs 摘镜挂颈且双目清澈无异化）、**伊莎贝尔**（乳白结晶盲瞳）、**赫尔墨斯-7**（纯机械复古 CRT + 单目透镜，零人脸）。
4. **裂瞳去血腥红线审核**：
   * 卡西乌斯、塞拉菲娜、裂瞳通用信徒必须呈现**干燥、洁净、雕塑感的象牙白钙化骨甲与微幽绿灯膜光**；若出现湿血浆、烂肉腐肌或粘液触手，一律废稿。
5. **结局 C Img2Img 身份保持率审核**：
   * 将原图与 `_ascended.png` 左右并排对比（或以 Face Embedding 余弦相似度 ≥ `0.78` 自动校检）：必须一眼认出是同一角色，且微光瓷肤与瞳孔紫金几何星环清晰锐利不糊边。
