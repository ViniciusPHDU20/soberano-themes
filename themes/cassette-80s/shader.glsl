#version 300 es
// Cassette Deck 80s — analog tape night: rose/teal edge wash, magnetic grain and
// tracking lines, wooden deck bevels and dual segmented VU meters in the base.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.96, 0.42, 0.66);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.00, 0.78, 0.90);
const vec3 TAPE_TEAL = vec3(0.24, 0.72, 0.86);
const vec3 VU_GREEN = vec3(0.34, 0.88, 0.46);
const vec3 VU_AMBER = vec3(1.00, 0.72, 0.20);
const vec3 VU_RED = vec3(1.00, 0.26, 0.22);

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

    // Warm analog night grade
    col = clamp(((col - 0.5) * 1.02) + 0.5, 0.0, 1.0);
    col = mix(col, col * vec3(1.02, 0.984, 0.998) + vec3(0.006, 0.0, 0.005), 0.20);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    col *= 1.0 - smoothstep(0.24, 0.94, length(cen)) * 0.075;

    // Neon night edge wash: rose belt + teal top
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    col += SOBERANO_ACCENT * exp(-db / 90.0) * 0.04;
    col += TAPE_TEAL * pow(max(0.0, 1.0 - uv.y), 2.6) * 0.035;
    col += SOBERANO_ACCENT * exp(-edge / 16.0) * 0.045;

    // Magnetic tape grain + soft horizontal tracking wobble + scanlines
    col += vec3((hash12(floor(px * 0.75)) - 0.5) * 0.020);
    col += SOBERANO_HIGHLIGHT * sin(px.y * 0.72 + sin(px.x * 0.010) * 1.8) * 0.006;
    col *= 1.0 - 0.014 * step(0.5, fract(px.y / 3.0));

    // Deck bevel: top/bottom dark rails with machined hairlines and corner screws
    float topBar = 1.0 - smoothstep(20.0, 24.0, px.y);
    float botBar = 1.0 - smoothstep(20.0, 24.0, db);
    col = mix(col, col * 0.55 + vec3(0.015, 0.008, 0.012), clamp(topBar + botBar, 0.0, 1.0) * 0.28);
    col = mix(col, SOBERANO_ACCENT, (hairline(px.y - 22.0, 2.2) + hairline(db - 22.0, 2.2)) * 0.26);
    col = mix(col, SOBERANO_HIGHLIGHT, (hairline(px.y - 6.0, 1.2) + hairline(db - 6.0, 1.2)) * 0.14);

    vec2 c = vec2(min(dl, dr), min(db, dt));
    vec2 screw = c - vec2(36.0);
    col = mix(col, SOBERANO_HIGHLIGHT, hairline(length(screw) - 6.0, 2.0) * 0.24);

    // Dual segmented VU meters (left & right blocks in the lower deck, 8 cells each)
    float vuBand = step(42.0, db) * step(db, 146.0);
    float lx = dl;
    float rx = dr;
    float inLeft = step(86.0, lx) * step(lx, 358.0);
    float inRight = step(86.0, rx) * step(rx, 358.0);
    float zx = (inLeft > 0.5) ? lx : rx;
    float localX = (zx - 86.0) / 34.0;
    float colId = floor(localX);
    float segOn = step(fract(localX), 0.68) * step(42.0, db) * step(db, 146.0);
    float rowId = floor((146.0 - db) / 16.0);
    float rowOn = step(0.55, 0.5 + 0.5 * sin(colId * 1.45 + rowId * 0.32 + (px.x < res.x * 0.5 ? 0.0 : 1.3)));
    float lit = max(inLeft, inRight);
    // tone: rows 0..5 green, 6..7 amber, 8 red
    vec3 vuCol = rowId < 6.0 ? VU_GREEN : (rowId < 8.0 ? VU_AMBER : VU_RED);
    float meterMask = max(inLeft, inRight) * segOn * step(rowId, 8.0);
    col = mix(col, vuCol, clamp(meterMask * lit * rowOn * 0.34, 0.0, 0.36));
    col = mix(col, vuCol, meterMask * lit * (1.0 - rowOn) * 0.045);

    // Meter frame + scale ticks
    if (vuBand > 0.5 && (inLeft > 0.5 || inRight > 0.5)) {
        float frame = max(
            max(hairline(db - 42.0, 2.0), hairline(db - 146.0, 2.0)),
            max(hairline(lx - 86.0, 2.0) * step(db, 150.0), hairline(lx - 358.0, 2.0) * step(db, 150.0))
        ) * lit;
        col = mix(col, SOBERANO_HIGHLIGHT, frame * 0.20);
    }

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
