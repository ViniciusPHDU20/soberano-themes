#version 300 es
// Celadon Porcelain — jade-glazed porcelain: cool celadon paper grade, soft glaze
// sheen, double hairline porcelain frame, concave corner arcs and a vermilion seal.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.24, 0.56, 0.46);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.92, 0.97, 0.92);
const vec3 GLAZE_CREAM = vec3(0.98, 0.97, 0.90);
const vec3 VERMILION = vec3(0.78, 0.17, 0.11);

float hairline(float d, float width) {
    return 1.0 - smoothstep(width * 0.5 - 0.5, width * 0.5 + 0.5, abs(d));
}

float hash12(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 uv = v_texcoord;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = uv * res;

    // Cool celadon porcelain grade + soft kiln vignette
    col = mix(col, col * vec3(0.965, 1.006, 0.978) + vec3(0.004, 0.016, 0.010), 0.46);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.18);
    col *= 1.0 - smoothstep(0.36, 0.98, length(cen)) * 0.095;

    // Glaze sheen: broad diagonal kiln reflections
    float diag = uv.x * 0.70 + uv.y * 0.71;
    float sheen = smoothstep(0.115, 0.0, abs(diag - 0.42)) * 0.85
                + smoothstep(0.060, 0.0, abs(diag - 0.74)) * 0.60;
    col += GLAZE_CREAM * sheen * 0.075;

    // Fine porcelain crackle (celadon crazing) and tactile glaze grain
    float c1 = abs(sin(px.x * 0.042 + sin(px.y * 0.031) * 2.0));
    float c2 = abs(sin(px.y * 0.050 + sin(px.x * 0.026) * 2.3));
    float crackle = smoothstep(0.020, 0.0, min(c1, c2));
    col = mix(col, SOBERANO_ACCENT, crackle * 0.12);
    col += vec3((hash12(floor(px * 0.5)) - 0.5) * 0.018);

    // Double porcelain frame (3px + 1.2px) and concave corner arcs
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    col = mix(col, SOBERANO_ACCENT, hairline(edge - 12.0, 3.0) * 0.52);
    col = mix(col, SOBERANO_ACCENT, hairline(edge - 20.0, 1.2) * 0.30);

    vec2 c = vec2(min(dl, dr), min(db, dt));
    float cornerArc = hairline(length(c) - 78.0, 2.2) * step(c.x, 80.0) * step(c.y, 80.0);
    col = mix(col, SOBERANO_ACCENT, cornerArc * 0.42);

    // Vermilion Hanco-style seal in the lower-right corner
    vec2 seal = vec2(res.x - 64.0 - px.x, res.y - 64.0 - px.y);
    float inSeal = step(abs(seal.x), 28.0) * step(abs(seal.y), 28.0);
    float sealFill = inSeal * 0.52;
    float sealBorder = inSeal * max(hairline(abs(seal.x) - 28.0, 3.0), hairline(abs(seal.y) - 28.0, 3.0));
    // carved geometric glyph strokes
    float glyph = 0.0;
    if (inSeal > 0.5) {
        glyph = max(glyph, hairline(seal.x + 10.0, 3.0) * step(abs(seal.y), 15.0));
        glyph = max(glyph, hairline(seal.y - 8.0, 3.0) * step(abs(seal.x), 14.0));
        glyph = max(glyph, hairline(seal.y + 9.0, 3.0) * step(abs(seal.x + 2.0), 10.0));
        glyph = max(glyph, hairline(seal.x - 10.0, 3.0) * step(0.0, seal.y) * step(seal.y, 15.0));
    }
    col = mix(col, VERMILION, clamp(sealFill + sealBorder * 0.85, 0.0, 0.72));
    col = mix(col, GLAZE_CREAM, glyph * 0.82);

    // Tiny celadon drop at the upper-left corner
    vec2 dropP = c - vec2(64.0);
    float drop = 1.0 - smoothstep(7.0, 9.0, length(dropP));
    col = mix(col, SOBERANO_ACCENT, drop * 0.55);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
