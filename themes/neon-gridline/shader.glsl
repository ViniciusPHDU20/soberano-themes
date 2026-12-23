#version 300 es
// Neon Gridline — L-Frame industrial synthwave: glowing 72px perspective grid,
// magenta/cyan neon rails, L-shaped command bar welded to the left spine,
// scanlines and deep violet night vignette.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.76, 0.42, 0.98);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.45, 0.90, 1.00);
const vec3 NEON_MAGENTA = vec3(0.96, 0.26, 0.86);
const vec3 NEON_CYAN = vec3(0.20, 0.88, 1.00);
const vec3 NIGHT = vec3(0.055, 0.035, 0.12);

float hairline(float d, float width) {
    return 1.0 - smoothstep(width * 0.5 - 0.5, width * 0.5 + 0.5, abs(d));
}

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 uv = v_texcoord;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = uv * res;

    // Synthwave night grade + violet vignette
    col = clamp(((col - 0.5) * 1.03) + 0.5, 0.0, 1.0);
    col = mix(col, col * vec3(0.994, 0.98, 1.03) + vec3(0.005, 0.0, 0.012), 0.18);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.18);
    float vig = smoothstep(0.22, 0.92, length(cen));
    col *= 1.0 - vig * 0.085;
    col = mix(col, NIGHT, vig * 0.05);

    // Neon grid: 72px cells with core line + soft bloom; brighter toward the edges
    float gx = hairline(mod(px.x + 36.0, 72.0) - 36.0, 2.0);
    float gy = hairline(mod(px.y + 36.0, 72.0) - 36.0, 2.0);
    float glowX = exp(-abs(mod(px.x + 36.0, 72.0) - 36.0) / 9.0);
    float glowY = exp(-abs(mod(px.y + 36.0, 72.0) - 36.0) / 9.0);
    float edgeBoost = 0.30 + 0.70 * smoothstep(0.25, 1.0, max(abs(uv.x - 0.5) * 2.0, abs(uv.y - 0.5) * 2.0));
    vec3 gridCol = mix(SOBERANO_ACCENT, NEON_CYAN, smoothstep(0.30, 0.80, uv.x));
    col += gridCol * (glowX + glowY) * 0.028 * edgeBoost;
    col = mix(col, gridCol, max(gx, gy) * 0.085 * edgeBoost);

    // Scanlines
    col *= 1.0 - 0.014 * step(0.5, fract(px.y / 3.0));

    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));

    // L-frame: top command bar (16px) welded to left spine (16px)
    float topBar = step(px.y, 16.0);
    float leftSpine = step(px.x, 16.0);
    float lFrame = max(topBar, leftSpine);
    col = mix(col, NIGHT, lFrame * 0.28);
    col = mix(col, NEON_MAGENTA, topBar * hairline(px.y - 16.0, 3.0) * 0.32);
    col = mix(col, NEON_CYAN, leftSpine * hairline(px.x - 16.0, 3.0) * 0.32);
    col = mix(col, SOBERANO_HIGHLIGHT, hairline(px.y - 6.0, 1.6) * topBar * 0.22);
    col = mix(col, SOBERANO_HIGHLIGHT, hairline(px.x - 6.0, 1.6) * leftSpine * 0.22);

    // Weld seams along the L-frame (short cyan dashes every 64px)
    float weldT = step(24.0, px.x) * step(px.x, res.x - 24.0) * step(px.y, 16.0) * step(0.5, fract(px.x / 64.0));
    float weldL = step(24.0, px.y) * step(px.y, res.y - 24.0) * step(px.x, 16.0) * step(0.5, fract(px.y / 64.0));
    col = mix(col, SOBERANO_HIGHLIGHT, max(weldT, weldL) * 0.18);

    // Outer neon rim on the remaining edges + corner brackets
    col += SOBERANO_ACCENT * exp(-edge / 22.0) * 0.05;
    col = mix(col, SOBERANO_ACCENT, (hairline(dr - 3.0, 2.4) + hairline(db - 3.0, 2.4)) * 0.21);
    vec2 c = vec2(min(dl, dr), min(db, dt));
    float cornerH = hairline(c.y - 26.0, 3.0) * step(20.0, c.x) * step(c.x, 84.0);
    float cornerV = hairline(c.x - 26.0, 3.0) * step(20.0, c.y) * step(c.y, 84.0);
    col = mix(col, SOBERANO_HIGHLIGHT, max(cornerH, cornerV) * 0.23);

    // Command-bar status pips (top-right)
    vec2 pip = vec2(res.x - px.x - 46.0, px.y - 8.0);
    float pipDot = 1.0 - smoothstep(2.5, 4.0, length(pip));
    col = mix(col, NEON_CYAN, pipDot * 0.45);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
