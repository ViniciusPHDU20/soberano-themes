#version 300 es
// City 17 Citadel — Combine Overwatch telemetry: cold steel grade, brutalist
// chamfered frame, hazard bands, scanline telemetry field and blue edge glow.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.32, 0.62, 0.92);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.80, 0.91, 1.00);
const vec3 OVERWATCH_BLUE = vec3(0.18, 0.48, 0.86);
const vec3 CONCRETE = vec3(0.09, 0.11, 0.14);

float hairline(float d, float width) {
    return 1.0 - smoothstep(width * 0.5 - 0.5, width * 0.5 + 0.5, abs(d));
}

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 uv = v_texcoord;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = uv * res;

    // Cold Combine steel grade + heavy citadel vignette
    col = clamp(((col - 0.5) * 1.03) + 0.5, 0.0, 1.0);
    col = mix(col, col * vec3(0.95, 0.99, 1.04) + vec3(0.0, 0.004, 0.010), 0.20);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    col *= 1.0 - smoothstep(0.24, 0.94, length(cen)) * 0.085;

    // Overwatch telemetry field: scanlines + fine coordinate grid
    col *= 1.0 - 0.015 * step(0.5, fract(px.y / 4.0));
    float gx = hairline(mod(px.x + 48.0, 96.0) - 48.0, 1.4);
    float gy = hairline(mod(px.y + 48.0, 96.0) - 48.0, 1.4);
    col = mix(col, OVERWATCH_BLUE, max(gx, gy) * 0.04);

    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));

    // Hazard bands (diagonal forbidden stripes) across top and bottom
    float tb = min(db, dt);
    float hazardBand = step(22.0, tb) * step(tb, 42.0);
    float stripe = step(0.5, fract((px.x + px.y) / 20.0));
    col = mix(col, CONCRETE, hazardBand * 0.17);
    col = mix(col, SOBERANO_ACCENT, hazardBand * stripe * 0.12);
    col = mix(col, SOBERANO_HIGHLIGHT, (hairline(tb - 22.0, 2.0) + hairline(tb - 42.0, 2.0)) * 0.20);

    // Combine edge phosphor glow
    col += OVERWATCH_BLUE * exp(-edge / 22.0) * 0.05;

    // Brutalist chamfered outer frame (112px bevels)
    vec2 c = vec2(min(dl, dr), min(db, dt));
    float chamfer = c.x + c.y;
    float frame = hairline(chamfer - 112.0, 3.8) * step(c.x, 120.0) * step(c.y, 120.0);
    float inner = hairline(chamfer - 96.0, 1.4) * step(c.x, 102.0) * step(c.y, 102.0);
    col = mix(col, SOBERANO_HIGHLIGHT, frame * 0.26);
    col = mix(col, SOBERANO_ACCENT, inner * 0.20);

    // Corner data blocks (stacked telemetry bars)
    vec2 blockP = vec2(c.x - 30.0, c.y - 66.0);
    float block = step(abs(blockP.x), 16.0) * step(0.0, blockP.y) * step(blockP.y, 30.0)
                * step(0.42, fract(blockP.y / 10.0));
    col = mix(col, SOBERANO_ACCENT, block * 0.18);

    // Side calibration ticks every 80px
    if (min(dl, dr) >= 24.0 && min(dl, dr) <= 40.0) {
        float m = abs(mod(px.y + 40.0, 80.0) - 40.0);
        col = mix(col, SOBERANO_ACCENT, hairline(m, 2.0) * 0.16);
    }

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
