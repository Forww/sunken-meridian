class_name BattleBackdropController
extends Node2D

## 《沉渊航路》可复用动态星系战斗背景总控
## 直接将 BattleBackdrop.tscn 放入任意 2D 战斗场景即可生效：
## - 自动绑定当前主 Camera2D 同步视差与缩放
## - 支持一键丝滑过渡切换当前星系视觉风格 Preset
## - 提供主恒星 DirectionalLight2D 照亮前景所有 2D PBR 舰船法线贴图
## - 暴露炮火闪光、引力冲击波与认知压力（STRESS 0~20）实时接口

signal preset_changed(preset: StarSystemPreset)

@export var initial_preset: StarSystemPreset.PresetType = StarSystemPreset.PresetType.BLACK_REEF_ECLIPSE
@export var preset_transition_speed: float = 2.4
@export var enable_world_environment: bool = true
@export var enable_star_directional_light: bool = true

const SHADER_NEBULA := preload("res://shaders/battle_backdrop/deep_space_nebula.gdshader")
const SHADER_CELESTIAL := preload("res://shaders/battle_backdrop/celestial_body.gdshader")
const SHADER_POST := preload("res://shaders/battle_backdrop/stress_and_shockwave.gdshader")

var target_preset: StarSystemPreset
var _bound_camera: Camera2D = null

# 渲染层级节点
var _bg_canvas: CanvasLayer
var _nebula_rect: ColorRect
var _celestial_rect: ColorRect
var _megastructure_layer: MegastructureLayer
var _post_canvas: CanvasLayer
var _post_rect: ColorRect

var _nebula_mat: ShaderMaterial
var _celestial_mat: ShaderMaterial
var _post_mat: ShaderMaterial

var _star_light: DirectionalLight2D
var _canvas_modulate: CanvasModulate
var _world_env: WorldEnvironment

# 平滑过渡态缓存
var _cur_bg_base: Color
var _cur_neb_pri: Color
var _cur_neb_sec: Color
var _cur_neb_hi: Color
var _cur_neb_density: float = 0.72
var _cur_neb_speed: float = 0.016
var _cur_star_bright: float = 1.05
var _cur_pale_mix: float = 0.0
var _cur_weights: Vector3 = Vector3(1.0, 0.0, 0.0)
var _cur_beacon_pulse: float = 1.0
var _cur_anomaly: float = 1.0
var _cur_ring_vis: float = 1.0
var _cur_ring_rim: Color
var _cur_ring_warn: Color
var _cur_dust_col: Color
var _cur_dust_speed: float = 1.0

# 冲击波与认知压力状态
var _target_stress_norm: float = 0.0
var _current_stress_norm: float = 0.0
var _shockwave_progress: float = 1.0


func _ready() -> void:
	_build_layers()
	set_system_preset(initial_preset, true)


