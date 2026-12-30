extern number time;
extern vec2 pointer;
extern number hoverT;
extern number spriteAspect;
extern number pattern;
extern number revealBurst;

#define PI 3.14159265
#define RINGS_PER_POOL 4.0

float cellHash(vec2 cell) {
    float foldA = fract(cell.x * 0.1213 + cell.y * 0.4719 + 0.137);
    float foldB = fract(cell.y * 0.1937 + cell.x * 0.3271 + 0.611);
    float mixed = fract(foldA * (foldB * 53.9 + 17.3));
    return fract(mixed * (foldA + 3.71) * 29.3 + foldB);
}

vec3 spectrum(float hue) {
    vec3 distanceFromPrimary = abs(fract(vec3(hue) - vec3(0.0, 1.0 / 3.0, 2.0 / 3.0) + 0.5) - 0.5);
    return clamp(2.0 - distanceFromPrimary * 6.0, 0.0, 1.0);
}

float poolFalloff(vec2 offset, float spread) {
    return 1.0 / (1.0 + dot(offset, offset) * spread);
}

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    vec4 base = Texel(image, uv);

    float darkest   = min(base.r, min(base.g, base.b));
    float brightest = max(base.r, max(base.g, base.b));
    float coverage  = clamp(brightest * 1.2, 0.0, 1.0) * mix(1.0, 0.5, darkest);

    vec2 idleTilt  = vec2(sin(time * 0.35), cos(time * 0.27)) * 0.25;
    vec2 tilt      = mix(idleTilt, (pointer - 0.5) * 2.0, hoverT);
    vec2 filmClock = vec2(time * 0.30 + tilt.x * 1.6, tilt.y * 1.6);

    vec2 centeredUv = vec2((uv.x - 0.5) * spriteAspect, uv.y - 0.5);

    vec2 dropA = vec2(0.36 * spriteAspect * sin(filmClock.x * 0.83 + 0.6),
                      0.20 * cos(filmClock.x * 0.61)) + tilt * 0.16;
    vec2 dropB = vec2(0.30 * spriteAspect * cos(filmClock.x * 0.57 + 2.1),
                      0.24 * sin(filmClock.x * 0.94 + 1.3)) - tilt * 0.12;
    vec2 dropC = vec2(0.40 * spriteAspect * sin(filmClock.x * 0.41 + 4.0),
                      0.16 * sin(filmClock.x * 0.73 + 3.2)) + tilt.yx * 0.10;
    float thickness = 0.62 * poolFalloff(centeredUv - dropA, 14.0)
                    + 0.55 * poolFalloff(centeredUv - dropB, 18.0)
                    + 0.48 * poolFalloff(centeredUv - dropC, 11.0)
                    + 0.10 * sin(centeredUv.x * 6.3 - centeredUv.y * 4.7 + filmClock.x * 1.9)
                    + 0.07 * sin(centeredUv.y * 9.1 + centeredUv.x * 2.2 - filmClock.y * 1.4);

    float crest = 0.5 + 0.5 * cos(thickness * RINGS_PER_POOL * 2.0 * PI);
    float sheen = crest * crest * 1.4 + thickness * 0.4;

    float hue = thickness * 1.1
              + dot(tilt, vec2(0.5, 0.5))
              + cellHash(vec2(pattern, 0.5))
              + time * 0.03;
    float hueSplit   = 0.020 + length(tilt) * 0.035;
    float saturation = 0.55;
    vec3 rainbow = vec3(
        mix(vec3(1.0), spectrum(hue - hueSplit), saturation).r,
        mix(vec3(1.0), spectrum(hue           ), saturation).g,
        mix(vec3(1.0), spectrum(hue + hueSplit), saturation).b
    );

    float glint = pow(crest, 8.0);
    vec3  sheet = mix(rainbow, vec3(1.0), glint * 0.5);

    float luminance = dot(base.rgb, vec3(0.299, 0.587, 0.114));
    vec3  chrome    = sheet * (0.35 + 0.95 * luminance);

    vec2  glitterCell  = floor(vec2(uv.x * spriteAspect, uv.y) * 130.0);
    float glitterHash  = cellHash(glitterCell + vec2(3.7, 8.1));
    float glitterGate  = smoothstep(0.90, 0.96, glitterHash);
    float glitterPhase = fract(glitterHash * 41.0 + dot(tilt, vec2(1.4, -0.8)) * 2.4);
    float sparkle      = pow(max(0.0, sin(glitterPhase * 6.2831)), 40.0) * glitterGate;

    float burst    = 1.0 + revealBurst * 1.6;
    float strength = 0.38 + clamp(sheen, 0.0, 1.4);
    float amount   = clamp(coverage * strength * (0.55 + hoverT * 0.4) * burst, 0.0, 1.0);
    vec3  result   = mix(base.rgb, chrome, amount);
    result += mix(vec3(1.0), rainbow, 0.5) * sparkle * coverage * (0.4 + hoverT * 0.7) * burst;

    float glareDistance = distance(uv, pointer);
    float glare         = exp(-glareDistance * glareDistance * 40.0);
    result += mix(vec3(1.0), rainbow, 0.3) * glare * coverage
            * (hoverT * 0.4 + revealBurst * 0.3);

    return vec4(result * color.rgb, base.a * color.a);
}
