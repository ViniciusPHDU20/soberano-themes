#version 300 es
// Amber VFD Rack — warm vacuum-fluorescent phosphor: amber grade, fine dot-matrix
// scanlines, segmented spectrum bargraphs on both rails and a brushed rack frame.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.98, 0.62, 0.16);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.00, 0.84, 0.52);
const vec3 VFD_AMBER = vec3(1.00, 0.58, 0.10);
const vec3 VFD_EMBER = vec3(0.42, 0.16, 0.02);

float hairline(float d, float width) {
    return 1.0 - smoothstep(width * 0.5 - 0.5, width * 0.5 + 0.5, abs(d));
}

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 uv = v_texcoord;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = uv * res;

    // Vacuum-fluorescent amber grade (keeps hot highlights luminous)
    float luma = dot(col, vec3(0.2126, 0.7152, 0.0722));
    vec3 amberGrade = vec3(luma * 1.04, luma * 0.92, luma * 0.66) + col * 0.35;
    col = mix(col, amberGrade, 0.10);

    // VFD dot-matrix scanlines (1px dark gap every 3px) + faint vertical mask
    col *= 0.98 + 0.02 * smoothstep(0.0, 0.35, abs(fract(px.y / 3.0) - 0.5));
    col *= 0.992 + 0.008 * smoothstep(0.0, 0.35, abs(fract(px.x / 3.0) - 0.5));

    // Edge vignette + phosphor glow
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    col *= 1.0 - smoothstep(0.28, 0.92, length(cen)) * 0.07;
    col += VFD_AMBER * exp(-edge / 16.0) * 0.045;

    // Dual spectrum bargraph rails (left & right 86px bands, segmented 10px columns)
    float xr = min(dl, dr);
    float colId = floor(xr / 10.0);
    float inRail = step(12.0, xr) * step(xr, 52.0);
    float colOn = step(fract(xr / 10.0), 0.60);
    float segOn = step(fract(px.y / 7.0), 0.68);
    float h = 0.10 + 0.18 * (0.5 + 0.5 * sin(colId * 1.87 + 0.4 + step(res.x * 0.5, px.x) * 1.1));
    float fromBottom = 1.0 - uv.y;
    float lit = step(fromBottom, h) * inRail * colOn * segOn;
    // peak-hold cap above each lit column
    float cap = step(abs(fromBottom - (h + 0.025)), 0.006) * inRail * colOn;
    col = mix(col, VFD_AMBER * 1.05, clamp(lit * 0.13 + cap * 0.26, 0.0, 0.30));
    col += VFD_EMBER * lit * 0.02;

    // Brushed rack frame: top/bottom 2px rails, side hairlines, corner screws
    float topRail = hairline(px.y - 6.0, 2.2) + hairline(res.y - px.y - 6.0, 2.2);
    float sideRail = hairline(dl - 4.0, 1.4) + hairline(dr - 4.0, 1.4);
    col = mix(col, SOBERANO_HIGHLIGHT, clamp(topRail * 0.22 + sideRail * 0.12, 0.0, 0.30));

    vec2 c = vec2(min(dl, dr), min(db, dt));
    vec2 screw = c - vec2(18.0);
    float screwRing = hairline(length(screw) - 5.0, 2.0) * 0.24;
    col = mix(col, SOBERANO_HIGHLIGHT, screwRing);

    // Top plate trim ticks every 64px
    if (px.y < 16.0) {
        float m = abs(mod(px.x + 32.0, 64.0) - 32.0);
        col = mix(col, VFD_EMBER, hairline(m, 2.0) * 0.22);
    }

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
