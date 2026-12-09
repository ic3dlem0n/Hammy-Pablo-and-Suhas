shader_type canvas_item;

uniform vec4 flash_color : source_color = vec4(0.68, 0.18, 1.0, 1.0);
uniform float intensity : hint_range(0.0, 1.0) = 0.0;
uniform float vignette_strength : hint_range(0.0, 2.0) = 0.65;
uniform float pulse_speed = 14.0;

void fragment() {
	vec2 centered = UV - vec2(0.5);
	float dist = length(centered) * 1.4;
	float edge_boost = mix(0.65, 1.25, clamp(dist * vignette_strength, 0.0, 1.0));
	float shimmer = 0.85 + 0.15 * sin(TIME * pulse_speed);
	float alpha = clamp(intensity * edge_boost * shimmer, 0.0, 1.0);
	COLOR = vec4(flash_color.rgb, alpha);
}