func _build_layers() -> void:
	# 1. 背景 CanvasLayer（处于所有游戏战斗物体之后：layer = -100）
	_bg_canvas = CanvasLayer.new()
	_bg_canvas.name = "BackdropCanvas"
	_bg_canvas.layer = -100
	add_child(_bg_canvas)

	_nebula_mat = ShaderMaterial.new()
	_nebula_mat.shader = SHADER_NEBULA
	_nebula_rect = _create_fullscreen_rect("DeepSpaceNebula", _nebula_mat)
	_bg_canvas.add_child(_nebula_rect)

	_celestial_mat = ShaderMaterial.new()
	_celestial_mat.shader = SHADER_CELESTIAL
	_celestial_rect = _create_fullscreen_rect("CelestialBody", _celestial_mat)
	_bg_canvas.add_child(_celestial_rect)

	_megastructure_layer = MegastructureLayer.new()
	_megastructure_layer.name = "MegastructureAndDust"
	var unshaded_mat := CanvasItemMaterial.new()
	unshaded_mat.light_mode = CanvasItemMaterial.LIGHT_MODE_UNSHADED
	_megastructure_layer.material = unshaded_mat
	_bg_canvas.add_child(_megastructure_layer)

	# 2. 全局电影级 HDR Bloom & ACES 色调映射（如父场景已有 WorldEnvironment 可关闭 export 开关）
	if enable_world_environment:
		_world_env = WorldEnvironment.new()
		_world_env.name = "BattleWorldEnvironment"
		var env := Environment.new()
		env.background_mode = Environment.BG_CANVAS
		env.tonemap_mode = Environment.TONE_MAPPER_ACES
		env.tonemap_exposure = 1.05
		env.glow_enabled = true
		env.glow_intensity = 0.62
		env.glow_strength = 0.92
		env.glow_bloom = 0.14
		env.glow_hdr_threshold = 1.02
		env.glow_blend_mode = Environment.GLOW_BLEND_MODE_SOFTLIGHT
		_world_env.environment = env
		add_child(_world_env)

	# 3. 主恒星方向光（自动照亮所有带 Normal Map 的 2D PBR 舰船！）
	if enable_star_directional_light:
		_canvas_modulate = CanvasModulate.new()
		_canvas_modulate.name = "SpaceAmbientModulate"
		add_child(_canvas_modulate)

		_star_light = DirectionalLight2D.new()
		_star_light.name = "PrimaryStarLight"
		_star_light.blend_mode = Light2D.BLEND_MODE_ADD
		_star_light.range_layer_min = 0
		_star_light.range_layer_max = 50
		add_child(_star_light)

	# 4. 后处理 CanvasLayer（处于战场之上、战术 HUD 之下：layer = 85）
	_post_canvas = CanvasLayer.new()
	_post_canvas.name = "PostProcessCanvas"
	_post_canvas.layer = 85
	add_child(_post_canvas)

	_post_mat = ShaderMaterial.new()
	_post_mat.shader = SHADER_POST
	_post_rect = _create_fullscreen_rect("StressAndShockwave", _post_mat)
	_post_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_post_canvas.add_child(_post_rect)


func _create_fullscreen_rect(node_name: String, mat: ShaderMaterial) -> ColorRect:
	var rect := ColorRect.new()
	rect.name = node_name
	rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	rect.offset_left = 0.0
	rect.offset_top = 0.0
	rect.offset_right = 0.0
	rect.offset_bottom = 0.0
	rect.color = Color.WHITE
	rect.material = mat
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return rect


## 绑定外部战斗相机（如果不手动调用，将自动查找 Viewport 当前激活的 Camera2D）
func bind_camera(camera: Camera2D) -> void:
	_bound_camera = camera


## 切换当前星系战斗风格（instant=false 时丝滑插值过渡）
func set_system_preset(preset_type: StarSystemPreset.PresetType, instant: bool = false) -> void:
	target_preset = StarSystemPreset.create(preset_type)
	if instant:
		_snap_to_target_preset()
	emit_signal("preset_changed", target_preset)


## 设置当前舰队认知压力（按设计文档 0.0 ~ 20.0 传入）
func set_stress_value(stress_0_to_20: float) -> void:
	_target_stress_norm = clampf(stress_0_to_20 / 20.0, 0.0, 1.0)


## 在指定世界坐标触发战舰殉爆 / 折隙跃迁冲击波与全场景余光闪耀
func trigger_shockwave_at_world_pos(world_pos: Vector2, flash_col: Color = Color(1.0, 0.72, 0.42), strength: float = 0.032) -> void:
	var vp: Vector2 = get_viewport_rect().size
	var screen_pos: Vector2 = _world_to_screen(world_pos)
	var uv := Vector2(clampf(screen_pos.x / maxf(vp.x, 1.0), 0.0, 1.0), clampf(screen_pos.y / maxf(vp.y, 1.0), 0.0, 1.0))

	_shockwave_progress = 0.0
	_post_mat.set_shader_parameter("shockwave_center", uv)
	_post_mat.set_shader_parameter("shockwave_strength", strength)
	_post_mat.set_shader_parameter("shockwave_progress", 0.0)
	_megastructure_layer.trigger_flash(screen_pos, flash_col, 1.0)


