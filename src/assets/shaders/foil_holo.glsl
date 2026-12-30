extern number time;
extern vec2 pointer;
extern number hoverT;
extern number spriteAspect;
extern number shape;
extern number pattern;
extern number revealBurst;

float cellHash(vec2 cell) {
    float foldA = fract(cell.x * 0.1213 + cell.y * 0.4719 + 0.137);
    float foldB = fract(cell.y * 0.1937 + cell.x * 0.3271 + 0.611);
    float mixed = fract(foldA * (foldB * 53.9 + 17.3));
    return fract(mixed * (foldA + 3.71) * 29.3 + foldB);
}

float valueNoise(vec2 point) {
    vec2 cell  = floor(point);
    vec2 blend = fract(point);
    blend = blend * blend * (3.0 - 2.0 * blend);
    float corner00 = cellHash(cell);
    float corner10 = cellHash(cell + vec2(1.0, 0.0));
    float corner01 = cellHash(cell + vec2(0.0, 1.0));
    float corner11 = cellHash(cell + vec2(1.0, 1.0));
    return mix(mix(corner00, corner10, blend.x), mix(corner01, corner11, blend.x), blend.y);
}

float twoOctaveNoise(vec2 point) {
    return valueNoise(point) * 0.65 + valueNoise(point * 2.3 + 11.0) * 0.35;
}

