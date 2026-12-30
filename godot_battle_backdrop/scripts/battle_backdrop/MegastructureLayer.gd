class_name MegastructureLayer
extends Node2D

## 中景程序化渲染器：
## 1. 巨型原初帝国休眠星门“盲环（Blind Ring）”残骸剪影（带缓慢旋转、恒星冷边高光与克制警示灯）
## 2. 缓慢漂移自转的远景破碎战舰与小行星暗影（受主光与临时炮火闪光动态照亮边缘）
## 3. 双层无限循环太空微尘与近景漂浮冰晶（赋予战场极强 3D 纵深与航行速度感）

var camera_offset: Vector2 = Vector2.ZERO
var camera_zoom: float = 1.0
var elapsed_time: float = 0.0

# 由 BattleBackdropController 平滑插值传入的风格参数
var ring_visibility: float = 1.0
var ring_rim_color: Color = Color(0.76, 0.58, 0.96, 0.55)
var ring_warning_color: Color = Color(0.88, 0.68, 0.34, 0.95)
var dust_color: Color = Color(0.68, 0.64, 0.82, 0.34)
var dust_speed_multiplier: float = 1.0
var light_direction: Vector2 = Vector2(-0.74, 0.67).normalized()

# 临时炮火/爆炸环境闪光
var flash_screen_pos: Vector2 = Vector2.ZERO
var flash_color: Color = Color.WHITE
var flash_energy: float = 0.0

# 程序化生成的残骸与微尘数据
var _debris_items: Array[Dictionary] = []
var _mid_dust: Array[Dictionary] = []
var _near_dust: Array[Dictionary] = []


func _ready() -> void:
	_generate_procedural_field()


func _generate_procedural_field() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 20260317 # 对应剧本神秘数字 03:17

	_debris_items.clear()
	for i in range(11):
		var sides: int = rng.randi_range(5, 8)
		var base_radius: float = rng.randf_range(22.0, 68.0)
		var pts := PackedVector2Array()
		for s in range(sides):
			var ang: float = (TAU * float(s) / float(sides)) + rng.randf_range(-0.18, 0.18)
			var rad: float = base_radius * rng.randf_range(0.62, 1.18)
			# 故意拉长一部分成为断舰龙骨剪影
			var stretch_x: float = 1.65 if (i % 3 == 0) else 1.0
			pts.append(Vector2(cos(ang) * rad * stretch_x, sin(ang) * rad))

		_debris_items.append({
			"anchor": Vector2(rng.randf_range(-0.62, 0.62), rng.randf_range(-0.48, 0.48)),
			"parallax": rng.randf_range(0.14, 0.28),
			"rot": rng.randf_range(0.0, TAU),
			"rot_speed": rng.randf_range(-0.045, 0.045),
			"drift": Vector2(rng.randf_range(-3.5, 3.5), rng.randf_range(-2.0, 2.0)),
			"points": pts,
			"has_beacon": (i % 4 == 0),
			"beacon_phase": rng.randf_range(0.0, TAU),
		})

	_mid_dust.clear()
	for i in range(95):
		_mid_dust.append({
			"pos": Vector2(rng.randf(), rng.randf()),
			"size": rng.randf_range(0.9, 2.2),
			"alpha": rng.randf_range(0.22, 0.72),
			"parallax": rng.randf_range(0.26, 0.48),
			"drift": Vector2(rng.randf_range(-0.012, -0.003), rng.randf_range(-0.004, 0.005)),
		})

	_near_dust.clear()
	for i in range(36):
		_near_dust.append({
			"pos": Vector2(rng.randf(), rng.randf()),
			"size": rng.randf_range(1.6, 3.6),
			"alpha": rng.randf_range(0.10, 0.28),
			"parallax": rng.randf_range(0.75, 1.15),
			"drift": Vector2(rng.randf_range(-0.025, -0.008), rng.randf_range(-0.006, 0.008)),
		})


func trigger_flash(screen_pos: Vector2, color: Color, energy: float) -> void:
	flash_screen_pos = screen_pos
	flash_color = color
	flash_energy = maxf(flash_energy, energy)