## 仅触发环境闪光（用于大口径主炮齐射照亮背景微尘与残骸）
func trigger_distant_battle_flash(world_pos: Vector2, flash_col: Color, intensity: float = 0.6) -> void:
	_megastructure_layer.trigger_flash(_world_to_screen(world_pos), flash_col, intensity)


func _snap_to_target_preset() -> void:
	_cur_bg_base = target_preset.bg_base_color
	_cur_neb_pri = target_preset.nebula_primary
	_cur_neb_sec = target_preset.nebula_secondary
	_cur_neb_hi = target_preset.nebula_highlight
	_cur_neb_density = target_preset.nebula_density
	_cur_neb_speed = target_preset.nebula_flow_speed
	_cur_star_bright = target_preset.star_brightness
	_cur_pale_mix = target_preset.pale_mist_mix
	_cur_weights = target_preset.celestial_weights
	_cur_beacon_pulse = target_preset.beacon_pulse_speed
	_cur_anomaly = target_preset.anomaly_intensity
	_cur_ring_vis = target_preset.show_blind_ring
	_cur_ring_rim = target_preset.ring_rim_color
	_cur_ring_warn = target_preset.ring_warning_color
	_cur_dust_col = target_preset.dust_color
	_cur_dust_speed = target_preset.dust_speed_multiplier

	if _star_light:
		_star_light.color = target_preset.star_light_color
		_star_light.energy = target_preset.star_light_energy
		_star_light.rotation_degrees = target_preset.star_light_rotation_deg
	if _canvas_modulate:
		_canvas_modulate.color = target_preset.ambient_tint
	_push_uniforms(Vector2.ZERO, 1.0)


func _process(delta: float) -> void:
	if target_preset == null:
		return

	# 1. 平滑插值星系视觉预设
	var w: float = clampf(delta * preset_transition_speed, 0.0, 1.0)
	_cur_bg_base = _cur_bg_base.lerp(target_preset.bg_base_color, w)
	_cur_neb_pri = _cur_neb_pri.lerp(target_preset.nebula_primary, w)
	_cur_neb_sec = _cur_neb_sec.lerp(target_preset.nebula_secondary, w)
	_cur_neb_hi = _cur_neb_hi.lerp(target_preset.nebula_highlight, w)
	_cur_neb_density = lerpf(_cur_neb_density, target_preset.nebula_density, w)
	_cur_neb_speed = lerpf(_cur_neb_speed, target_preset.nebula_flow_speed, w)
	_cur_star_bright = lerpf(_cur_star_bright, target_preset.star_brightness, w)
	_cur_pale_mix = lerpf(_cur_pale_mix, target_preset.pale_mist_mix, w)
	_cur_weights = _cur_weights.lerp(target_preset.celestial_weights, w)
	_cur_beacon_pulse = lerpf(_cur_beacon_pulse, target_preset.beacon_pulse_speed, w)
	_cur_anomaly = lerpf(_cur_anomaly, target_preset.anomaly_intensity, w)
	_cur_ring_vis = lerpf(_cur_ring_vis, target_preset.show_blind_ring, w)
	_cur_ring_rim = _cur_ring_rim.lerp(target_preset.ring_rim_color, w)
	_cur_ring_warn = _cur_ring_warn.lerp(target_preset.ring_warning_color, w)
	_cur_dust_col = _cur_dust_col.lerp(target_preset.dust_color, w)
	_cur_dust_speed = lerpf(_cur_dust_speed, target_preset.dust_speed_multiplier, w)

	if _star_light:
		_star_light.color = _star_light.color.lerp(target_preset.star_light_color, w)
		_star_light.energy = lerpf(_star_light.energy, target_preset.star_light_energy, w)
		_star_light.rotation_degrees = lerpf(_star_light.rotation_degrees, target_preset.star_light_rotation_deg, w)
	if _canvas_modulate:
		_canvas_modulate.color = _canvas_modulate.color.lerp(target_preset.ambient_tint, w)

	# 2. 更新认知压力与冲击波进度
	_current_stress_norm = lerpf(_current_stress_norm, _target_stress_norm, clampf(delta * 4.0, 0.0, 1.0))
	if _shockwave_progress < 1.0:
		_shockwave_progress = minf(1.0, _shockwave_progress + delta * 1.45)

	# 3. 同步当前主 Camera2D 偏移与缩放
	var cam := _resolve_camera()
	var cam_pos := Vector2.ZERO
	var cam_zoom := 1.0
	if cam != null:
		cam_pos = cam.get_screen_center_position()
		cam_zoom = cam.zoom.x

	_push_uniforms(cam_pos, cam_zoom)
	_megastructure_layer.ring_visibility = _cur_ring_vis
	_megastructure_layer.ring_rim_color = _cur_ring_rim
	_megastructure_layer.ring_warning_color = _cur_ring_warn
	_megastructure_layer.dust_color = _cur_dust_col
	_megastructure_layer.dust_speed_multiplier = _cur_dust_speed
	_megastructure_layer.update_layer(delta, cam_pos, cam_zoom)


