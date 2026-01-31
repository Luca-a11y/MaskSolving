shader_type canvas_item;

uniform vec4 color = vec4(1, 0, 0, 1);
uniform float progress = 1;

void fragment() {
	if ((1.0 - UV.g) <= progress) {
		COLOR = color;
	} else {
		COLOR = vec4(0, 0, 0, 0);
	}
}
