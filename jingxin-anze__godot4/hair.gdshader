shader_type canvas_item;

const vec2 OFFSETS[8] = {
	vec2(-1, -1), vec2(-1, 0), vec2(-1, 1), vec2(0, -1), vec2(0, 1), 
	vec2(1, -1), vec2(1, 0), vec2(1, 1)
};

const float line_thickness = 1.0;
uniform vec4 line_color : source_color = vec4(1.0);
uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

void fragment() {
	vec2 size = line_thickness * SCREEN_PIXEL_SIZE;
	float outline = 0.0;
	for (int i = 0; i < OFFSETS.length(); i++) {
		vec2 coordinate_offset = SCREEN_UV + size * OFFSETS[i];
		outline += texture(screen_texture, coordinate_offset).a;
	}
	outline = sign(outline);
	vec4 c = texture(screen_texture, SCREEN_UV);
	if (c.a > 0.0001) {
		c.rgb /= c.a;
	}
	COLOR = mix(c, line_color, outline - c.a);
}