func _push_uniforms(cam_pos: Vector2, cam_zoom: float) -> void:
	var vp_size: Vector2 = get_viewport_rect().size

	_nebula_mat.set_shader_parameter("camera_offset", cam_pos)
	_nebula_mat.set_shader_parameter("camera_zoom", cam_zoom)
	_nebula_mat.set_shader_parameter("viewport_size", vp_size)
	_nebula_mat.set_shader_parameter("bg_base_color", Vector3(_cur_bg_base.r, _cur_bg_base.g, _cur_bg_base.b))
	_nebula_mat.set_shader_parameter("nebula_primary_color", Vector3(_cur_neb_pri.r, _cur_neb_pri.g, _cur_neb_pri.b))
	_nebula_mat.set_shader_parameter("nebula_secondary_color", Vector3(_cur_neb_sec.r, _cur_neb_sec.g, _cur_neb_sec.b))
	_nebula_mat.set_shader_parameter("nebula_highlight_color", Vector3(_cur_neb_hi.r, _cur_neb_hi.g, _cur_neb_hi.b))
	_nebula_mat.set_shader_parameter("nebula_density", _cur_neb_density)
	_nebula_mat.set_shader_parameter("nebula_flow_speed", _cur_neb_speed)
	_nebula_mat.set_shader_parameter("star_brightness", _cur_star_bright)
	_nebula_mat.set_shader_parameter("pale_mist_mix", _cur_pale_mix)

	_celestial_mat.set_shader_parameter("camera_offset", cam_pos)
	_celestial_mat.set_shader_parameter("camera_zoom", cam_zoom)
	_celestial_mat.set_shader_parameter("viewport_size", vp_size)
	_celestial_mat.set_shader_parameter("preset_weights", _cur_weights)
	_celestial_mat.set_shader_parameter("beacon_pulse_speed", _cur_beacon_pulse)
	_celestial_mat.set_shader_parameter("anomaly_intensity", _cur_anomaly)

	_post_mat.set_shader_parameter("viewport_size", vp_size)
	_post_mat.set_shader_parameter("stress_level", _current_stress_norm)
	_post_mat.set_shader_parameter("shockwave_progress", _shockwave_progress)


func _resolve_camera() -> Camera2D:
	if is_instance_valid(_bound_camera):
		return _bound_camera
	var vp := get_viewport()
	if vp != null:
		return vp.get_camera_2d()
	return null


func _world_to_screen(world_pos: Vector2) -> Vector2:
	var vp := get_viewport()
	if vp == null:
		return Vector2.ZERO
	return vp.get_canvas_transform() * world_pos