func update_layer(delta: float, cam_off: Vector2, cam_zoom: float) -> void:
	elapsed_time += delta
	camera_offset = cam_off
	camera_zoom = cam_zoom
	if flash_energy > 0.001:
		flash_energy = maxf(0.0, flash_energy - delta * 2.6)
	queue_redraw()


func _draw() -> void:
	var vp: Vector2 = get_viewport_rect().size
	if vp.x <= 1.0 or vp.y <= 1.0:
		return

	var zoom_scale: float = lerpf(1.0, clampf(camera_zoom, 0.35, 1.6), 0.25)

	# 1. 中景：原初帝国休眠星门“盲环”巨构剪影
	if ring_visibility > 0.01:
		_draw_blind_ring(vp, zoom_scale)

	# 2. 中景：缓慢翻滚的巨舰残骸与暗影小行星
	_draw_drifting_debris(vp, zoom_scale)

	# 3. 中/近景：无限循环视差太空冰尘与微粒
	_draw_dust_field(vp, _mid_dust, 1.0)
	_draw_dust_field(vp, _near_dust, 1.35)

	# 4. 远方炮火/爆炸瞬间环境余光漫射
	if flash_energy > 0.01:
		var glow_col := Color(flash_color.r, flash_color.g, flash_color.b, 0.22 * flash_energy)
		draw_circle(flash_screen_pos, vp.y * 0.42 * (1.2 - 0.2 * flash_energy), glow_col)


func _draw_blind_ring(vp: Vector2, zoom_scale: float) -> void:
	var base_center := Vector2(vp.x * 0.28, vp.y * 0.56) - camera_offset * 0.095
	var outer_r: float = minf(vp.x, vp.y) * 0.44 * zoom_scale
	var inner_r: float = outer_r * 0.87
	var rot_offset: float = elapsed_time * 0.012

	var body_dark := Color(0.025, 0.028, 0.038, 0.90 * ring_visibility)
	var rib_dark := Color(0.055, 0.062, 0.080, 0.82 * ring_visibility)
	var rim_col := Color(ring_rim_color.r, ring_rim_color.g, ring_rim_color.b, ring_rim_color.a * ring_visibility)

	# 若发生炮火闪光，临时提亮星门冷边
	if flash_energy > 0.02:
		rim_col = rim_col.lerp(Color(flash_color.r, flash_color.g, flash_color.b, 0.85 * ring_visibility), clampf(flash_energy * 0.65, 0.0, 0.8))

	# 星门被大缄默震裂成 4 段不均匀巨型工业弧环（比完整圆环更有末世史诗沧桑感）
	var segments: Array[Vector2] = [
		Vector2(0.08, 1.48),
		Vector2(1.68, 3.02),
		Vector2(3.38, 4.72),
		Vector2(4.92, 6.08),
	]

	for seg in segments:
		var a0: float = seg.x + rot_offset
		var a1: float = seg.y + rot_offset
		var steps: int = 24
		var poly := PackedVector2Array()
		var outer_pts := PackedVector2Array()
		var inner_pts := PackedVector2Array()

		for k in range(steps + 1):
			var t: float = float(k) / float(steps)
			var ang: float = lerpf(a0, a1, t)
			var dir := Vector2(cos(ang), sin(ang))
			# 轻微椭圆压扁营造空间斜视角透视
			var p_out := base_center + Vector2(dir.x * outer_r, dir.y * outer_r * 0.84)
			var p_in := base_center + Vector2(dir.x * inner_r, dir.y * inner_r * 0.84)
			outer_pts.append(p_out)
			inner_pts.append(p_in)

		for pt in outer_pts:
			poly.append(pt)
		for k in range(steps, -1, -1):
			poly.append(inner_pts[k])

		draw_colored_polygon(poly, body_dark)

		# 径向工业加固骨架线
		for k in range(0, steps + 1, 3):
			draw_line(inner_pts[k], outer_pts[k], rib_dark, 1.5, true)

		# 面向恒星方向的微弱高光金属切边
		draw_polyline(outer_pts, rim_col, 1.6, true)
		draw_polyline(inner_pts, Color(rim_col.r, rim_col.g, rim_col.b, rim_col.a * 0.45), 1.1, true)

		# 弧段两端的慢速脉动残余警示灯（克制、微小、极具尺度感）
		var blink: float = 0.35 + 0.65 * pow(0.5 + 0.5 * sin(elapsed_time * 1.45 + seg.x * 3.0), 3.0)
		var warn := Color(ring_warning_color.r, ring_warning_color.g, ring_warning_color.b, blink * ring_visibility)
		var lamp_pos := outer_pts[1].lerp(inner_pts[1], 0.5)
		draw_circle(lamp_pos, 2.2 * zoom_scale, warn)
		draw_circle(lamp_pos, 6.5 * zoom_scale, Color(warn.r, warn.g, warn.b, warn.a * 0.22))


