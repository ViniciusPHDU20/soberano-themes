#version 300 es
// Phosphor P39 Matrix — green vacuum-phosphor CRT: P39 phosphor grade, hard
// scanlines, shadow-mask stripes, oscilloscope graticule, glowing sweep line and
// an ASCII status strip along the base.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.30, 0.96, 0.46);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.72, 1.00, 0.78);
const vec3 P39_GREEN = vec3(0.24, 1.00, 0.36);
const vec3 P39_DARK = vec3(0.015, 0.075, 0.030);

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

    // P39 green phosphor grade: luminance drives the green tube, warm channels fall off
    float luma = dot(col, vec3(0.2126, 0.7152, 0.0722));
    vec3 phosphor = vec3(luma * 1.02, luma * 1.16 + 0.012, luma * 0.60) * P39_GREEN * 1.35;
    phosphor = vec3(luma * 1.03 + col.r * 0.10, luma * 1.08 + col.g * 0.12 + 0.002, luma * 0.93 + col.b * 0.10);
    col = mix(col, phosphor, 0.14);
    col = clamp(((col - 0.5) * 1.02) + 0.5, 0.0, 1.0);

    // CRT depth vignette + dark tube corners
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.18);
    float vig = smoothstep(0.22, 0.92, length(cen));
    col *= 1.0 - vig * 0.07;
    col = mix(col, P39_DARK, vig * 0.03);

    // Hard scanlines (1px dark gap every 3px) + vertical shadow-mask stripes
    col *= 0.97 + 0.03 * smoothstep(0.0, 0.35, abs(fract(px.y / 3.0) - 0.5));
    col *= 0.99 + 0.01 * smoothstep(0.0, 0.35, abs(fract(px.x / 3.0) - 0.5));

    // Oscilloscope graticule (green grid every 64px + centre axes)
    float gx = hairline(mod(px.x + 32.0, 64.0) - 32.0, 1.6);
    float gy = hairline(mod(px.y + 32.0, 64.0) - 32.0, 1.6);
    float axes = hairline(px.x - res.x * 0.5, 1.8) * 0.20 + hairline(px.y - res.y * 0.5, 1.8) * 0.20;
    col = mix(col, P39_GREEN, clamp(max(gx, gy) * 0.04 + axes * 0.03, 0.0, 0.09));

    // Static horizontal sweep bar with phosphor bloom (classic CRT refresh band)
    float sweepY = res.y * 0.24;
    float sweep = exp(-abs(px.y - sweepY) / 26.0);
    col += P39_GREEN * sweep * 0.035;

    // ASCII status strip along the base (deterministic block glyphs)
    float stripH = res.y - px.y;
    if (stripH > 22.0 && stripH < 56.0) {
        float cellX = floor(px.x / 16.0);
        float inCellX = step(2.0, mod(px.x, 16.0)) * step(mod(px.x, 16.0), 12.0);
        float inCellY = step(4.0, mod(stripH, 14.0)) * step(mod(stripH, 14.0), 11.0);
        float glyph = step(0.35, hash12(vec2(cellX, floor(stripH / 14.0))));
        col = mix(col, P39_GREEN, inCellX * inCellY * glyph * 0.13);
    }
    col = mix(col, P39_GREEN, hairline(stripH - 62.0, 2.0) * 0.20);

    // Tube frame: 3px phosphor rim + 58px chamfered corner brackets
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    col += P39_GREEN * exp(-edge / 18.0) * 0.032;
    col = mix(col, P39_GREEN, hairline(edge - 8.0, 3.0) * 0.15);
    vec2 c = vec2(min(dl, dr), min(db, dt));
    float chamfer = c.x + c.y;
    col = mix(col, SOBERANO_HIGHLIGHT, hairline(chamfer - 56.0, 3.0) * step(c.x, 62.0) * step(c.y, 62.0) * 0.18);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
