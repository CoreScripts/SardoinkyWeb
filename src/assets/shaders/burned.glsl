const float BURN_AMOUNT = 0.62;
const vec3  CHAR_COLOR  = vec3(0.10, 0.06, 0.04);

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    vec4 base = Texel(image, uv);
    if (base.a < 0.01) return vec4(0.0);

    float luminance   = dot(base.rgb, vec3(0.299, 0.587, 0.114));
    vec3  desaturated = mix(base.rgb, vec3(luminance), 0.35);

    vec3 burnt = mix(desaturated, CHAR_COLOR, BURN_AMOUNT);

    return vec4(burnt, base.a) * color;
}
