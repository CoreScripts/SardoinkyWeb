extern number time;
extern vec2 screen_size;
extern vec4 pale_band;
extern vec4 dark_band;
extern number band_count;
extern number warp;
extern number drift;
extern number churn;
extern number edge_glow;
extern number chunk;
extern vec2 parallax_offset;

float cellHash(vec2 cell) {
    cell = mod(cell, 64.0);
    float foldA = fract(cell.x * 0.1213 + cell.y * 0.4719 + 0.137);
    float foldB = fract(cell.y * 0.1937 + cell.x * 0.3271 + 0.611);
    float mixed = fract(foldA * (foldB * 53.9 + 17.3));
    return fract(mixed * (foldA + 3.71) * 29.3 + foldB);
}

vec2 cornerSlope(vec2 cell) {
    float slopeHash = cellHash(cell);
    return vec2(slopeHash, fract(slopeHash * 13.37 + 0.29)) * 2.0 - 1.0;
}

float gradientNoise(vec2 point) {
    vec2 cell    = floor(point);
    vec2 cellPos = fract(point);
    vec2 fade    = cellPos * cellPos * cellPos * (cellPos * (cellPos * 6.0 - 15.0) + 10.0);
    float corner00 = dot(cornerSlope(cell),                  cellPos);
    float corner10 = dot(cornerSlope(cell + vec2(1.0, 0.0)), cellPos - vec2(1.0, 0.0));
    float corner01 = dot(cornerSlope(cell + vec2(0.0, 1.0)), cellPos - vec2(0.0, 1.0));
    float corner11 = dot(cornerSlope(cell + vec2(1.0, 1.0)), cellPos - vec2(1.0, 1.0));
    return mix(mix(corner00, corner10, fade.x), mix(corner01, corner11, fade.x), fade.y);
}

float layered(vec2 point) {
    float total     = 0.0;
    float amplitude = 0.5;
    for (int i = 0; i < 4; i++) {
        total += amplitude * gradientNoise(point);
        point = vec2(point.x * 0.8 - point.y * 0.6,
                     point.x * 0.6 + point.y * 0.8) * 2.03 + vec2(17.3, -9.1);
        amplitude *= 0.5;
    }
    return total;
}

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    float pixelSize = length(screen_size) / chunk;
    vec2 snappedUv  = floor(screenPos / pixelSize) * pixelSize / screen_size;

    float screenAspect = screen_size.x / screen_size.y;
    vec2 fieldPos = (snappedUv - 0.5) * vec2(screenAspect, 1.0) * 3.0;
    fieldPos += parallax_offset * 0.45;

    float clock = time;
    float bend  = warp * 3.4;

    vec2 coarseFlow = vec2(
        layered(fieldPos + vec2(clock * drift * 0.08, -clock * drift * 0.05)),
        layered(fieldPos.yx + vec2(13.1 - clock * drift * 0.06, -4.7 + clock * drift * 0.07))
    );
    vec2 curledPos = fieldPos + bend * vec2(-coarseFlow.y, coarseFlow.x);

    vec2 fineFlow = vec2(
        layered(curledPos * 1.15 + vec2(-7.4 + clock * churn * 0.025, 3.3)),
        layered(curledPos * 1.15 + vec2(4.6, 11.8 - clock * churn * 0.03))
    );

    float raw = clamp(layered(fieldPos + bend * (fineFlow + 0.5 * coarseFlow)) * 0.5 + 0.5, 0.0, 1.0);
    float posterized = raw;

    float levels = max(floor(band_count + 1.0), 2.0);
    posterized = floor(posterized * levels) / (levels - 1.0);

    float bandEdge = fract(raw * levels);
    float outline = (1.0 - smoothstep(0.0, 0.22, bandEdge))
                  + (1.0 - smoothstep(0.78, 1.0, 1.0 - bandEdge));
    outline = clamp(outline, 0.0, 1.0);

    vec4 result = mix(dark_band, pale_band, step(0.5, posterized));

    result.rgb *= 1.0 - outline * 0.85;
    result.rgb += pale_band.rgb * outline * edge_glow * 0.4;

    result.a = color.a;
    return result;
}
