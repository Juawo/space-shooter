shader_type canvas_item;

varying vec2 local_pos;

uniform vec4 color_a : source_color = vec4(1.0,1.0,1.0,1.0);
uniform vec4 color_b : source_color = vec4(0.0,0.0,0.0,0.0);

uniform float thickness_a = 20.0;
uniform float thickness_b = 20.0;

uniform float angle_deg : hint_range(-180.0, 180.0) = 45.0;

uniform float speed = 30.0;

void vertex() {
	local_pos = VERTEX;
}

void fragment() {
	float rad = radians(angle_deg);
	vec2 dir = vec2(cos(rad), sin(rad));
	float period = thickness_a + thickness_b;
	float coord = dot(local_pos, dir) + TIME * speed;
	float cycle_pos = mod(coord, period); 
	float mask = step(thickness_a, cycle_pos);
	COLOR = mix(color_a, color_b, mask);
	
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
