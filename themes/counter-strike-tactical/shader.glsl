#version 300 es
// Counter-Strike Tactical — Mirage tactical HUD: steel/amber grade, compass
// azimuth tape on top, corner L-brackets, A/B site diamonds and radar grid.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(1.00, 0.62, 0.16);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.00, 0.88, 0.62);
const vec3 CS_ORANGE = vec3(1.00, 0.55, 0.10);
const vec3 CS_BLUE = vec3(0.20, 0.58, 1.00);

float hairline(float d, float width) {
    return 1.0 - smoothstep(width * 0.5 - 0.5, width * 0.5 + 0.5, abs(d));
}

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 uv = v_texcoord;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = uv * res;

    // Tactical steel/amber grade + scope vignette
    col = clamp(((col - 0.5) * 1.07) + 0.5, 0.0, 1.0);
    col = mix(col, col * vec3(0.955, 1.000, 1.045) + vec3(0.010, 0.006, 0.0), 0.38);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    col *= 1.0 - smoothstep(0.24, 0.94, length(cen)) * 0.19;

    // Fine radar coordinate grid + scanlines
    float gx = hairline(mod(px.x + 48.0, 96.0) - 48.0, 1.4);
    float gy = hairline(mod(px.y + 48.0, 96.0) - 48.0, 1.4);
    col = mix(col, SOBERANO_ACCENT, max(gx, gy) * 0.075);
    col *= 1.0 - 0.032 * step(0.5, fract(px.y / 4.0));

    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));

    // Top compass azimuth tape (ticks 28..48px from top, major every 160px)
    if (px.y >= 24.0 && px.y <= 52.0) {
        float m = abs(mod(px.x + 16.0, 32.0) - 16.0);
        float major = abs(mod(px.x + 80.0, 160.0) - 80.0);
        float len = 12.0 + 10.0 * step(major, 3.0);
        float tick = (hairline(m, 2.0) + hairline(major, 2.6)) * step(px.y, 24.0 + len);
        col = mix(col, SOBERANO_HIGHLIGHT, clamp(tick * 0.52, 0.0, 0.70));
    }
    // Centre bearing caret
    vec2 caret = vec2(px.x - res.x * 0.5, px.y - 30.0);
    float caretMask = max(hairline(caret.y, 2.4) * step(abs(caret.x), 14.0), hairline(caret.x, 2.4) * step(abs(caret.y), 8.0));
    col = mix(col, CS_ORANGE, caretMask * 0.68);

    // Corner L-brackets (76px arms, 3.2px) + inner hairline
    vec2 c = vec2(min(dl, dr), min(db, dt));
    float hArm = hairline(c.y - 26.0, 3.2) * step(22.0, c.x) * step(c.x, 98.0);
    float vArm = hairline(c.x - 26.0, 3.2) * step(22.0, c.y) * step(c.y, 98.0);
    float innerH = hairline(c.y - 34.0, 1.2) * step(30.0, c.x) * step(c.x, 76.0);
    float innerV = hairline(c.x - 34.0, 1.2) * step(30.0, c.y) * step(c.y, 76.0);
    col = mix(col, SOBERANO_HIGHLIGHT, max(hArm, vArm) * 0.62);
    col = mix(col, SOBERANO_ACCENT, max(innerH, innerV) * 0.34);

    // Bombsite diamonds: A (orange, left) and B (blue, right)
    vec2 siteA = vec2(px.x - 64.0, px.y - res.y * 0.30);
    float dA = abs(siteA.x) + abs(siteA.y);
    float ringA = hairline(dA - 13.0, 2.6) * 0.72;
    float fillA = (1.0 - smoothstep(8.0, 10.0, dA)) * 0.22;
    col = mix(col, CS_ORANGE, clamp(ringA + fillA, 0.0, 0.78));

    vec2 siteB = vec2(px.x - (res.x - 64.0), px.y - res.y * 0.44);
    float dB = abs(siteB.x) + abs(siteB.y);
    float ringB = hairline(dB - 13.0, 2.6) * 0.72;
    float fillB = (1.0 - smoothstep(8.0, 10.0, dB)) * 0.22;
    col = mix(col, CS_BLUE, clamp(ringB + fillB, 0.0, 0.78));

    // Status bars near top corners
    vec2 barP = vec2(c.x - 58.0, c.y - 58.0);
    float bars = step(0.0, barP.y) * step(barP.y, 26.0) * step(abs(barP.x), 20.0)
               * step(0.40, fract(barP.y / 9.0));
    col = mix(col, SOBERANO_ACCENT, bars * 0.48);

    // Bottom & top scope rails
    col = mix(col, SOBERANO_ACCENT, (hairline(db - 3.0, 2.0) + hairline(dt - 3.0, 2.0)) * 0.38);
    col += SOBERANO_ACCENT * exp(-edge / 18.0) * 0.10;

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
