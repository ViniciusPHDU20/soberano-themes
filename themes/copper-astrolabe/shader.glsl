#version 300 es
// Copper Astrolabe — engraved brass & verdigris patina: warm copper grade, patina
// creeping in from the edges, graduated astrolabe arcs, side degree scales and
// double engraved brass frame.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.86, 0.60, 0.32);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.00, 0.86, 0.62);
const vec3 BRASS = vec3(0.94, 0.72, 0.36);
const vec3 VERDIGRIS = vec3(0.24, 0.56, 0.50);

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

    // Warm copper grade + astronomical vignette
    col = clamp(((col - 0.5) * 1.025) + 0.5, 0.0, 1.0);
    col = mix(col, col * vec3(1.016, 0.984, 0.945) + vec3(0.006, 0.002, 0.0), 0.16);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    col *= 1.0 - smoothstep(0.26, 0.94, length(cen)) * 0.075;

    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));

    // Verdigris patina deposits along the outer perimeter
    float patina = smoothstep(170.0, 8.0, edge);
    float patMod = 0.6 + 0.4 * sin(px.x * 0.021 + px.y * 0.017);
    col = mix(col, VERDIGRIS * 0.72, clamp(patina * patMod * 0.16, 0.0, 0.22));
    col += BRASS * exp(-edge / 14.0) * 0.04;

    // Astrolabe arcs radiating from the lower-left corner
    vec2 astro = vec2(px.x, res.y - px.y);
    float ar = length(astro);
    float arcs = hairline(ar - 150.0, 2.2) + hairline(ar - 220.0, 2.4) + hairline(ar - 300.0, 2.8);
    float ang = atan(astro.x, astro.y);
    float deg = abs(mod(ang * 57.2958 + 5.0, 10.0) - 5.0);
    float radTicks = hairline(deg * 0.010, 0.006) * step(150.0, ar) * step(ar, 300.0);
    float armLine = hairline(ang - 0.62, 0.010) * step(ar, 330.0) * step(20.0, ar);
    col = mix(col, BRASS, clamp(arcs * 0.17 + radTicks * 0.20 + armLine * 0.22, 0.0, 0.34));

    // Upper-right celestial arc + pivot boss
    vec2 astro2 = vec2(res.x - px.x, px.y);
    float ar2 = length(astro2);
    float arcs2 = hairline(ar2 - 118.0, 2.2) + hairline(ar2 - 172.0, 1.8);
    float boss = (1.0 - smoothstep(8.0, 11.0, ar2)) * 0.55;
    col = mix(col, BRASS, clamp(arcs2 * 0.16 + boss * 0.5, 0.0, 0.30));

    // Side degree scales (ticks every 32px, longer every 128px)
    if (min(dl, dr) >= 26.0 && min(dl, dr) <= 48.0) {
        float m = abs(mod(px.y + 16.0, 32.0) - 16.0);
        float major = abs(mod(px.y + 64.0, 128.0) - 64.0);
        col = mix(col, SOBERANO_HIGHLIGHT, hairline(m, 2.0) * 0.16 + hairline(major, 2.6) * 0.12);
    }

    // Double engraved brass perimeter frame
    col = mix(col, BRASS, hairline(edge - 11.0, 3.0) * 0.26);
    col = mix(col, SOBERANO_HIGHLIGHT, hairline(edge - 19.0, 1.3) * 0.16);

    // Fine hammered metal grain
    col += vec3((hash12(floor(px * 0.5)) - 0.5) * 0.012);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
