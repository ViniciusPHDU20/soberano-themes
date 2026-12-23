#version 300 es
// Obsidian Pillars — volcanic basalt monoliths: twin dark side columns with
// columnar jointing, warm copper rim rails, radial gauge dials on the right tower
// and coarse basalt grain.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.86, 0.58, 0.34);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.98, 0.82, 0.62);
const vec3 BASALT = vec3(0.045, 0.045, 0.055);
const vec3 COPPER = vec3(0.90, 0.56, 0.28);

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

    // Cold basalt grade + heavy monolithic side falloff
    col = clamp(((col - 0.5) * 1.03) + 0.5, 0.0, 1.0);
    col = mix(col, col * vec3(0.982, 0.988, 0.996), 0.12);
    float side = min(uv.x, 1.0 - uv.x);
    float sideShade = 1.0 - smoothstep(0.0, 0.17, side);
    col *= 1.0 - sideShade * 0.07;
    col = mix(col, BASALT, sideShade * 0.04);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    col *= 1.0 - smoothstep(0.30, 0.96, length(cen)) * 0.065;

    // Columnar basalt vertical ribs: modulated shading + dark joint seams
    float rib = 0.5 + 0.5 * sin(px.x * 0.052);
    col *= 0.985 + 0.03 * rib;
    float seam = hairline(mod(px.x + 24.0, 48.0) - 24.0, 2.2);
    col = mix(col, BASALT, seam * 0.10);

    // Volcanic grain + ash specks
    col += vec3((hash12(floor(px * 0.5)) - 0.5) * 0.011);
    float ash = step(0.9985, hash12(floor(px * 0.75)));
    col += SOBERANO_HIGHLIGHT * ash * 0.10;

    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));

    // Twin vertical monolith rims (double rail, copper glow)
    float railX = min(dl, dr);
    col += COPPER * exp(-railX / 28.0) * 0.035;
    col = mix(col, COPPER, hairline(railX - 9.0, 3.4) * 0.19);
    col = mix(col, SOBERANO_HIGHLIGHT, hairline(railX - 18.0, 1.3) * 0.10);
    col += COPPER * exp(-min(db, dt) / 18.0) * 0.028;

    // Radial gauge dials stacked on the right tower (3 rings, 300-degree arcs)
    vec2 rp = vec2(px.x - (res.x - 86.0), px.y - res.y * 0.5);
    float cell = floor(rp.y / 190.0 + 0.5);
    vec2 gp = vec2(rp.x, rp.y - cell * 190.0);
    float gr = length(gp);
    float inDial = step(abs(cell), 1.5);
    float gAng = atan(gp.y, gp.x);
    float dialRim = hairline(gr - 46.0, 2.8) * inDial;
    float dialInner = hairline(gr - 34.0, 1.4) * inDial;
    float ticks = hairline(gr - 41.0, 3.0) * step(0.46, fract(gAng * 57.2958 / 20.0)) * inDial;
    // warm lit arc on the upper half of each dial
    float litArc = hairline(gr - 53.0, 4.0) * step(0.0, gp.y) * inDial;
    col = mix(col, COPPER, clamp(dialRim * 0.20 + ticks * 0.16 + litArc * 0.20, 0.0, 0.28));
    col = mix(col, SOBERANO_HIGHLIGHT, dialInner * 0.16);
    vec2 hub = gp;
    float hubDot = (1.0 - smoothstep(4.0, 6.0, length(hub))) * inDial;
    col = mix(col, SOBERANO_HIGHLIGHT, hubDot * 0.30);

    // Left tower: horizontal gauge slits (6 slots)
    float ly = px.y - res.y * 0.5;
    float lSlot = floor(ly / 86.0 + 0.5);
    float slotY = abs(ly - lSlot * 86.0);
    float inSlots = step(abs(lSlot), 3.5) * step(dl, 62.0) * step(20.0, dl);
    col = mix(col, BASALT, inSlots * step(slotY, 14.0) * 0.10);
    col = mix(col, COPPER, inSlots * hairline(slotY - 14.0, 2.2) * 0.17 + inSlots * hairline(slotY + 14.0, 2.2) * 0.11);

    // Top & bottom basalt lintel rails
    col = mix(col, BASALT, (step(px.y, 8.0) + step(res.y - px.y, 8.0)) * 0.14);
    col = mix(col, COPPER, (hairline(px.y - 8.0, 2.0) + hairline(res.y - px.y - 8.0, 2.0)) * 0.16);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
