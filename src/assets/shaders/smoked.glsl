extern number time;
extern vec2   pointer;
extern number hoverT;
extern number revealBurst;
extern number spriteAspect;
extern number pattern;

const vec3  BRONZE_COLOR     = vec3(0.42, 0.22, 0.10);
const float CURE_STRENGTH    = 0.45;
const float SATURATION_BOOST = 1.22;
const vec3  SMOKE_COLOR      = vec3(0.66, 0.68, 0.70);
const float HAZE_STRENGTH    = 0.17;

float veil(vec2 point, float clock) {
    float density = sin(point.x * 3.10 + clock * 0.35) * sin(point.y * 2.30 - clock * 0.27);
    density += 0.55 * sin(point.x * 6.70 - clock * 0.51 + sin(point.y * 4.10 + clock * 0.20) * 1.5);
    return clamp(density * 0.42 + 0.5, 0.0, 1.0);
}

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    vec4 base = Texel(image, uv);
    if (base.a < 0.01) return vec4(0.0);

    vec2  aspectUv  = vec2(uv.x * spriteAspect, uv.y);
    float luminance = dot(base.rgb, vec3(0.299, 0.587, 0.114));

    vec3  smoked   = mix(vec3(luminance), base.rgb, SATURATION_BOOST);
    float darkness = (1.0 - luminance) * (1.0 - luminance);
    smoked = mix(smoked, BRONZE_COLOR, CURE_STRENGTH * darkness);
    smoked *= vec3(1.02, 0.93, 0.84);

    float sootPhase = fract(pattern * 0.6180339) * 24.0;
    float mottle    = sin(aspectUv.x * 8.5 + sootPhase) * sin(aspectUv.y * 6.5 - sootPhase * 1.7);
    float soot      = smoothstep(0.10, 0.85, mottle * 0.5 + 0.5);
    smoked *= 1.0 - soot * 0.16;

    float veilDensity = veil(aspectUv, time);
    float haze        = smoothstep(0.52, 0.95, veilDensity) * (1.0 + revealBurst);
    smoked = mix(smoked, SMOKE_COLOR, clamp(haze * HAZE_STRENGTH, 0.0, 1.0));

    vec2  idleTilt      = vec2(sin(time * 0.29), cos(time * 0.23)) * 0.25;
    vec2  tilt          = mix(idleTilt, (pointer - 0.5) * 2.0, hoverT);
    float glazeDistance = distance(uv, mix(vec2(0.5, 0.4) + tilt * 0.25, pointer, hoverT));
    float glaze         = exp(-glazeDistance * glazeDistance * 26.0) * (0.30 + 0.70 * luminance);

    vec3 result = smoked + vec3(1.00, 0.86, 0.62) * glaze
                * (0.08 + hoverT * 0.22 + revealBurst * 0.20);

    return vec4(min(result, vec3(1.0)), base.a) * color;
}
