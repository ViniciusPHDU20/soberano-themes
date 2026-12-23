#version 300 es
// Dota Ancients — Radiant/Dire duality: teal-emerald radiance from the upper
// left clashing with crimson-ember heat from the lower right, rune arcs in the
// corners and an etched runic frame.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.26, 0.85, 0.72);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.98, 0.62, 0.38);
const vec3 RADIANT = vec3(0.18, 0.84, 0.58);
const vec3 DIRE = vec3(0.96, 0.28, 0.16);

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

    // Dual faction grade across the screen
    float side = smoothstep(0.28, 0.72, uv.x * 0.65 + uv.y * 0.35);
    vec3 factionTint = mix(vec3(0.97, 1.02, 1.00), vec3(1.03, 0.985, 0.955), side);
    col = mix(col, col * factionTint, 0.20);
    col = clamp(((col - 0.5) * 1.025) + 0.5, 0.0, 1.0);

    // Radiant aura (upper-left) and Dire aura (lower-right)
    vec2 pR = (uv - vec2(0.06, 0.08)) * vec2(1.0, 1.05);
    float auraR = exp(-length(pR) * 4.2);
    vec2 pD = (uv - vec2(0.94, 0.92)) * vec2(1.0, 1.05);
    float auraD = exp(-length(pD) * 4.2);
    col += RADIANT * auraR * 0.075;
    col += DIRE * auraD * 0.08;

    // Ancient rune circles in opposite corners (3 rings + radial ticks)
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    vec2 c = vec2(min(dl, dr), min(db, dt));
    float cr = length(c);
    float rings = hairline(cr - 68.0, 2.2) + hairline(cr - 86.0, 2.4) + hairline(cr - 108.0, 2.0);
    float ang = atan(c.y, c.x);
    float runeTicks = hairline(abs(mod(ang * 57.2958 + 7.5, 15.0) - 7.5) * 0.011, 0.007)
                    * step(68.0, cr) * step(cr, 92.0);
    vec4 runeCol = mix(vec4(RADIANT, 1.0), vec4(DIRE, 1.0), step(res.x * 0.5, px.x));
    float runeMask = clamp(rings * 0.23 + runeTicks * 0.19, 0.0, 0.38);
    col = mix(col, runeCol.rgb * 1.15, runeMask * 0.36);
    col += runeCol.rgb * exp(-cr / 40.0) * 0.04;

    // Runic perimeter frame: 3px rule + inward ticks
    col = mix(col, runeCol.rgb, hairline(edge - 10.0, 3.0) * 0.20);
    col = mix(col, runeCol.rgb, hairline(edge - 18.0, 1.3) * 0.12);
    float perimTicks = 0.0;
    if (min(db, dt) >= 10.0 && min(db, dt) <= 28.0) {
        perimTicks = hairline(abs(mod(px.x + 24.0, 48.0) - 24.0), 2.0);
    }
    if (min(dl, dr) >= 10.0 && min(dl, dr) <= 28.0) {
        perimTicks = max(perimTicks, hairline(abs(mod(px.y + 24.0, 48.0) - 24.0), 2.0));
    }
    col = mix(col, SOBERANO_HIGHLIGHT, perimTicks * 0.12);

    // Deep fantasy vignette + arcane motes
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    col *= 1.0 - smoothstep(0.26, 0.94, length(cen)) * 0.085;
    float mote = step(0.998, hash12(floor(px * 0.5)));
    col += vec3(mote * 0.16);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
