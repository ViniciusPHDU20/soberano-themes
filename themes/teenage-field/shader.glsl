#version 300 es
// Teenage Field — OP-1 anodized aluminium: cool brushed-metal grade, diagonal
// machining sheen, brushed rails with screws, tactile key slits on the lower deck
// and a single orange OP-1 accent bar.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.28, 0.68, 0.96);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.86, 0.93, 1.00);
const vec3 ALU_LIGHT = vec3(0.93, 0.95, 0.98);
const vec3 ALU_DARK = vec3(0.16, 0.18, 0.21);
const vec3 OP1_ORANGE = vec3(1.00, 0.38, 0.13);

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

    // Cool anodized aluminium grade + machined diagonal sheen
    col = clamp(((col - 0.5) * 1.025) + 0.5, 0.0, 1.0);
    col = mix(col, col * vec3(0.988, 0.998, 1.012) + vec3(0.004, 0.005, 0.007), 0.20);
    float diag = uv.x * 0.62 + uv.y * 0.78;
    float sheen = smoothstep(0.13, 0.0, abs(diag - 0.42)) * 0.80
                + smoothstep(0.065, 0.0, abs(diag - 0.78)) * 0.55;
    col += ALU_LIGHT * sheen * 0.045;

    // Brushed-metal micro lines + fine grain
    col *= 1.0 - 0.012 * step(0.5, fract(px.y / 4.0));
    col += vec3((hash12(floor(px * 0.5)) - 0.5) * 0.012);

    // Soft metallic vignette
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.18);
    col *= 1.0 - smoothstep(0.34, 0.98, length(cen)) * 0.055;

    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));

    // Brushed aluminium rails top & bottom (38px) with machined edges
    float railT = 1.0 - smoothstep(36.0, 40.0, px.y);
    float railB = 1.0 - smoothstep(36.0, 40.0, db);
    col = mix(col, col * 0.94 + ALU_LIGHT * 0.03, clamp(railT + railB, 0.0, 1.0) * 0.28);
    col = mix(col, ALU_DARK, (hairline(px.y - 40.0, 2.4) + hairline(db - 40.0, 2.4)) * 0.20);
    col = mix(col, ALU_LIGHT, (hairline(px.y - 4.0, 1.4) + hairline(db - 4.0, 1.4)) * 0.18);

    // Side rails
    col = mix(col, ALU_DARK, (hairline(dl - 10.0, 2.4) + hairline(dr - 10.0, 2.4)) * 0.16);
    col += SOBERANO_HIGHLIGHT * exp(-edge / 18.0) * 0.03;

    // Corner screws
    vec2 c = vec2(min(dl, dr), min(db, dt));
    vec2 screw = c - vec2(22.0);
    col = mix(col, ALU_DARK, (1.0 - smoothstep(5.0, 6.8, length(screw))) * 0.28);
    col = mix(col, ALU_LIGHT, hairline(length(screw) - 2.4, 1.6) * 0.24);

    // Lower tactile key slits (8 keys across the bottom rail)
    float keyZone = step(46.0, db) * step(db, 74.0);
    float keyCell = mod(px.x + 32.0, 64.0);
    float key = step(8.0, keyCell) * step(keyCell, 56.0) * keyZone;
    col = mix(col, ALU_DARK, key * 0.12);
    col = mix(col, ALU_LIGHT, key * hairline(db - 46.0, 1.8) * 0.18 + key * hairline(db - 74.0, 1.8) * 0.12);

    // OP-1 orange accent bar (top-left rail) + power pip (top-right)
    float bar = step(46.0, px.x) * step(px.x, 132.0) * step(12.0, px.y) * step(px.y, 22.0);
    col = mix(col, OP1_ORANGE, bar * 0.48);
    vec2 pip = vec2(res.x - px.x - 56.0, px.y - 17.0);
    col = mix(col, OP1_ORANGE, (1.0 - smoothstep(4.0, 5.6, length(pip))) * 0.45);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
