#version 300 es
// Solaris Frame — eclipse cinema: amber-gold solar grade, radiant corona halo
// from the top centre, 2.39:1 letterbox framing with gold rules, anamorphic
// edge flare, screen grain and warm vignette.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.96, 0.74, 0.36);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.00, 0.92, 0.72);
const vec3 SOLAR_GOLD = vec3(1.00, 0.72, 0.28);
const vec3 UMBRA = vec3(0.055, 0.040, 0.030);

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

    // Golden solar grade + filmic contrast
    col = clamp(((col - 0.5) * 1.03) + 0.5, 0.0, 1.0);
    col = mix(col, col * vec3(1.015, 0.997, 0.975) + vec3(0.003, 0.001, 0.0), 0.09);

    // Eclipse corona rising from the top centre + hot core
    vec2 sunP = (uv - vec2(0.50, 0.0)) * vec2(1.0, 1.45);
    float corona = exp(-length(sunP) * 3.0);
    float core = exp(-length(sunP) * 7.5);
    col += SOLAR_GOLD * corona * 0.030;
    col += SOBERANO_HIGHLIGHT * core * 0.025;

    // Corona rings (solar prominences) arcing across the top
    float sunR = length(sunP * vec2(1.0, 1.25));
    float ring1 = hairline(sunR - 0.30, 0.0045) * step(uv.y, 0.42);
    float ring2 = hairline(sunR - 0.40, 0.0035) * step(uv.y, 0.50);
    col = mix(col, SOBERANO_HIGHLIGHT, clamp(ring1 * 0.17 + ring2 * 0.12, 0.0, 0.26));

    // Anamorphic horizontal flare across the horizon
    float flare = exp(-abs(uv.y - 0.10) * 34.0) * exp(-pow((uv.x - 0.5) * 1.6, 2.0));
    col += SOLAR_GOLD * flare * 0.04;

    // 2.39:1 cinema-scope bars with gold rules
    float tb = min(px.y, res.y - px.y);
    float bar = step(tb, 14.0);
    col = mix(col, UMBRA, bar * 0.14);
    col = mix(col, SOLAR_GOLD, (hairline(tb - 14.0, 2.0) + hairline(tb - 5.0, 1.0)) * 0.22);

    // Warm cinema vignette + film grain + gate-weave scratches
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    col *= 1.0 - smoothstep(0.26, 0.94, length(cen)) * 0.06;
    col += vec3((hash12(floor(px * 0.75)) - 0.5) * 0.008);
    float scratchCol = step(0.9988, hash12(vec2(floor(px.x / 2.0), 7.0)));
    col += SOBERANO_HIGHLIGHT * scratchCol * 0.05;

    // Thin outer gold frame
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    col = mix(col, SOLAR_GOLD, hairline(edge - 14.0, 2.4) * 0.15);
    col += SOLAR_GOLD * exp(-edge / 18.0) * 0.025;

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
