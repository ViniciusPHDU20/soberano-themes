#version 300 es
// Aperture Overgrown — abandoned conservatory: warm greenhouse light shafts,
// olive moss climbing the corners, chamber frame and 5 test-chamber status rings.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.72, 0.78, 0.38);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.96, 0.89, 0.64);
const vec3 MOSS_DEEP = vec3(0.14, 0.22, 0.09);
const vec3 MOSS_LIT = vec3(0.44, 0.58, 0.22);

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

    // Overgrown olive grade + deep greenhouse shadow vignette
    col = mix(col, col * vec3(0.90, 1.02, 0.78) + vec3(0.012, 0.020, 0.004), 0.36);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    col *= 1.0 - smoothstep(0.26, 0.94, length(cen)) * 0.18;

    // Warm conservatory light shafts raking from the upper-left roof
    float diag = uv.x * 0.82 + uv.y * 0.57;
    float shaft = exp(-pow((diag - 0.20) / 0.055, 2.0))
                + exp(-pow((diag - 0.39) / 0.038, 2.0)) * 0.75
                + exp(-pow((diag - 0.61) / 0.030, 2.0)) * 0.50;
    float fall = max(0.0, 1.0 - length(uv - vec2(0.0, 0.0)) * 0.85);
    col += SOBERANO_HIGHLIGHT * shaft * fall * 0.11;

    // Moss creeping along the perimeter (organic modulated bands)
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    float wave = 0.5 + 0.5 * sin(px.x * 0.035 + sin(px.y * 0.027) * 2.4)
                         * sin(px.y * 0.031 + sin(px.x * 0.021) * 2.1);
    float mossMask = smoothstep(150.0, 0.0, edge);
    float moss = smoothstep(0.52, 0.86, wave) * mossMask;
    float speck = hash12(floor(px * 0.5));
    col = mix(col, MOSS_DEEP, clamp(moss * 0.50, 0.0, 0.62));
    col += MOSS_LIT * moss * (0.08 + speck * 0.12);

    // Aperture chamber frame: 3px chamfered corner brackets (86px) + inner hairline
    vec2 c = vec2(min(dl, dr), min(db, dt));
    float chamfer = c.x + c.y;
    float bracket = hairline(chamfer - 86.0, 3.2) * step(c.x, 92.0) * step(c.y, 92.0);
    float inner = hairline(chamfer - 72.0, 1.2) * step(c.x, 78.0) * step(c.y, 78.0);
    col = mix(col, SOBERANO_HIGHLIGHT, bracket * 0.60);
    col = mix(col, SOBERANO_ACCENT, inner * 0.42);

    // Five chamber-status rings stacked on the right rail
    vec2 rp = vec2(px.x - (res.x - 42.0), px.y - res.y * 0.5);
    float cell = floor(rp.y / 34.0 + 0.5);
    vec2 ringP = vec2(rp.x, rp.y - cell * 34.0);
    float ringD = length(ringP);
    float ring = hairline(ringD - 9.0, 2.4) * step(abs(cell), 2.5);
    float dotC = (1.0 - smoothstep(2.5, 4.5, ringD)) * step(abs(cell), 2.5);
    col = mix(col, SOBERANO_HIGHLIGHT, clamp(ring * 0.62 + dotC * 0.50, 0.0, 0.75));

    // Top skylight glow
    col += SOBERANO_HIGHLIGHT * pow(max(0.0, 1.0 - uv.y), 2.5) * 0.045;

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
