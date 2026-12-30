uniform vec3 fill;

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    return vec4(fill, Texel(image, uv).a) * color;
}
