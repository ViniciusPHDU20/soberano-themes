#version 300 es
// Cyanotype CAD Pro — engineering cyanotype sheet: prussian blue toning, full
// drafting grid, double sheet frame, dimension ticks and a CAD title block.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.56, 0.82, 1.00);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.88, 0.96, 1.00);
const vec3 CYANOTYPE_BLUE = vec3(0.06, 0.22, 0.46);
const vec3 CYAN_LINE = vec3(0.52, 0.80, 1.00);

float hairline(float d, float width) {
    return 1.0 - smoothstep(width * 0.5 - 0.5, width * 0.5 + 0.5, abs(d));
}

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 uv = v_texcoord;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = uv * res;

    // Prussian blue cyanotype toning + blueprint vignette
    col = mix(col, col * vec3(0.915, 0.975, 1.045) + vec3(0.004, 0.012, 0.028), 0.18);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    col *= 1.0 - smoothstep(0.30, 0.96, length(cen)) * 0.07;

    // Fine drafting grid every 64px + major grid every 256px
    float gxMinor = hairline(mod(px.x + 32.0, 64.0) - 32.0, 1.4);
    float gyMinor = hairline(mod(px.y + 32.0, 64.0) - 32.0, 1.4);
    float gxMajor = hairline(mod(px.x + 128.0, 256.0) - 128.0, 2.2);
    float gyMajor = hairline(mod(px.y + 128.0, 256.0) - 128.0, 2.2);
    float minor = max(gxMinor, gyMinor);
    float major = max(gxMajor, gyMajor);
    col = mix(col, CYAN_LINE, clamp(minor * 0.05 + major * 0.09, 0.0, 0.16));

    // Soft blueprint paper grain
    col *= 1.0 - 0.010 * step(0.5, fract(px.y / 4.0));

    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));

    // Double drafting-sheet frame (4px + 1.5px) and corner registration crosses
    col = mix(col, SOBERANO_HIGHLIGHT, hairline(edge - 10.0, 4.0) * 0.28);
    col = mix(col, SOBERANO_ACCENT, hairline(edge - 21.0, 1.6) * 0.19);

    vec2 c = vec2(min(dl, dr), min(db, dt));
    vec2 regP = c - vec2(56.0);
    float regCross = max(hairline(regP.x, 2.2) * step(abs(regP.y), 14.0),
                         hairline(regP.y, 2.2) * step(abs(regP.x), 14.0));
    col = mix(col, SOBERANO_HIGHLIGHT, regCross * 0.26);

    // Dimension ticks along top/bottom sheet edges every 128px
    if (min(db, dt) >= 22.0 && min(db, dt) <= 38.0) {
        float m = abs(mod(px.x + 64.0, 128.0) - 64.0);
        col = mix(col, SOBERANO_ACCENT, hairline(m, 2.0) * 0.19);
    }

    // CAD title block in the lower-right corner (160x72px)
    vec2 tb = vec2(res.x - px.x, res.y - px.y);
    vec2 blockP = tb - vec2(36.0, 36.0);
    float inBlock = step(0.0, blockP.x) * step(blockP.x, 160.0) * step(0.0, blockP.y) * step(blockP.y, 72.0);
    col = mix(col, CYANOTYPE_BLUE, inBlock * 0.14);
    float blockBorder = inBlock * max(
        max(hairline(blockP.x, 3.2), hairline(blockP.x - 160.0, 3.2)),
        max(hairline(blockP.y, 3.2), hairline(blockP.y - 72.0, 3.2))
    );
    col = mix(col, SOBERANO_HIGHLIGHT, blockBorder * 0.32);
    if (inBlock > 0.5) {
        float rows = hairline(blockP.y - 24.0, 2.0) + hairline(blockP.y - 48.0, 2.0);
        float cols = hairline(blockP.x - 62.0, 2.0) + hairline(blockP.x - 112.0, 2.0);
        float data = 0.0;
        float cellRow = floor(blockP.y / 24.0);
        float seg = step(0.35, fract((blockP.x + cellRow * 27.0) / 38.0));
        if (blockP.x > 8.0 && blockP.x < 154.0 && blockP.y > 4.0) {
            data = seg * step(abs(mod(blockP.y, 24.0) - 12.0), 3.0);
        }
        col = mix(col, SOBERANO_ACCENT, clamp(rows * 0.20 + cols * 0.18 + data * 0.16, 0.0, 0.32));
    }

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