func _draw_drifting_debris(vp: Vector2, zoom_scale: float) -> void:
	var half_vp := vp * 0.5
	var wrap_size := vp * 1.45

	for item in _debris_items:
		var p_factor: float = item["parallax"]
		var raw_pos: Vector2 = half_vp + item["anchor"] * vp + item["drift"] * elapsed_time - camera_offset * p_factor
		# 无限空间无缝包裹
		var pos := Vector2(
			fposmod(raw_pos.x + wrap_size.x * 0.25, wrap_size.x) - wrap_size.x * 0.25,
			fposmod(raw_pos.y + wrap_size.y * 0.25, wrap_size.y) - wrap_size.y * 0.25
		)
		var rot: float = item["rot"] + item["rot_speed"] * elapsed_time
		var src_pts: PackedVector2Array = item["points"]
		var world_pts := PackedVector2Array()
		for pt in src_pts:
			world_pts.append(pos + pt.rotated(rot) * zoom_scale)

		# 残骸本体暗影（低明度，绝不干扰前景战舰）
		var hull_col := Color(0.032, 0.036, 0.046, 0.92)
		draw_colored_polygon(world_pts, hull_col)

		# 面向恒星侧的极细轮廓受光边
		var rim_col := Color(ring_rim_color.r, ring_rim_color.g, ring_rim_color.b, 0.32)
		if flash_energy > 0.02:
			var d_flash: float = clampf(1.0 - pos.distance_to(flash_screen_pos) / (vp.x * 0.65), 0.0, 1.0)
			rim_col = rim_col.lerp(Color(flash_color.r, flash_color.g, flash_color.b, 0.85), d_flash * flash_energy)

		var closed := PackedVector2Array(world_pts)
		closed.append(world_pts[0])
		draw_polyline(closed, rim_col, 1.2, true)

		# 极少数大型断骸带有微弱闪烁的失联求救红/琥珀灯
		if item["has_beacon"]:
			var pulse: float = pow(0.5 + 0.5 * sin(elapsed_time * 2.1 + item["beacon_phase"]), 6.0)
			if pulse > 0.15:
				var dot_col := Color(ring_warning_color.r, ring_warning_color.g, ring_warning_color.b, pulse * 0.8)
				draw_circle(world_pts[0], 1.8 * zoom_scale, dot_col)


func _draw_dust_field(vp: Vector2, particles: Array[Dictionary], scale_mult: float) -> void:
	for p in particles:
		var par: float = p["parallax"]
		var drift: Vector2 = p["drift"] * dust_speed_multiplier
		var ux: float = fposmod(p["pos"].x + drift.x * elapsed_time - (camera_offset.x * par) / maxf(vp.x, 1.0), 1.0)
		var uy: float = fposmod(p["pos"].y + drift.y * elapsed_time - (camera_offset.y * par) / maxf(vp.y, 1.0), 1.0)
		var screen_pos := Vector2(ux * vp.x, uy * vp.y)

		var a: float = p["alpha"] * dust_color.a
		var col := Color(dust_color.r, dust_color.g, dust_color.b, a)
		if flash_energy > 0.02:
			var boost: float = clampf(1.0 - screen_pos.distance_to(flash_screen_pos) / (vp.x * 0.55), 0.0, 1.0)
			col = col.lerp(Color(flash_color.r, flash_color.g, flash_color.b, minf(a * 2.2, 0.85)), boost * flash_energy)

		draw_circle(screen_pos, p["size"] * scale_mult, col)
