#version 300 es
// Soberano Store — acrylic-studio-clean (dark variant: obsidian glass, Matugen-driven)
// Midnight acrylic: deep cool vignette, diagonal obsidian sheen, teal glass rim,
// chamfered dark panes and subtle frosted grain.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.50, 0.83, 0.86);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.72, 0.95, 0.98);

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
    vec2 uv = v_texcoord;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = uv * res;

    vec3 col = src.rgb;

    // Deep midnight acrylic vignette + cool glass grade
    float vig = smoothstep(0.22, 0.92, length((uv - 0.5) * vec2(1.0, 1.20)));
    col *= 1.0 - vig * 0.11;
    col = mix(col, col * vec3(0.988, 1.002, 1.010), 0.22);

    // Top sheen + two broad diagonal obsidian-glass reflections
    float topSheen = pow(max(0.0, 1.0 - uv.y), 2.4);
    col += SOBERANO_HIGHLIGHT * topSheen * 0.028;
    float diag = uv.x * 0.70 + uv.y * 0.72;
    float sheen = smoothstep(0.085, 0.0, abs(diag - 0.50)) * 0.90
                + smoothstep(0.045, 0.0, abs(diag - 0.79)) * 0.65;
    col += SOBERANO_HIGHLIGHT * sheen * 0.030;

    // Luminous teal glass rim with wide inner scatter
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    col += SOBERANO_ACCENT * exp(-edge / 26.0) * 0.07;
    col += SOBERANO_HIGHLIGHT * exp(-edge / 7.0) * 0.035;
    col = mix(col, SOBERANO_ACCENT, hairline(edge - 3.0, 2.8) * 0.28);
    col = mix(col, SOBERANO_HIGHLIGHT, hairline(edge - 7.5, 1.2) * 0.14);

    // Chamfered obsidian corner panes (70px bevels)
    vec2 c = vec2(min(dl, dr), min(db, dt));
    float chamfer = c.x + c.y;
    float pane = 1.0 - smoothstep(64.0, 72.0, chamfer);
    col = mix(col, col * 0.92 + SOBERANO_ACCENT * 0.05, pane * 0.38);
    float paneLine = hairline(chamfer - 71.0, 2.8) * step(c.x, 78.0) * step(c.y, 78.0);
    col = mix(col, SOBERANO_HIGHLIGHT, paneLine * 0.26);

    // Frosted acrylic micro-grain
    col += vec3((hash12(floor(px * 0.5)) - 0.5) * 0.016);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
