#version 300 es
// Ruled Looseleaf — cream notebook page: warm paper stock, blue ruled lines every
// 46px, red margin rule, three punched binder holes, soft page vignette and grain.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.24, 0.48, 0.78);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.76, 0.88, 0.98);
const vec3 PAPER_CREAM = vec3(1.00, 0.985, 0.930);
const vec3 RULED_BLUE = vec3(0.28, 0.50, 0.78);
const vec3 MARGIN_RED = vec3(0.82, 0.24, 0.20);
const vec3 PUNCH_SHADOW = vec3(0.16, 0.14, 0.12);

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

    // Cream notebook stock + gently lifted whites
    col = mix(col, col * vec3(1.025, 0.995, 0.935) + vec3(0.020, 0.016, 0.006), 0.46);
    col = mix(col, col * vec3(0.985, 0.980, 0.955) + vec3(0.020, 0.018, 0.012), 0.22);

    // Page vignette + paper grain + faint horizontal laid texture
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.18);
    col *= 1.0 - smoothstep(0.36, 0.98, length(cen)) * 0.085;
    col += vec3((hash12(floor(px * 0.75)) - 0.5) * 0.028);
    col *= 1.0 - 0.025 * step(0.5, fract(px.y / 4.0));

    // Ruled horizontal lines every 46px (2px, legible blue ink)
    float ruleY = abs(mod(px.y + 23.0, 46.0) - 23.0);
    float rule = hairline(ruleY, 2.0) * step(28.0, px.y) * step(px.y, res.y - 24.0);
    col = mix(col, RULED_BLUE, rule * 0.21);

    // Red margin rule at 112px from the left + header rule near the top
    float margin = hairline(px.x - 112.0, 2.6) * step(24.0, px.y) * step(px.y, res.y - 24.0);
    float header = hairline(px.y - 30.0, 2.4) * step(112.0, px.x) * step(px.x, res.x - 40.0);
    col = mix(col, MARGIN_RED, clamp(margin * 0.34 + header * 0.28, 0.0, 0.50));

    // Three punched binder holes in the left margin
    float holeY = min(abs(px.y - res.y * 0.25), min(abs(px.y - res.y * 0.50), abs(px.y - res.y * 0.75)));
    float holeD = length(vec2(px.x - 50.0, holeY));
    float holeRing = hairline(holeD - 13.0, 2.6) * 0.42;
    float holeFill = (1.0 - smoothstep(9.0, 12.0, holeD)) * 0.42;
    col = mix(col, PUNCH_SHADOW, clamp(holeFill + holeRing * 0.35, 0.0, 0.62));

    // Soft page frame + corner fold shadow
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    col = mix(col, RULED_BLUE, hairline(edge - 12.0, 2.2) * 0.26);

    vec2 c = vec2(min(dl, dr), min(db, dt));
    float fold = 1.0 - smoothstep(64.0, 70.0, c.x + c.y);
    col = mix(col, col * 0.86 + vec3(0.020, 0.018, 0.012), fold * 0.55);
    col = mix(col, RULED_BLUE, hairline(c.x + c.y - 70.0, 2.2) * step(c.x, 76.0) * step(c.y, 76.0) * 0.38);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
