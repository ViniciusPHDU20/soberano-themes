#version 300 es
// Yamanote Shinjuku — white station enamel: clean cool grade, glazed tile
// joints, station ceiling light wash, JR green rails with station pips and a
// rounded enamel frame.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.28, 0.72, 0.40);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.92, 0.97, 1.00);
const vec3 ENAMEL = vec3(0.985, 0.990, 0.995);
const vec3 JR_GREEN = vec3(0.22, 0.70, 0.34);
const vec3 TILE_GROUT = vec3(0.42, 0.48, 0.54);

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

    // Clean station enamel grade + bright cool balance
    col = mix(col, col * vec3(0.988, 1.001, 1.012) + vec3(0.004, 0.006, 0.008), 0.22);
    col = mix(col, vec3(dot(col, vec3(0.2126, 0.7152, 0.0722))), 0.03);
    col = clamp(((col - 0.5) * 1.02) + 0.5, 0.0, 1.0);

    // Station ceiling light wash from the top + gentle tunnel vignette
    col += SOBERANO_HIGHLIGHT * pow(max(0.0, 1.0 - uv.y), 2.6) * 0.03;
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.18);
    col *= 1.0 - smoothstep(0.36, 0.98, length(cen)) * 0.045;

    // White glazed tile grid (144px tiles, 2px muted grout) + glossy micro grain
    float tx = hairline(mod(px.x + 72.0, 144.0) - 72.0, 2.4);
    float ty = hairline(mod(px.y + 72.0, 144.0) - 72.0, 2.4);
    col = mix(col, TILE_GROUT, max(tx, ty) * 0.065);
    // subtle tile highlight just below each horizontal joint
    col += ENAMEL * hairline(mod(px.y + 72.0, 144.0) - 76.0, 2.0) * 0.025;
    col += vec3((hash12(floor(px * 0.5)) - 0.5) * 0.012);

    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));

    // JR green line rails: heavy top belt + bottom hairline
    float topBelt = hairline(px.y - 56.0, 7.0) + hairline(px.y - 66.0, 2.2);
    float botLine = hairline(res.y - px.y - 12.0, 3.0);
    col = mix(col, JR_GREEN, clamp(topBelt * 0.34 + botLine * 0.27, 0.0, 0.40));

    // Station pips along the bottom rail (every 192px): white disc + green ring
    float pipX = abs(mod(px.x + 96.0, 192.0) - 96.0);
    float pipY = (res.y - px.y) - 12.0;
    float pipD = length(vec2(pipX, pipY));
    float pipRing = hairline(pipD - 13.0, 3.2) * 0.36;
    float pipFill = (1.0 - smoothstep(8.0, 10.5, pipD)) * 0.32;
    col = mix(col, JR_GREEN, pipRing);
    col = mix(col, ENAMEL, pipFill);

    // Rounded enamel frame (corner arcs radius 52px) + inner hairline
    vec2 c = vec2(min(dl, dr), min(db, dt));
    float arc = hairline(length(c) - 52.0, 3.0) * step(c.x, 54.0) * step(c.y, 54.0);
    col = mix(col, JR_GREEN, arc * 0.23);
    col = mix(col, TILE_GROUT, hairline(edge - 10.0, 1.6) * 0.12);

    // Side platform number plates (small enamel squares)
    vec2 plateL = vec2(px.x - 42.0, px.y - res.y * 0.5);
    vec2 plateR = vec2((res.x - 42.0) - px.x, px.y - res.y * 0.5);
    float plate = (step(abs(plateL.x), 14.0) * step(abs(plateL.y), 34.0)
                 + step(abs(plateR.x), 14.0) * step(abs(plateR.y), 34.0));
    col = mix(col, JR_GREEN, plate * 0.07);
    col = mix(col, JR_GREEN, plate * (hairline(abs(plateL.x) - 14.0, 2.4) + hairline(abs(plateL.y) - 34.0, 2.4)) * 0.20);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
