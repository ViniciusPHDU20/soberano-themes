#version 300 es
// Aero Cockpit — Orbital helmet visor: curved stratospheric horizon bands,
// HUD pitch ladder, bevelled visor corners with fasteners and cold orbital grade.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.28, 0.68, 0.98);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.78, 0.93, 1.00);

float hairline(float d, float width) {
    return 1.0 - smoothstep(width * 0.5 - 0.5, width * 0.5 + 0.5, abs(d));
}

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;
    vec2 uv = v_texcoord;

    // Cold orbital grade + visor vignette
    col = clamp(((col - 0.5) * 1.03) + 0.5, 0.0, 1.0);
    col = mix(col, col * vec3(0.982, 1.000, 1.018), 0.24);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.18);
    col *= 1.0 - smoothstep(0.30, 0.90, length(cen)) * 0.085;

    // Curved helmet visor bands hugging top & bottom edges
    float tb = min(px.y, res.y - px.y);
    float curve = pow(abs(uv.x - 0.5) * 2.0, 2.0) * 46.0;
    float visorD = tb - curve;
    float visorGlow = exp(-max(visorD, 0.0) / 64.0) * step(0.0, visorD);
    col += SOBERANO_ACCENT * visorGlow * 0.06;
    col += SOBERANO_HIGHLIGHT * exp(-max(visorD, 0.0) / 9.0) * step(0.0, visorD) * 0.07;

    // HUD horizon rails (top & bottom thirds) + pitch ladder ticks
    float railTop = res.y * 0.085;
    float railBot = res.y * 0.915;
    float rails = hairline(px.y - railTop, 2.0) + hairline(px.y - railBot, 2.0);
    float ladder = 0.0;
    float bandY = min(abs(px.y - (railTop - 20.0)), abs(px.y - (railBot + 20.0)));
    if (bandY < 1.5) {
        float period = abs(mod(px.x + 60.0, 120.0) - 60.0);
        ladder = hairline(period, 2.0) * step(30.0, px.x) * step(px.x, res.x - 30.0) * 0.55;
    }
    col = mix(col, SOBERANO_ACCENT, clamp(rails * 0.22 + ladder * 0.16, 0.0, 0.34));

    // Visor corner brackets (92px chamfered frame) and fasteners
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    vec2 c = vec2(min(dl, dr), min(db, dt));
    float chamfer = c.x + c.y;
    float bracket = hairline(chamfer - 92.0, 3.0) * step(c.x, 96.0) * step(c.y, 96.0);
    float inner = hairline(chamfer - 79.0, 1.3) * step(c.x, 84.0) * step(c.y, 84.0);
    col = mix(col, SOBERANO_HIGHLIGHT, bracket * 0.32);
    col = mix(col, SOBERANO_ACCENT, inner * 0.20);

    vec2 bolt = c - vec2(22.0);
    float fastener = (1.0 - smoothstep(4.2, 6.0, length(bolt))) * 0.26;
    col = mix(col, SOBERANO_HIGHLIGHT, fastener);

    // Corner attitude arcs sweeping inward
    float arc = hairline(length(c) - 150.0, 2.0) * step(c.x, 150.0) * step(c.y, 150.0) * 0.13;
    col = mix(col, SOBERANO_ACCENT, arc);

    // Fine helmet scanline texture
    col *= 1.0 - 0.012 * step(0.5, fract(px.y * 0.5));

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
