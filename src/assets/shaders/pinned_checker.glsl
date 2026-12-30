uniform Image black;
uniform float cell;
uniform vec2  origin;

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    vec2  checkerSquare   = floor((screenPos - origin) / cell);
    float isMagentaSquare = mod(checkerSquare.x + checkerSquare.y, 2.0);
    return mix(Texel(black, uv), Texel(image, uv), isMagentaSquare) * color;
}
