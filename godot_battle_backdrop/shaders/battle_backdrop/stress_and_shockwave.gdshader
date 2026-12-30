shader_type canvas_item;
render_mode unshaded;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_linear_mipmap;

// 认知压力归一化值：0.0 (完全清醒) ~ 1.0 (STRESS = 20 极限崩溃)
uniform float stress_level : hint_range(0.0, 1.0) = 0.0;

// 爆炸 / 折隙闪现屏幕空间引力冲击波参数
uniform vec2 shockwave_center = vec2(0.5, 0.5);
uniform float shockwave_progress : hint_range(0.0, 1.0) = 1.0;
uniform float shockwave_strength = 0.032;
uniform vec2 viewport_size = vec2(1920.0, 1080.0);

float hash11(float p) {
	p = fract(p * 0.1031);
	p *= p + 33.33;
	p *= p + p;
	return fract(p);
}

void fragment() {
	vec2 uv = SCREEN_UV;
	float aspect = viewport_size.x / max(viewport_size.y, 1.0);
	vec2 centered = (uv - 0.5) * vec2(aspect, 1.0);
	float edge_dist = length(centered);

	// 1. 屏幕空间引力/殉爆冲击波（仅在 progress < 0.99 时激活）
	vec2 warped_uv = uv;
	float shock_highlight = 0.0;
	if (shockwave_progress < 0.99) {
		vec2 diff = (uv - shockwave_center) * vec2(aspect, 1.0);
		float dist = length(diff);
		float radius = shockwave_progress * 0.85;
		float band = exp(-pow((dist - radius) * 26.0, 2.0));
		float decay = 1.0 - shockwave_progress;
		vec2 dir = dist > 0.0001 ? normalize(diff) : vec2(0.0);
		warped_uv -= (dir / vec2(aspect, 1.0)) * band * shockwave_strength * decay;
		shock_highlight = band * decay * 0.25;
	}

	// 2. 高压力下的极克制水平微抖（仅持续极短帧，绝不做廉价花屏）
	float high_stress = smoothstep(0.55, 1.0, stress_level);
	if (high_stress > 0.01) {
		float pulse_tick = floor(TIME * 12.0);
		float glitch_gate = step(0.955, hash11(pulse_tick * 1.73));
		float line_band = step(0.94, hash11(floor(uv.y * 90.0) + pulse_tick));
		warped_uv.x += (hash11(pulse_tick * 3.1) - 0.5) * 0.007 * glitch_gate * line_band * high_stress;
	}

	// 3. 边缘微弱径向色散（仅在边缘显现，中心战斗视野 100% 锐利可读）
	float chroma_amount = (0.0006 + stress_level * 0.0038) * smoothstep(0.32, 0.95, edge_dist);
	vec2 chroma_dir = (uv - 0.5) * chroma_amount;

	float r = texture(screen_texture, clamp(warped_uv + chroma_dir, vec2(0.001), vec2(0.999))).r;
	float g = texture(screen_texture, clamp(warped_uv, vec2(0.001), vec2(0.999))).g;
	float b = texture(screen_texture, clamp(warped_uv - chroma_dir, vec2(0.001), vec2(0.999))).b;
	vec3 col = vec3(r, g, b);

	// 冲击波边缘微微折射泛青紫光
	col += vec3(0.45, 0.65, 0.95) * shock_highlight;

	// 4. 克制暗角 + 高压力边缘冷去色与幽微紫金虚影
	float vignette_inner = mix(0.62, 0.34, stress_level);
	float vignette = smoothstep(1.18, vignette_inner, edge_dist);
	col *= mix(mix(0.76, 0.42, stress_level), 1.0, vignette);

	if (stress_level > 0.25) {
		float desat_weight = smoothstep(0.25, 1.0, stress_level) * smoothstep(0.30, 0.95, edge_dist) * 0.45;
		float luma = dot(col, vec3(0.299, 0.587, 0.114));
		col = mix(col, vec3(luma) * vec3(0.92, 0.88, 1.04), desat_weight);
	}

	// 极高压力时偶尔浮现几乎不可察觉的非欧几何同心圆环残影
	if (stress_level > 0.65) {
		float breath = 0.5 + 0.5 * sin(TIME * 0.85);
		float ring_a = exp(-abs(edge_dist - (0.42 + breath * 0.03)) * 180.0);
		float ring_b = exp(-abs(edge_dist - (0.58 - breath * 0.02)) * 160.0);
		float ghost_strength = smoothstep(0.65, 1.0, stress_level) * 0.11 * breath;
		col += vec3(0.62, 0.46, 0.88) * (ring_a + ring_b) * ghost_strength;
	}

	// 极其细微的电影暗部胶片颗粒（彻底消除暗蓝渐变色带 banding）
	float grain = (hash11(dot(uv * viewport_size, vec2(12.9898, 78.233)) + fract(TIME) * 100.0) - 0.5) * 0.012;
	col += grain;

	COLOR = vec4(col, 1.0);
}
