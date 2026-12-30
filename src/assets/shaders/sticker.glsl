extern number time;
extern vec2   pointer;
extern number hoverT;
extern vec2   canvasSize;
extern Image  chromeMask;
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

#define BEVEL_RADIUS  1.6
#define BEVEL_LIGHTEN 0.55
#define BEVEL_DARKEN  0.20
#define GLOSS_GAIN    0.60
#define GRAIN_GAIN    0.030

float cellHash(vec2 cell) {
    float foldA = fract(cell.x * 0.1213 + cell.y * 0.4719 + 0.137);
    float foldB = fract(cell.y * 0.1937 + cell.x * 0.3271 + 0.611);
    float mixed = fract(foldA * (foldB * 53.9 + 17.3));
    return fract(mixed * (foldA + 3.71) * 29.3 + foldB);
}

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    vec2 texelSize = 1.0 / canvasSize;

    vec4  base          = Texel(image, uv);
    float alpha         = base.a;
    vec3  straightColor = (alpha > 0.02) ? clamp(base.rgb / alpha, 0.0, 1.0) : vec3(0.0);

    float chromeCoverage = Texel(chromeMask, uv).r;
    if (chromeCoverage > 0.004) {
        vec2 tilt = (pointer - 0.5) * 2.0 * hoverT;
        straightColor = mix(straightColor, chromeFoil(straightColor, uv * canvasSize, tilt, time),
                            clamp(chromeCoverage / max(alpha, 0.02), 0.0, 1.0));
    }

    vec2 lightDirection = normalize(mix(vec2(-0.55, -0.83),
                                        (pointer - 0.5) * 2.0,
                                        hoverT * 0.85) + vec2(1e-5));

    float alphaLeft  = Texel(image, uv - vec2(texelSize.x, 0.0) * BEVEL_RADIUS).a;
    float alphaRight = Texel(image, uv + vec2(texelSize.x, 0.0) * BEVEL_RADIUS).a;
    float alphaUp    = Texel(image, uv - vec2(0.0, texelSize.y) * BEVEL_RADIUS).a;
    float alphaDown  = Texel(image, uv + vec2(0.0, texelSize.y) * BEVEL_RADIUS).a;

    vec2  alphaGradient = vec2(alphaRight - alphaLeft, alphaDown - alphaUp);
    float edge          = clamp(length(alphaGradient) * 1.4, 0.0, 1.0);
    vec2  outwardNormal = -normalize(alphaGradient + vec2(1e-5));
    float facingLight   = dot(outwardNormal, -lightDirection);

    float rim = edge * smoothstep(0.35, 0.85, alpha);

    straightColor = mix(straightColor, vec3(1.0), max(facingLight, 0.0) * rim * BEVEL_LIGHTEN);
    straightColor *= 1.0 - max(-facingLight, 0.0) * rim * BEVEL_DARKEN;

    float diagonalPos = (uv.x * 0.72 + uv.y * 0.69);
    float glossCenter = 0.5 + dot((pointer - 0.5) * 2.0 * hoverT, vec2(0.62, 0.42)) * 0.9
                      + sin(time * 0.18) * 0.06;
    float glossOffset = diagonalPos - glossCenter;
    float gloss       = exp(-glossOffset * glossOffset * 26.0);
    gloss = gloss * 0.7 + exp(-glossOffset * glossOffset * 240.0) * 0.5;

    vec3 lifted = straightColor + (1.0 - straightColor) * gloss * GLOSS_GAIN;
    straightColor = max(straightColor, lifted);

    float grain = cellHash(floor(uv * canvasSize)) - 0.5;
    straightColor += vec3(grain) * GRAIN_GAIN;

    straightColor = clamp(straightColor, 0.0, 1.0);

    return vec4(straightColor * alpha * color.rgb, alpha * color.a);
}
