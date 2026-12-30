extern number time;
extern vec2   pointer;
extern number hoverT;
extern number revealBurst;
extern number spriteAspect;
extern vec2   spriteSize;

const float GRAIN_FREQUENCY = 130.0;
const vec3  SALT_COLOR      = vec3(0.97, 0.98, 1.00);
const float CURE_STRENGTH   = 0.16;
const float DESATURATION    = 0.22;

float cellHash(vec2 cell) {
    float foldA = fract(cell.x * 0.1213 + cell.y * 0.4719 + 0.137);
    float foldB = fract(cell.y * 0.1937 + cell.x * 0.3271 + 0.611);
    float mixed = fract(foldA * (foldB * 53.9 + 17.3));
    return fract(mixed * (foldA + 3.71) * 29.3 + foldB);
}

float rimRing(Image image, vec2 uv, vec2 texelSize, float radius) {
    float alphaSum = Texel(image, uv + vec2(texelSize.x * radius, 0.0)).a
                   + Texel(image, uv - vec2(texelSize.x * radius, 0.0)).a
                   + Texel(image, uv + vec2(0.0, texelSize.y * radius)).a
                   + Texel(image, uv - vec2(0.0, texelSize.y * radius)).a;
    return 1.0 - alphaSum * 0.25;
}

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    vec4 base = Texel(image, uv);
    if (base.a < 0.01) return vec4(0.0);

    float luminance   = dot(base.rgb, vec3(0.299, 0.587, 0.114));
    vec3  desaturated = mix(base.rgb, vec3(luminance), DESATURATION);
    vec3  cured       = mix(desaturated, SALT_COLOR, CURE_STRENGTH);

    vec2  texelSize = 1.0 / spriteSize;
    float rimNear   = rimRing(image, uv, texelSize, 3.0);
    float rimFar    = rimRing(image, uv, texelSize, 9.0);
    float crust     = clamp(0.28 + 0.42 * rimFar + 0.32 * rimNear + 0.22 * revealBurst, 0.0, 1.0);

    vec2 idleTilt = vec2(sin(time * 0.35), cos(time * 0.27)) * 0.25;
    vec2 tilt     = mix(idleTilt, (pointer - 0.5) * 2.0, hoverT);

    vec2  grainPos      = vec2(uv.x * spriteAspect, uv.y) * GRAIN_FREQUENCY;
    float grainHash     = cellHash(floor(grainPos) + vec2(3.7, 8.1));
    float dustThreshold = mix(0.95, 0.79, crust);
    float dust          = smoothstep(dustThreshold, dustThreshold + 0.04, grainHash);

    float crystalHash      = cellHash(floor(grainPos * 0.5) + vec2(11.3, 2.9));
    float crystalThreshold = mix(0.99, 0.94, crust);
    float crystal          = smoothstep(crystalThreshold, crystalThreshold + 0.02, crystalHash);

    float glintPhase = fract(grainHash * 41.0 + dot(tilt, vec2(1.3, -0.9)) * 2.6 + time * 0.06);
    float flash      = pow(max(0.0, sin(glintPhase * 6.2831)), 36.0);
    float glint      = flash * (0.30 + hoverT * 0.60) + revealBurst * 0.65;

    vec3 result = cured;
    result = mix(result, SALT_COLOR * (0.82 + 0.18 * grainHash), dust * 0.42);
    result = mix(result, SALT_COLOR, crystal * 0.78);
    result = min(result + SALT_COLOR * max(dust * 0.35, crystal) * glint * 0.45, vec3(1.0));

    return vec4(result, base.a) * color;
}
