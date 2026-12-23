#version 300 es
// E-Ink Broadsheet — warm newsprint edition: cream stock tint, paper grain,
// desaturated editorial ink, masthead rules, six column guides and folio bars.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.18, 0.17, 0.16);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.36, 0.34, 0.30);
const vec3 NEWSPRINT = vec3(1.00, 0.975, 0.905);
const vec3 EDITORIAL_CHARCOAL = vec3(0.11, 0.10, 0.09);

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

    // Newsprint stock: warm cream tint + restrained editorial saturation
    col = mix(col, col * vec3(1.025, 0.990, 0.920) + vec3(0.022, 0.016, 0.006), 0.46);
    float luma = dot(col, vec3(0.2126, 0.7152, 0.0722));
    col = mix(col, vec3(luma), 0.16);
    col = mix(col, vec3(luma) * NEWSPRINT, 0.18);

    // Soft page curvature vignette + fibrous paper grain
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.18);
    col *= 1.0 - smoothstep(0.34, 0.98, length(cen)) * 0.095;
    col += vec3((hash12(floor(px * 0.75)) - 0.5) * 0.030);
    col *= 1.0 - 0.030 * step(0.5, fract(px.y / 4.0));

    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    float mx = res.x * 0.10;

    // Masthead: heavy top rule + double hairline under it
    float mast = hairline(px.y - 34.0, 4.0) * step(mx, px.x) * step(px.x, res.x - mx)
               + hairline(px.y - 46.0, 1.5) * step(mx, px.x) * step(px.x, res.x - mx)
               + hairline(px.y - 52.0, 1.0) * step(mx, px.x) * step(px.x, res.x - mx);
    // Folio rules at the bottom
    float folio = hairline(res.y - px.y - 34.0, 2.4) * step(mx, px.x) * step(px.x, res.x - mx)
                + hairline(res.y - px.y - 44.0, 1.2) * step(mx, px.x) * step(px.x, res.x - mx);
    col = mix(col, EDITORIAL_CHARCOAL, clamp(mast * 0.58 + folio * 0.46, 0.0, 0.72));

    // Six column guidelines between masthead and folio
    float zone = step(76.0, px.y) * step(px.y, res.y - 76.0);
    float gx = hairline(abs(mod(px.x + res.x / 12.0, res.x / 6.0) - res.x / 12.0), 1.2);
    col = mix(col, SOBERANO_HIGHLIGHT, gx * zone * 0.16);

    // Newspaper page border
    col = mix(col, EDITORIAL_CHARCOAL, hairline(edge - 14.0, 2.4) * 0.46);

    // Corner folio blocks
    vec2 c = vec2(min(dl, dr), min(db, dt));
    vec2 fp = c - vec2(40.0);
    float folioBlock = step(abs(fp.x), 14.0) * step(abs(fp.y), 6.0) * 0.42;
    col = mix(col, EDITORIAL_CHARCOAL, folioBlock);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