vec3 spectrum(float hue) {
    vec3 distanceFromPrimary = abs(fract(vec3(hue) - vec3(0.0, 1.0 / 3.0, 2.0 / 3.0) + 0.5) - 0.5);
    return clamp(2.0 - distanceFromPrimary * 6.0, 0.0, 1.0);
}

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    vec4 base = Texel(image, uv);

    float neighborOffset = 0.04;
    float alphaNorth = Texel(image, uv + vec2(0.0,  neighborOffset)).a;
    float alphaSouth = Texel(image, uv + vec2(0.0, -neighborOffset)).a;
    float alphaEast  = Texel(image, uv + vec2( neighborOffset, 0.0)).a;
    float alphaWest  = Texel(image, uv + vec2(-neighborOffset, 0.0)).a;
    float rim = clamp(base.a - min(min(alphaNorth, alphaSouth), min(alphaEast, alphaWest)), 0.0, 1.0);

    vec2 idlePointer   = vec2(0.5 + 0.18 * sin(time * 0.40),
                              0.5 + 0.18 * cos(time * 0.31));
    vec2 activePointer = mix(idlePointer, pointer, hoverT);
    vec2 tilt          = (activePointer - 0.5) * 2.0;

    vec2  uvSquare         = vec2(uv.x * spriteAspect, uv.y);
    float diamondFrequency = 8.0;
    vec2  rotatedUv        = vec2(uvSquare.x + uvSquare.y,
                                  uvSquare.x - uvSquare.y) * 0.7071;
    vec2  cellId = floor(rotatedUv * diamondFrequency);
    vec2  inCell = fract(rotatedUv * diamondFrequency);

    vec2  jitter = (vec2(cellHash(cellId),
                         cellHash(cellId + vec2(17.7, 23.1))) - 0.5) * 0.16;
    vec2  centerOffset = abs(inCell - (vec2(0.5) + jitter)) * 2.0;
    float shapeDistance;
    if (shape < 0.5) {
        shapeDistance = max(centerOffset.x, centerOffset.y);
    } else {
        shapeDistance = length(centerOffset);
    }

    float perCellSize = 0.40 + 0.42 * cellHash(cellId + vec2(31.0, 19.0));
    float diamondFill = 1.0 - smoothstep(perCellSize - 0.08,
                                         perCellSize,
                                         shapeDistance);

    vec2 facetNormal = normalize(vec2(cellHash(cellId + vec2(41.0, 11.0)),
                                      cellHash(cellId + vec2(53.0, 29.0))) * 2.0
                                 - 1.0);
    float facetAlign = dot(facetNormal, tilt);
    float facetLight = pow(max(0.0, facetAlign * 0.5 + 0.5), 3.0);
    facetLight = mix(0.30, 1.15, facetLight);

    vec2  idleBandDirection = normalize(vec2(0.5, 0.9));
    float tiltMagnitude     = length(tilt);
    vec2  tiltDirection     = tilt / (tiltMagnitude + 1e-4);
    vec2  bandDirection     = normalize(mix(idleBandDirection, tiltDirection,
                                            smoothstep(0.1, 1.0, tiltMagnitude)));
    float bandPos = dot(uv, bandDirection) * 3.5
                  + dot(tilt, bandDirection) * 4.0
                  + time * 0.35;
    float band    = pow(0.5 + 0.5 * sin(bandPos), 1.8);

    vec2  patternSeed       = vec2(pattern, 0.5);
    float paletteHueBase    =       cellHash(patternSeed + vec2(0.0,  0.0));
    float paletteHueRange   = 0.3 + cellHash(patternSeed + vec2(7.0,  3.0)) * 0.8;
    float paletteSaturation = 0.45 + cellHash(patternSeed + vec2(13.0, 5.0)) * 0.35;

    float hueNoise = twoOctaveNoise(uv * 3.0);
    float facetHue = cellHash(cellId + vec2(67.0, 91.0)) * 0.20;
    float hue      = bandPos * 0.08 * paletteHueRange
                   + hueNoise * 0.25
                   + time * 0.04
                   + paletteHueBase
                   + facetHue;
    float aberration = 0.020 + length(tilt) * 0.030;
    vec3  rainbow = vec3(
        mix(vec3(1.0), spectrum(hue - aberration), paletteSaturation).r,
        mix(vec3(1.0), spectrum(hue             ), paletteSaturation).g,
        mix(vec3(1.0), spectrum(hue + aberration), paletteSaturation).b
    );

    float brightest = max(base.r, max(base.g, base.b));

    float facetThreshold = cellHash(cellId + vec2(73.0, 89.0));
    float facetActive    = smoothstep(facetThreshold * 0.60,
                                      facetThreshold * 0.60 + 0.40,
                                      band);

    vec2  fromCenter = uv - vec2(0.5);
    float tiltMask   = clamp(1.0 + dot(fromCenter, tilt) * 1.6, 0.35, 1.7);

    float burstBoost   = 1.0 + revealBurst * 2.2;
    float rimBoost     = 1.0 + rim * (0.6 + hoverT * 0.8);
    float reliefAmount = 0.10 * brightest * rimBoost * burstBoost;
    float holoAmount   = facetActive * brightest * (0.25 + hoverT * 0.65)
                       * facetLight * tiltMask * rimBoost * burstBoost;

    vec3 result = base.rgb
                + vec3(diamondFill * reliefAmount)
                + rainbow * diamondFill * holoAmount
                + vec3(diamondFill * revealBurst * 0.35 * brightest);

    vec2  glitterCell  = floor(vec2(uv.x * spriteAspect, uv.y) * 120.0);
    float glitterHash  = cellHash(glitterCell + vec2(7.3, 15.1));
    float glitterGate  = smoothstep(0.88, 0.94, glitterHash);
    float glitterPhase = fract(glitterHash * 41.0 + dot(tilt, vec2(1.3, -0.9)) * 2.6);
    float sparkle      = pow(max(0.0, sin(glitterPhase * 6.2831)), 36.0) * glitterGate;
    vec3  glitterTint  = mix(vec3(1.0), rainbow, 0.55);
    result += glitterTint * sparkle * brightest * rimBoost * burstBoost
            * (0.35 + hoverT * 0.75);

    float glareDistance = distance(uv, activePointer);
    float glare         = exp(-glareDistance * glareDistance * 60.0);
    vec3  glareTint     = mix(vec3(1.0), rainbow, 0.35);
    result += glareTint * glare * brightest
            * (hoverT * 0.55 + revealBurst * 0.40);

    return vec4(result * color.rgb, base.a * color.a);
}
