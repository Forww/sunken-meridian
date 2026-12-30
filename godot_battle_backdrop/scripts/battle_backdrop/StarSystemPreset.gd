class_name StarSystemPreset
extends RefCounted

enum PresetType {
	BLACK_REEF_ECLIPSE = 0,
	IRONCLAD_BEACON = 1,
	PALE_DRIFT_STORM = 2,
}

var id: PresetType
var display_name: String
var sector_code: String
var description: String

# 深空星云 Shader 参数
var bg_base_color: Color
var nebula_primary: Color
var nebula_secondary: Color
var nebula_highlight: Color
var nebula_density: float
var nebula_flow_speed: float
var star_brightness: float
var pale_mist_mix: float

# 天体/灯塔/风暴混合权重 (x=日蚀, y=灯塔, z=苍白风暴)
var celestial_weights: Vector3
var beacon_pulse_speed: float
var anomaly_intensity: float

# 中景巨构与微尘参数
var show_blind_ring: float
var ring_rim_color: Color
var ring_warning_color: Color
var dust_color: Color
var dust_speed_multiplier: float

# 主恒星 DirectionalLight2D 参数（照亮前景 2D PBR 舰船法线贴图）
var star_light_color: Color
var star_light_energy: float
var star_light_rotation_deg: float
var ambient_tint: Color


static func create(preset_type: PresetType) -> StarSystemPreset:
	var p := StarSystemPreset.new()
	p.id = preset_type

	match preset_type:
		PresetType.BLACK_REEF_ECLIPSE:
			p.display_name = "黑礁日蚀 · 盲环前哨"
			p.sector_code = "S.C. 204 // MID-RING // 08.BLACK-REEF // BEACON: 0%"
			p.description = "紫黑垂死奇点与旋转暗金吸积盘，中景漂浮原初帝国休眠星门残环。"
			p.bg_base_color = Color(0.014, 0.015, 0.025)
			p.nebula_primary = Color(0.14, 0.06, 0.22)
			p.nebula_secondary = Color(0.03, 0.10, 0.14)
			p.nebula_highlight = Color(0.32, 0.23, 0.11)
			p.nebula_density = 0.72
			p.nebula_flow_speed = 0.016
			p.star_brightness = 1.05
			p.pale_mist_mix = 0.0
			p.celestial_weights = Vector3(1.0, 0.0, 0.0)
			p.beacon_pulse_speed = 1.0
			p.anomaly_intensity = 1.05
			p.show_blind_ring = 1.0
			p.ring_rim_color = Color(0.76, 0.58, 0.96, 0.55)
			p.ring_warning_color = Color(0.88, 0.68, 0.34, 0.95)
			p.dust_color = Color(0.68, 0.64, 0.82, 0.34)
			p.dust_speed_multiplier = 1.0
			p.star_light_color = Color(0.86, 0.76, 0.98)
			p.star_light_energy = 0.92
			p.star_light_rotation_deg = -138.0
			p.ambient_tint = Color(0.28, 0.27, 0.34)

		PresetType.IRONCLAD_BEACON:
			p.display_name = "铁誓星系 · 一号灯塔防线"
			p.sector_code = "S.C. 204 // INNER-RING // 01.IRONCLAD // BEACON: 100%"
			p.description = "重工业暗灰矿星与刺破深空的一号认知灯塔，冷硬军工硬光氛围。"
			p.bg_base_color = Color(0.016, 0.022, 0.032)
			p.nebula_primary = Color(0.05, 0.09, 0.15)
			p.nebula_secondary = Color(0.09, 0.07, 0.06)
			p.nebula_highlight = Color(0.24, 0.28, 0.34)
			p.nebula_density = 0.50
			p.nebula_flow_speed = 0.010
			p.star_brightness = 1.15
			p.pale_mist_mix = 0.0
			p.celestial_weights = Vector3(0.0, 1.0, 0.0)
			p.beacon_pulse_speed = 1.4
			p.anomaly_intensity = 0.6
			p.show_blind_ring = 0.28
			p.ring_rim_color = Color(0.62, 0.78, 0.96, 0.45)
			p.ring_warning_color = Color(0.95, 0.48, 0.16, 0.95)
			p.dust_color = Color(0.70, 0.76, 0.84, 0.26)
			p.dust_speed_multiplier = 0.75
			p.star_light_color = Color(0.90, 0.95, 1.0)
			p.star_light_energy = 1.15
			p.star_light_rotation_deg = -125.0
			p.ambient_tint = Color(0.32, 0.35, 0.40)

		PresetType.PALE_DRIFT_STORM:
			p.display_name = "苍白漂流层 · 超空间风暴边缘"
			p.sector_code = "S.C. 204 // OUTER-ABYSS // 20.PALE-TIDE // ANCHOR: ACTIVE"
			p.description = "铅灰惨白雾海缓慢翻涌，深雾暗影与远雷若隐若现，外围浮现理性锚定刻度。"
			p.bg_base_color = Color(0.045, 0.052, 0.065)
			p.nebula_primary = Color(0.18, 0.20, 0.24)
			p.nebula_secondary = Color(0.11, 0.09, 0.18)
			p.nebula_highlight = Color(0.34, 0.37, 0.42)
			p.nebula_density = 0.92
			p.nebula_flow_speed = 0.032
			p.star_brightness = 0.30
			p.pale_mist_mix = 0.90
			p.celestial_weights = Vector3(0.0, 0.0, 1.0)
			p.beacon_pulse_speed = 0.9
			p.anomaly_intensity = 1.25
			p.show_blind_ring = 0.55
			p.ring_rim_color = Color(0.55, 0.75, 0.85, 0.30)
			p.ring_warning_color = Color(0.62, 0.44, 0.95, 0.85)
			p.dust_color = Color(0.76, 0.80, 0.88, 0.42)
			p.dust_speed_multiplier = 1.85
			p.star_light_color = Color(0.74, 0.78, 0.92)
			p.star_light_energy = 0.72
			p.star_light_rotation_deg = -90.0
			p.ambient_tint = Color(0.36, 0.38, 0.44)

	return p
