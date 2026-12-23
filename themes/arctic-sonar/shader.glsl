#version 300 es
// Arctic Hydrophone — sub-glacial sonar: polar cold grade, concentric sonar rings,
// static sweep sector, hydrophone waveform strip along the base and glacial edge glow.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.35, 0.86, 0.92);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.82, 0.96, 1.00);
const vec3 ICE_GLOW = vec3(0.60, 0.86, 1.00);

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

    // Polar abyss grade + cold depth vignette
    col = mix(col, col * vec3(0.955, 0.997, 1.035) + vec3(0.000, 0.006, 0.014), 0.20);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    col *= 1.0 - smoothstep(0.24, 0.94, length(cen)) * 0.08;

    // Glacial aurora wash along the top edge
    col += ICE_GLOW * pow(max(0.0, 1.0 - uv.y), 2.8) * 0.035;

    // Sonar origin in the lower-right corner: rings + static sweep wedge
    vec2 origin = vec2(res.x, res.y);
    vec2 sp = origin - px;
    float r = length(sp);
    float ang = atan(sp.x, sp.y);
    float rings = hairline(r - 170.0, 2.2) + hairline(r - 300.0, 2.4)
                + hairline(r - 440.0, 2.6) + hairline(r - 600.0, 2.8);
    float sweep = smoothstep(0.34, 0.0, abs(ang - 0.92)) * exp(-r / 620.0);
    col += SOBERANO_ACCENT * sweep * 0.065;
    col = mix(col, SOBERANO_ACCENT, clamp(rings, 0.0, 1.0) * 0.15);
    col += SOBERANO_HIGHLIGHT * exp(-r / 26.0) * 0.06;

    // Bearing ticks on the rings (every 30 degrees)
    float deg = abs(mod(ang * 57.2958 + 15.0, 30.0) - 15.0);
    float tick = hairline(deg * 0.0065, 0.010) * step(140.0, r) * step(r, 610.0);
    col = mix(col, SOBERANO_HIGHLIGHT, tick * 0.13);

    // Hydrophone waveform strip along the base (68px band)
    float baseH = res.y - px.y;
    float wave = 46.0 + 16.0 * sin(px.x * 0.036 + sin(px.x * 0.011) * 2.2)
                      + 7.0 * sin(px.x * 0.155 + 1.3);
    float waveLine = hairline(baseH - wave, 2.4) * step(12.0, baseH) * step(baseH, 86.0);
    float waveGlow = exp(-abs(baseH - wave) / 12.0) * step(8.0, baseH) * step(baseH, 88.0);
    col += SOBERANO_ACCENT * waveGlow * 0.04;
    col = mix(col, SOBERANO_HIGHLIGHT, waveLine * 0.32);

    // Fine horizontal hydrophone scanlines
    col *= 1.0 - 0.012 * step(0.5, fract(px.y / 6.0));

    // Frosted frame: 2.4px rim + 48px corner L-brackets
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    col += ICE_GLOW * exp(-edge / 18.0) * 0.035;
    col = mix(col, SOBERANO_ACCENT, hairline(edge - 3.0, 2.4) * 0.20);
    vec2 c = vec2(min(dl, dr), min(db, dt));
    float ch = hairline(c.y - 20.0, 2.2) * step(16.0, c.x) * step(c.x, 52.0);
    float cv = hairline(c.x - 20.0, 2.2) * step(16.0, c.y) * step(c.y, 52.0);
    col = mix(col, SOBERANO_HIGHLIGHT, max(ch, cv) * 0.22);

    // Suspended ice motes
    float mote = step(0.997, hash12(floor(px * 0.5)));
    col += SOBERANO_HIGHLIGHT * mote * 0.12;

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
