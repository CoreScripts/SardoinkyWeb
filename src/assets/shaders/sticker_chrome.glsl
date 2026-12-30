extern number time;
extern vec2   view;
extern Image  foilPattern;

vec3 chromeFoil(vec3 base, vec2 pixelPos, vec2 pointerTilt, float clock) {
    float luminance       = dot(base, vec3(0.299, 0.587, 0.114));
    vec2  tilt            = pointerTilt + vec2(sin(clock * 0.41), cos(clock * 0.33)) * 0.12;
    float blackStripe     = 1.0 - Texel(foilPattern, pixelPos / 40.0).r;
    float horizonPos      = pixelPos.y * 0.035 + (luminance - 0.5) * 1.6 + tilt.y * 1.4 + tilt.x * 0.6;
    float steelBrightness = pow(0.5 + 0.5 * sin(horizonPos * 3.14159), 1.4);
    vec3 steel = mix(vec3(0.30, 0.32, 0.37), vec3(0.98, 0.99, 1.0), steelBrightness);
    float hue = fract(dot(pixelPos, vec2(0.006, 0.011)) + luminance * 0.35 + dot(tilt, vec2(0.55, 0.35)));
    vec3 rainbow = 0.5 + 0.5 * cos(6.28318 * (hue + vec3(0.0, 0.33, 0.67)));
    vec3 foil = steel * mix(vec3(1.0), rainbow, 0.45);
    return mix(base, clamp(foil, 0.0, 1.0), blackStripe * smoothstep(0.08, 0.35, luminance));
}

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    vec4 base = Texel(image, uv);
    return vec4(chromeFoil(base.rgb, uv * 52.0, view, time), base.a) * color;
}
