#version 300 es
// Soberano Store — acrylic-studio-clean (adaptive glass daylight, Matugen-driven)
// Frosted atrium glass: top-left daylight wash, diagonal glass sheens,
// chamfered corner panes, luminous acrylic rim and soft daylight vignette.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.00, 0.50, 0.56);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.94, 0.98, 1.00);

float hairline(float d, float width) {
    return 1.0 - smoothstep(width * 0.5 - 0.5, width * 0.5 + 0.5, abs(d));
}

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec2 uv = v_texcoord;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = uv * res;

    // Clean daylight grade: cooler teal highlights, airy mids, gentle edge vignette
    vec3 col = src.rgb;
    col = mix(col, col * vec3(0.992, 1.002, 1.006), 0.22);
    float vig = smoothstep(0.34, 0.98, length((uv - 0.5) * vec2(1.0, 1.18)));
    col *= 1.0 - vig * 0.045;

    // Top-left daylight wash (glass atrium skylight)
    vec2 sunPos = (uv - vec2(0.24, 0.10)) * vec2(0.82, 1.0);
    float sun = pow(max(0.0, 1.0 - length(sunPos) * 1.15), 2.0);
    col += SOBERANO_HIGHLIGHT * sun * 0.045;
    col += SOBERANO_ACCENT * sun * 0.018;

    // Broad diagonal frosted-glass sheen bands across the pane
    float diag = uv.x * 0.72 + uv.y * 0.68;
    float sheen = smoothstep(0.11, 0.0, abs(diag - 0.56))
                + smoothstep(0.055, 0.0, abs(diag - 0.84)) * 0.65;
    col += SOBERANO_HIGHLIGHT * sheen * 0.028;

    // Luminous acrylic rim (soft 30px inner glow + crisp 3px bevel)
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    col += SOBERANO_HIGHLIGHT * exp(-edge / 16.0) * 0.045;
    col = mix(col, SOBERANO_HIGHLIGHT, hairline(edge - 3.0, 2.6) * 0.26);
    col = mix(col, SOBERANO_ACCENT, hairline(edge - 7.0, 1.4) * 0.14);

    // Chamfered glass corner panes (54px 45-degree bevels)
    vec2 c = vec2(min(dl, dr), min(db, dt));
    float chamfer = c.x + c.y;
    float pane = 1.0 - smoothstep(50.0, 56.0, chamfer);
    col = mix(col, col + SOBERANO_HIGHLIGHT * 0.04, pane);
    float paneLine = hairline(chamfer - 55.0, 2.6) * step(c.x, 60.0) * step(c.y, 60.0);
    col = mix(col, SOBERANO_HIGHLIGHT, paneLine * 0.30);
    col = mix(col, SOBERANO_ACCENT, hairline(chamfer - 46.0, 1.2) * step(c.x, 50.0) * step(c.y, 50.0) * 0.14);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
