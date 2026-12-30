vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    float alpha = Texel(image, uv).a;
    return vec4(color.rgb, alpha * color.a);
}
