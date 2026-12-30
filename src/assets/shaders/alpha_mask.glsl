vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    if (Texel(image, uv).a < 0.5) discard;
    return color;
}
