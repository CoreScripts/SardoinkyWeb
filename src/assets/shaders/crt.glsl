extern vec2 screen_size;
extern number time;
extern number strength;
extern number curvature;
extern number scanline_intensity;
extern number aberration;
extern number vignette_strength;
extern number film;
extern vec3 film_tint;
extern number film_desat;
extern number film_vignette;
extern number frost;

const float SCANLINE_DENSITY = 1.5;
const float FLICKER_AMOUNT = 0.015;
const float FLICKER_SPEED = 8.0;
const float VIGNETTE_FALLOFF = 0.8;
const float FILM_VIGNETTE_START = 0.35;
const vec3 LUMINANCE_WEIGHTS = vec3(0.299, 0.587, 0.114);

const vec3 FROST_TINT = vec3(0.92, 0.98, 1.08);

vec2 bulge(vec2 uv) {
    vec2 centered = uv * 2.0 - 1.0;
    float bend = strength / (curvature * curvature);
    centered *= 1.0 + centered.yx * centered.yx * bend;
    return centered * 0.5 + 0.5;
}

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    vec2 curvedUv = bulge(uv);

    if (curvedUv.x < 0.0 || curvedUv.x > 1.0 || curvedUv.y < 0.0 || curvedUv.y > 1.0) {
        return vec4(0.0, 0.0, 0.0, 1.0);
    }

    float channelShift = aberration * strength / screen_size.x;
    vec3 result;
    result.r = Texel(image, vec2(curvedUv.x + channelShift, curvedUv.y)).r;
    result.g = Texel(image, curvedUv).g;
    result.b = Texel(image, vec2(curvedUv.x - channelShift, curvedUv.y)).b;

    float luminance = dot(result, LUMINANCE_WEIGHTS);
    result = mix(result, luminance * film_tint, film * film_desat);

    float scanline = sin(curvedUv.y * screen_size.y * SCANLINE_DENSITY) * 0.5 + 0.5;
    result *= mix(1.0, scanline, scanline_intensity * strength);

    result *= 1.0 - FLICKER_AMOUNT * strength * (1.0 - sin(time * FLICKER_SPEED));

    vec2 edgeDistance = min(curvedUv, 1.0 - curvedUv) * 2.0;
    float vignette = pow(max(edgeDistance.x * edgeDistance.y, 1e-4), vignette_strength * VIGNETTE_FALLOFF * strength);
    result *= vignette;

    vec2 aspect = vec2(screen_size.x / screen_size.y, 1.0);
    float centerDistance = length((curvedUv - 0.5) * aspect) / length(0.5 * aspect);
    result *= 1.0 - film * film_vignette * smoothstep(FILM_VIGNETTE_START, 1.0, centerDistance);

    if (frost > 0.0) {
        result = mix(result, result * FROST_TINT, frost);
    }

    return vec4(result, 1.0) * color;
}
