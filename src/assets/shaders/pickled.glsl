extern number time;
extern vec2   pointer;
extern number hoverT;
extern number revealBurst;
extern number spriteAspect;
extern vec2   spriteSize;

const float WARP_TEXELS       = 1.8;
const vec3  FILM_COLOR        = vec3(0.76, 0.78, 0.34);
const vec3  FILM_SHADOW_COLOR = vec3(0.48, 0.54, 0.20);
const float FILM_OPACITY      = 0.36;
const float WET_DARKENING     = 0.12;
const float WET_SATURATION    = 1.20;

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

    vec2  texelSize = 1.0 / spriteSize;
    vec2  aspectUv  = vec2(uv.x * spriteAspect, uv.y);

    float rim = rimRing(image, uv, texelSize, 3.0);

    float warpAmplitude = WARP_TEXELS * (1.0 + 2.0 * revealBurst);
    warpAmplitude *= 1.0 - rim * 0.85;
    vec2 warpOffset = vec2(sin(aspectUv.y * 21.0 + time * 1.05),
                           cos(aspectUv.x * 15.0 + time * 0.83)) * texelSize * warpAmplitude
                    + vec2(sin(aspectUv.x * 38.0 - time * 1.71),
                           cos(aspectUv.y * 44.0 + time * 1.43)) * texelSize * warpAmplitude * 0.4;

    vec4 warped    = Texel(image, uv + warpOffset);
    vec3 refracted = mix(base.rgb, warped.rgb, warped.a);

    float luminance = dot(refracted, vec3(0.299, 0.587, 0.114));
    vec3 wet = mix(vec3(luminance), refracted, WET_SATURATION);
    wet *= (1.0 - WET_DARKENING) + WET_DARKENING * luminance;
    vec3 filmTint = mix(FILM_SHADOW_COLOR, FILM_COLOR, luminance);
    wet = mix(wet, filmTint, FILM_OPACITY * (1.0 - luminance) * (1.0 - luminance));

    float causticWaves = sin(aspectUv.x * 17.0 + sin(aspectUv.y * 9.0 + time * 0.62) * 2.2 + time * 0.47)
                       + sin(aspectUv.y * 12.0 - sin(aspectUv.x * 7.0 - time * 0.41) * 1.8 - time * 0.33);
    float causticLevel = clamp(causticWaves * 0.5 + 0.5, 0.0, 1.0);
    float caustic = pow(causticLevel, 14.0) + 0.35 * pow(causticLevel, 4.0);
    caustic *= (0.35 + 0.65 * luminance) * (0.75 + 0.5 * rim);

    vec2  idleTilt        = vec2(sin(time * 0.31), cos(time * 0.24)) * 0.25;
    vec2  tilt            = mix(idleTilt, (pointer - 0.5) * 2.0, hoverT);
    float hotspotDistance = distance(uv, mix(vec2(0.5, 0.35) + tilt * 0.25, pointer, hoverT));
    float hotspot         = exp(-hotspotDistance * hotspotDistance * 30.0);

    float iridescence = 0.5 + 0.5 * sin(causticLevel * 4.5 + dot(tilt, vec2(1.7, -1.1)) * 2.0 + time * 0.35);
    vec3  sheen       = mix(vec3(1.00, 0.98, 0.74), vec3(0.84, 1.00, 0.66), iridescence * 0.55);

    vec3 result = wet;
    result += sheen * caustic * (0.18 + hoverT * 0.18 + revealBurst * 0.30);
    result += mix(FILM_COLOR, sheen, 0.6) * rim * (0.18 + hoverT * 0.12);
    result += sheen * hotspot * (0.10 + hoverT * 0.30 + revealBurst * 0.25);

    result = min(result, vec3(1.0));
    return vec4(result, base.a) * color;
}
