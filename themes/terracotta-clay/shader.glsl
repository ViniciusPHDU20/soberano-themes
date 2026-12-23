#version 300 es
// Terracotta Clay — matte fired clay: warm ochre-terracotta grade, clay grain
// and kiln mottling, raised embossed clay frame, rounded corners and a sundial
// with gnomon shadow in the lower-right corner.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.82, 0.42, 0.24);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.00, 0.82, 0.64);
const vec3 CLAY = vec3(0.76, 0.42, 0.26);
const vec3 CLAY_DARK = vec3(0.30, 0.14, 0.08);
const vec3 CLAY_LIGHT = vec3(0.99, 0.82, 0.64);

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

    // Fired terracotta grade + warm kiln vignette
    col = clamp(((col - 0.5) * 1.025) + 0.5, 0.0, 1.0);
    col = mix(col, col * vec3(1.035, 0.982, 0.935) + vec3(0.012, 0.004, 0.0), 0.20);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    col *= 1.0 - smoothstep(0.24, 0.94, length(cen)) * 0.08;

    // Matte clay grain + broad hand-thrown kiln mottling
    col += vec3((hash12(floor(px * 0.5)) - 0.5) * 0.016);
    float mottle = sin(px.x * 0.012 + sin(px.y * 0.008) * 2.5) * sin(px.y * 0.014 + sin(px.x * 0.009) * 2.0);
    col = mix(col, CLAY * 0.72, smoothstep(0.30, 0.95, 0.5 + 0.5 * mottle) * 0.055);

    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));

    // Embossed clay frame: shadow line + lit inner line + rounded corner arcs
    col = mix(col, CLAY_DARK, hairline(edge - 12.0, 4.2) * 0.23);
    col = mix(col, CLAY_LIGHT, hairline(edge - 19.0, 1.8) * 0.19);
    vec2 c = vec2(min(dl, dr), min(db, dt));
    float cornerArc = hairline(length(c) - 66.0, 3.0) * step(c.x, 70.0) * step(c.y, 70.0);
    col = mix(col, CLAY_DARK, cornerArc * 0.20);
    col += CLAY_LIGHT * exp(-edge / 20.0) * 0.045;

    // Sundial in the lower-right corner: concentric hour arcs + 12 radial rays
    vec2 sd = vec2((res.x - 40.0) - px.x, (res.y - 40.0) - px.y);
    float sr = length(sd);
    float sa = atan(sd.y, sd.x);
    float hourArcs = hairline(sr - 130.0, 2.8) * 0.22
                   + hairline(sr - 178.0, 2.4) * 0.17
                   + hairline(sr - 230.0, 2.2) * 0.12;
    float rays = hairline(abs(mod(sa * 57.2958 + 15.0, 30.0) - 15.0) * 0.012, 0.007) * step(118.0, sr) * step(sr, 236.0);
    // Gnomon: thick spine + triangular cast shadow
    vec2 gp = sd - vec2(-96.0, -96.0);
    float gnomon = hairline(gp.x - gp.y * 0.72, 5.0) * 0.60;
    float shadow = hairline(gp.x + gp.y * 0.42, 26.0) * smoothstep(0.55, 0.15, length(gp) / 120.0) * 0.22;
    col = mix(col, CLAY_DARK, clamp(shadow * 0.35 + hourArcs * 0.38 + gnomon * 0.22, 0.0, 0.34));
    col = mix(col, CLAY_LIGHT, clamp(rays * 0.15 + hourArcs * 0.22, 0.0, 0.24));

    // Top sunlight wash
    col += CLAY_LIGHT * pow(max(0.0, 1.0 - uv.y), 2.8) * 0.03;

    // Side clay pier marks
    if (min(dl, dr) >= 26.0 && min(dl, dr) <= 40.0) {
        float m = abs(mod(px.y + 48.0, 96.0) - 48.0);
        col = mix(col, CLAY_DARK, hairline(m, 2.4) * 0.15);
    }

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
