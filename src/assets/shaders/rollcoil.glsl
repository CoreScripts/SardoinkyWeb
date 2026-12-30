extern number scroll;
extern number vRepeat;
extern number shadowFrom;
extern number shadow;
extern number hlFrom;
extern number hlTo;
extern vec3 highlight;
extern number hlMix;

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    float across    = uv.x * 2.0 - 1.0;
    float longitude = asin(clamp(across, -1.0, 1.0));
    vec2  tileUv    = vec2(fract(longitude / 6.2831853 + 0.5 - scroll), fract(uv.y * vRepeat));
    vec4  steel     = Texel(image, tileUv);
    vec3  result    = steel.rgb;

    if (across > shadowFrom) result *= shadow;
    if (across > hlFrom && across < hlTo) result = mix(result, highlight, hlMix);
    return vec4(result, steel.a) * color;
}
