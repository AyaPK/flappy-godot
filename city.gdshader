shader_type canvas_item;

uniform float scroll = 0.0;

void vertex() {
    UV.x += scroll;
}
