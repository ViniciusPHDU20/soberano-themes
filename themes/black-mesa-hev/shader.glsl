#version 300 es
// Black Mesa HEV — hazard-suit visor HUD: amber scan grade, chamfered visor frame,
// segmented health/energy meters on both rails and warm suit glow.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(1.00, 0.56, 0.12);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.00, 0.82, 0.46);
const vec3 HEV_AMBER = vec3(1.00, 0.50, 0.08);
const vec3 HEV_GREEN = vec3(0.44, 0.96, 0.34);

float hairline(float d, float width) {
    return 1.0 - smoothstep(width * 0.5 - 0.5, width * 0.5 + 0.5, abs(d));
}

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 uv = v_texcoord;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = uv * res;

    // HEV warm visor grade + filmic contrast
    col = clamp(((col - 0.5) * 1.025) + 0.5, 0.0, 1.0);
    col = mix(col, col * vec3(1.018, 0.988, 0.952) + vec3(0.005, 0.002, 0.0), 0.18);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    col *= 1.0 - smoothstep(0.26, 0.94, length(cen)) * 0.08;

    // Helmet scanlines + amber edge phosphor glow
    col *= 1.0 - 0.014 * step(0.5, fract(px.y / 3.0));
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    col += HEV_AMBER * exp(-edge / 18.0) * 0.05;

    // Chamfered HEV visor frame (104px bevels) + inner hairline
    vec2 c = vec2(min(dl, dr), min(db, dt));
    float chamfer = c.x + c.y;
    float frame = hairline(chamfer - 104.0, 3.4) * step(c.x, 110.0) * step(c.y, 110.0);
    float inner = hairline(chamfer - 90.0, 1.3) * step(c.x, 96.0) * step(c.y, 96.0);
    col = mix(col, SOBERANO_HIGHLIGHT, frame * 0.28);
    col = mix(col, HEV_AMBER, inner * 0.20);

    // Segmented health (left) / energy (right) meters: 12 cells, 9 lit
    float xr = min(dl, dr);
    float inMeter = step(26.0, xr) * step(xr, 62.0);
    float cellId = floor(uv.y * 14.0);
    float inRows = step(cellId, 11.0) * step(2.0, cellId);
    float segY = step(fract(uv.y * 14.0), 0.68);
    float segX = step(fract(xr / 36.0), 0.78);
    float level = (px.x < res.x * 0.5) ? 0.74 : 0.58;
    float lit = inMeter * inRows * segY * segX * step(1.0 - uv.y, level);
    float dim = inMeter * inRows * segY * segX * step(level, 1.0 - uv.y);
    col = mix(col, SOBERANO_HIGHLIGHT, clamp(lit * 0.30 + dim * 0.045, 0.0, 0.36));

    // Green lambda/status pips at the top corners
    vec2 pip = vec2(min(dl, dr) - 46.0, min(db, dt) - 46.0);
    float pipDot = 1.0 - smoothstep(5.0, 7.0, length(pip));
    col = mix(col, HEV_GREEN, pipDot * 0.34);

    // Top scale ticks (every 96px)
    if (px.y > 16.0 && px.y < 30.0) {
        float m = abs(mod(px.x + 48.0, 96.0) - 48.0);
        col = mix(col, HEV_AMBER, hairline(m, 2.0) * 0.21);
    }

    // Top & bottom suit rails
    float rails = hairline(px.y - 6.0, 2.0) + hairline(res.y - px.y - 6.0, 2.0);
    col = mix(col, HEV_AMBER, rails * 0.21);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
