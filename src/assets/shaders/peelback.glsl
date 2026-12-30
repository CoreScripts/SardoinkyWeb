extern Image steel;
extern vec2 steelScale;
extern number steelMid;

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    if (Texel(image, uv).a < 0.5) discard;
    vec3 steelColor = Texel(steel, uv * steelScale).rgb / steelMid;
    return vec4(color.rgb * steelColor, color.a);
}
