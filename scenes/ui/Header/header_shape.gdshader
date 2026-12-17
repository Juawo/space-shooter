shader_type canvas_item;

varying vec2 local_pos;

uniform vec4 fill_color : source_color = vec4(0.298039, 0.313725, 0.349020, 1.0);
uniform vec2 rect_size = vec2(420.0, 66.0);
uniform float bottom_half_width = 73.0;
uniform float bevel_width = 44.0;
uniform float bevel_height = 27.0;

void vertex() {
	local_pos = VERTEX;
}

void fragment() {
	float dx = abs(local_pos.x - rect_size.x * 0.5);
	float from_bottom = rect_size.y - local_pos.y;

	// Upper bar / wings region (everything above bevel_height from the bottom)
	float d_wing = from_bottom - bevel_height;

	// Signed distance to the central trapezoid diagonal edge (positive = inside)
	vec2 diag_vec = vec2(-bevel_height, bevel_width);
	float diag_len = max(length(diag_vec), 0.0001);
	vec2 inward_normal = diag_vec / diag_len;
	float d_diag = dot(vec2(dx - bottom_half_width, from_bottom), inward_normal);

	// Union of upper bar and central trapezoid
	float dist = max(d_wing, d_diag);

	// Subpixel anti-aliasing (~1 physical pixel edge)
	float aa = max(0.5 * fwidth(dist), 0.0001);
	float alpha = smoothstep(-aa, aa, dist);

	COLOR = vec4(fill_color.rgb * COLOR.rgb, fill_color.a * COLOR.a * alpha);
}
