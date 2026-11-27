# Smoothie Slider — Motion Design Studio Prompt (free tier, harvested from public get-prompt endpoint)

> Build spec captured from Motion Design free prompt `smoothie-slider`. Use as a prompt-preset template for product-landing micro-interaction sites.

## Prompt (verbatim)

Build a single-file HTML product landing called **Blendy** — a premium smoothie bottle configurator.

### Layout
- Full viewport dark canvas `#101010`, product stage centered.
- Left: giant display title "BLENDY" (font: Archivo Black, clamp(4rem, 12vw, 11rem)), flavour word swaps with vertical wipe.
- Center: bottle render (CSS 3D bottle or image), flavour colour driven.
- Right/bottom: 4 flavour pills — Mango, Berry, Matcha, Cocoloco — active pill expands (width 220px) showing kcal + price.
- Bottom marquee strip: "100% ORGANIC — NO ADDED SUGAR —" repeating, 20s linear infinite.

### Interactions
- Flavour switch: 970ms full-viewport colour wipe (clip-path circle from click point, cubic-bezier(0.83, 0, 0.17, 1)) then bottle + accent colours crossfade.
- Bottle idle: slow float (translateY ±10px, 4s ease-in-out infinite) + pointer-parallax tilt (max 6deg, lerp 0.08).
- Scroll: bottle scales 0.9→1.15 and ingredients orbit it.
- Mobile: swipe left/right on stage switches flavours; wipe becomes vertical.

### Pixel table
| Token | Value |
|---|---|
| bg | #101010 |
| Mango accent | #FFB347 |
| Berry accent | #E1528D |
| Matcha accent | #9DC209 |
| Coco accent | #F4F1EA |
| text | #F5F2EB |
| wipe curve | cubic-bezier(0.83,0,0.17,1) / 970ms |
| pill radius | 999px |

### Acceptance
- No layout shift on flavour change.
- Works keyboard-only (arrow keys switch flavours).
- 60fps; reduced-motion disables float/wipe.
