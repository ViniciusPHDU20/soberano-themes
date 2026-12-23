#version 300 es
// Kyoto Mirror — twilight ryokan: rose-plum dusk grade, warm lantern glow in the
// upper right and its mirror sheen below, silk-washi weave, mirror arcs and a
// delicate lacquer frame with drifting petals.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.86, 0.46, 0.50);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.00, 0.82, 0.74);
const vec3 LANTERN = vec3(1.00, 0.66, 0.42);
const vec3 DUSK_PLUM = vec3(0.20, 0.10, 0.22);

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

    // Twilight plum/rose grade + deep lacquer vignette
    col = clamp(((col - 0.5) * 1.025) + 0.5, 0.0, 1.0);
    col = mix(col, col * vec3(1.028, 0.978, 0.994) + vec3(0.006, 0.002, 0.004), 0.20);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    float vig = smoothstep(0.24, 0.94, length(cen));
    col *= 1.0 - vig * 0.085;
    col = mix(col, DUSK_PLUM, vig * 0.045);

    // Lantern glow (upper right) and mirrored sheen (lower left)
    vec2 lantP = (uv - vec2(0.86, 0.14)) * vec2(0.80, 1.0);
    float lantern = exp(-length(lantP) * 4.6);
    col += LANTERN * lantern * 0.10;
    col += SOBERANO_HIGHLIGHT * exp(-length(lantP) * 9.0) * 0.038;
    vec2 reflP = (uv - vec2(0.12, 0.90)) * vec2(0.70, 1.0);
    col += SOBERANO_ACCENT * exp(-length(reflP) * 5.2) * 0.05;

    // Silk-washi weave: fine vertical threads + horizontal weft + paper fiber
    col *= 1.0 - 0.018 * step(0.5, fract(px.x / 5.0));
    col *= 1.0 - 0.012 * step(0.5, fract(px.y / 5.0));
    col += SOBERANO_HIGHLIGHT * sin(px.x * 0.42 + sin(px.y * 0.08)) * 0.006;
    col += vec3((hash12(floor(px * 0.5)) - 0.5) * 0.014);

    // Lacquer frame + mirror arcs in the corners
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    col += SOBERANO_ACCENT * exp(-edge / 18.0) * 0.04;
    col = mix(col, SOBERANO_HIGHLIGHT, hairline(edge - 9.0, 2.8) * 0.22);
    col = mix(col, SOBERANO_ACCENT, hairline(edge - 17.0, 1.3) * 0.16);

    vec2 c = vec2(min(dl, dr), min(db, dt));
    float arc1 = hairline(length(c) - 104.0, 2.2) * step(c.x, 108.0) * step(c.y, 108.0);
    float arc2 = hairline(length(c) - 126.0, 1.4) * step(c.x, 130.0) * step(c.y, 130.0);
    col = mix(col, SOBERANO_HIGHLIGHT, clamp(arc1 * 0.20 + arc2 * 0.13, 0.0, 0.28));

    // Drifting sakura petals (static hash specks, warm highlight)
    vec2 cell = floor(px * 0.25);
    float h = hash12(cell);
    vec2 local = fract(px * 0.25) - 0.5;
    float petal = step(0.9985, h) * (1.0 - smoothstep(0.04, 0.12, abs(local.x) + abs(local.y) * 1.8));
    col += SOBERANO_HIGHLIGHT * petal * 0.30;

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
