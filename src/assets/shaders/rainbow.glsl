extern number time;
extern vec2   pointer;
extern number hoverT;
extern number spriteAspect;
extern number revealBurst;

#define TIME_DRIFT    0.05
#define TILT_GAIN     2.2
#define LOBE_GAIN     1.7
#define ANISOTROPY    0.34
#define STREAK_GAIN   0.90
#define WASH_STRENGTH 0.58
#define HUE_BANDS     1.6
#define HUE_DRIFT     0.06
#define FRINGE_SPLIT  vec3(0.05, -0.02, -0.04)

vec3 spectrum(float hue) {
    vec3 distanceFromPrimary = abs(fract(vec3(hue) - vec3(0.0, 1.0 / 3.0, 2.0 / 3.0) + 0.5) - 0.5);
    return clamp(2.0 - distanceFromPrimary * 6.0, 0.0, 1.0);
}

float ridge(float phase) {
    float triangle = abs(fract(phase) - 0.5) * 2.0;
    return triangle * triangle * (3.0 - 2.0 * triangle);
}

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    vec4 base = Texel(image, uv);

    vec2  idleTilt   = vec2(sin(time * 0.29), cos(time * 0.23)) * 0.30;
    vec2  tilt       = mix(idleTilt, (pointer - 0.5) * 2.0, hoverT);
    float fieldClock = time * TIME_DRIFT + dot(tilt, vec2(0.62, 0.38)) * TILT_GAIN;

    float stretchedX = (uv.x - 0.5) * spriteAspect * ANISOTROPY;
    float centeredY  = (uv.y - 0.5);

    float ridgeA     = ridge(centeredY * 2.3 + sin(stretchedX *  7.9 + fieldClock * 3.1) * 0.16 + fieldClock * 1.3);
    float ridgeB     = ridge(centeredY * 3.7 - sin(stretchedX * 12.3 - fieldClock * 2.3) * 0.11 - fieldClock * 0.9);
    float ridgeC     = ridge(centeredY * 5.9 + stretchedX * 1.9 + fieldClock * 1.7);
    float fringeWave = cos(centeredY * 19.3 - stretchedX * 4.1 + fieldClock * 8.7);

    float ridgeField = clamp(0.50 * ridgeA + 0.30 * ridgeB + 0.40 * ridgeA * ridgeB + 0.25 * ridgeB * ridgeC + 0.05,
                             0.0, 1.0);

    float lobeAngle    = 0.55;
    float diagonalSpan = cos(lobeAngle) * spriteAspect + sin(lobeAngle);
    float diagonal     = (uv.x * cos(lobeAngle) * spriteAspect + uv.y * sin(lobeAngle)) / diagonalSpan;
    float lobeOffset   = diagonal - (0.5 + dot(tilt, vec2(0.70, 0.30)) * LOBE_GAIN);
    float lobe         = exp(-lobeOffset * lobeOffset * 6.0);

    float hue      = diagonal * HUE_BANDS + time * HUE_DRIFT
                   + dot(tilt, vec2(0.70, 0.30)) * 0.35 + ridgeField * 0.22;
    vec3  hueColor = spectrum(hue);

    float darkest   = min(base.r, min(base.g, base.b));
    float brightest = max(base.r, max(base.g, base.b));
    float coverage  = clamp(brightest * 1.4, 0.0, 1.0) * mix(0.90, 0.45, darkest);

    float punch = 1.0 + hoverT * 0.45 + revealBurst * 1.1;

    vec3 sheen = mix(base.rgb, hueColor * 1.1, 0.5) * (0.86 + 0.34 * ridgeField)
               + FRINGE_SPLIT * fringeWave * ridgeField;

    float washAmount = clamp(coverage * ridgeField * WASH_STRENGTH * (0.35 + 0.65 * lobe) * punch, 0.0, 1.0);
    vec3  result     = mix(base.rgb, sheen, washAmount);

    float streak = pow(ridgeField, 2.6) * (0.25 + 0.75 * lobe);
    result += (hueColor * 0.85 + vec3(0.15)) * streak * coverage * STREAK_GAIN * punch;

    result += vec3(1.0) * pow(lobe, 8.0) * coverage
            * (0.14 + hoverT * 0.24 + revealBurst * 0.30);

    return vec4(min(result, vec3(1.0)) * color.rgb, base.a * color.a);
}
