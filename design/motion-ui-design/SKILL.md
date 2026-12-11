# Motion UI Design — Scroll-Driven Choreography & Purposeful Motion Websites

Skill for designing and building award-winning motion websites focused on **scroll-driven choreography**, editorial reveals, smooth scroll physics, and purposeful product storytelling.

## Pipeline Execution Order — Step 3 of 5 (`After Color & Unslop`)
1. **Prerequisites**:
   - **Step 1 (`website-color-combinations`)**: Lock the 60-30-10 color tokens and high-contrast values first.
   - **Step 2 (`unslop`)**: Establish the 5-line Product Direction, 4px grid, and zero-slop craft rules second.
2. **This Step (`motion-ui-design` + `prompts/`)**: Build the layout and **scroll-focused motion choreography** (pinned sections, scrub timelines, parallax depth, horizontal scroll galleries, staggered reveals) using the Design DNA and curated scene specs in `prompts/` tailored to your Step 1 palette and Step 2 direction.
   - **STRICT RULE — Focus on Scroll Effects, NOT Random Hero 3D Shapes**: Never drop meaningless 3D spheres, distorted blobs, floating toruses, or decorative WebGL shapes into the hero/header when they have no real domain purpose. Use authentic product visuals, sharp typography, and scroll-linked motion instead.
3. **Next Steps**:
   - **Step 4 (Conditional)**: ONLY if the user explicitly asks for interactions, integrate interactive components from `interaction/` (`<skill-name>-interactive-effect`) or `components/` (`interactive-components`). Otherwise skip Step 4.
   - **Step 5 (Final)**: Always finish with SEO (`agentic-seo` + `web-quality-seo`).

## When to use
Any request for: motion website, scroll storytelling site, interactive landing page, awwwards-style site, animated portfolio, SaaS landing with scroll choreography.

## Core stack (default)
- React + Vite + Tailwind CSS
- GSAP + ScrollTrigger for scroll choreography (pins, scrubs, parallax, horizontal galleries)
- Lenis (`lenis/react`) for butter-smooth scroll physics
- Framer Motion (`motion/react`) for DOM entrance & layout animation
- Optional (ONLY when domain-authentic / requested): `@react-three/fiber` + `@react-three/drei` + `three` (e.g., actual 3D product renders)

## Design DNA (Scroll-First Craft)
1. **Palette & Direction First**: Respect the Step 1 `website-color-combinations` palette (light OR dark mode as appropriate) and Step 2 `unslop` Product Direction — never default blindly to black + neon glow.
2. **Meaningful Hero Focal Point (NO Pointless 3D Spheres/Blobs)**: Anchor the hero with a real product visual, live preview, crisp editorial headline, or subtle scroll-linked typography/frame depth. **NEVER** insert meaningless decorative 3D spheres, distorted blobs, wireframe balls, or random geometric meshes in the header.
3. **Scroll Choreography (Core Priority)**: Pinned story sections, scrubbed progress reveals, horizontal scroll showcases (`ScrollTrigger` pin + horizontal track), multi-speed parallax layers (`0.2x / 0.5x / 1x`), sticky reveals, and scale/opacity transitions driven smoothly by scroll position.
4. **Text reveal on load & scroll**: Split-char or split-line stagger, 60–90ms per item, `translateY 100% -> 0` with clip-path or `overflow: hidden`, expo-out easing.
5. **Scroll-linked transforms**: Continuous scroll progress bars, sticky visual transitions, image scale-on-scroll frames, and staggered card/section entrances.
6. **Marquee strips**: Infinite text/logos marquee synced cleanly with scroll velocity or smooth 20–40s loop.
7. **Quiet, disciplined surfaces**: Clean borders and subtle elevation tokens from Step 1/Step 2 — no generic glowing slop.
8. **Optional subtle texture**: Clean paper grain or minimal architectural grid (`pointer-events-none`) when appropriate to the product's world.
9. **Crisp micro-interactions**: Hover lifts (`-translate-y-1`), clean border highlights, link underline slides, and chevron/icon transitions.
10. **Smooth performance**: 60fps compositor-only properties (`transform`, `opacity`, `clip-path`).

## Section recipes (Scroll-First Structures)
**Hero**: Clean full-screen or editorial split layout driven by typography + real domain visual/product preview + scroll-linked parallax/scale on exit; H1 split-line reveal; sub copy fade-up; clear primary/secondary CTA; clean animated scroll cue. *(No arbitrary 3D spheres or blobs in the background.)*
**Social proof**: 'Trusted by' + smooth velocity marquee or static monochrome logo bar.
**Features**: Staggered bento grid or asymmetric split list with scroll-triggered entrances and crisp hover states.
**Showcase**: Pinned horizontal scroll gallery (`ScrollTrigger` pin + horizontal scrub) or sticky two-column feature walkthrough where media transforms as sections scroll past.
**Testimonials**: Opposite-direction scroll marquee rows or editorial quote columns with subtle scroll parallax.
**Pricing**: Clean 3-tier comparison with calm emphasis on the recommended tier and smooth monthly/yearly toggle.
**FAQ**: Height-animated accordion with crisp SVG plus-to-minus rotation.
**Footer**: Architectural footer with large brand wordmark reveal on scroll, clean columns, and zero bloat.

## Signature scroll & motion library
- **Scroll-Linked Parallax**: `gsap.to(..., { scrollTrigger: { scrub: true } })` or Framer `useScroll` + `useTransform` on layered images, frames, and editorial copy.
- **Pinned Horizontal Showcase**: Pin container on vertical scroll and smoothly translate track along X with snap points.
- **Sticky Narrative Transition**: Pinned left/right viewport media that morphs/updates seamlessly across scrolling story beats.
- **Scroll Progress Track**: `useScroll` + `scaleX` reading progress indicator.
- **SplitText Char/Line Reveal**: Staggered clip-path reveal on load (hero) and `once: true` viewport intersection (sections).
- **Count-up Stats on Viewport Enter**: Animated numerical counters triggered cleanly on scroll.
- **Magnetic Buttons / Smooth Micro-Lift**: Tactile cursor response (`0.2–0.3` strength) and hairline underline slides without jarring jumps.
- **Page / View Transitions**: `AnimatePresence` or View Transitions API fade+slide (`0.35s–0.4s`).

## Domain-Authentic 3D Rule (ONLY If Relevant to the Product)
- Do **NOT** generate floating 3D spheres, torus knots, cubes, or metaballs in headers/heroes for websites whose domain has nothing to do with abstract 3D geometry.
- Only use `react-three/fiber` / `three` if:
  1. The user explicitly asked for a 3D scene/product viewer, OR
  2. The scene depicts an actual product/subject from the prompt preset (e.g. a real packaged product wrapper in `prompts/protein-bars.md`), animated cleanly by scroll/drag rather than idle decorative spinning.
- When used: enforce `dpr [1, 1.75]`, scroll-linked `useScroll` progression, `Suspense` fallback, and GPU disposal on unmount.

## Copy tone
Short, confident, domain-authentic copy tailored to the Step 2 Product Direction. Never use placeholder template clichés or developer jargon. Keep hero headlines punchy and clear.

## Quality checklist before delivering
[ ] Zero meaningless 3D spheres, blobs, or decorative shapes in hero/header
[ ] Core focus is scroll-driven effects (parallax, pinned showcase, scrub reveals, sticky storytelling, smooth scroll)
[ ] Hero animates in < 1.2s after load with zero layout shift (CLS < 0.05)
[ ] Every section has intentional scroll-triggered choreography (no noisy jitter)
[ ] Palette and spacing match Step 1 (`website-color-combinations`) & Step 2 (`unslop`)
[ ] Reduced-motion respected (`prefers-reduced-motion` disables scrub/heavy motion)
[ ] 60fps: `transform` and `opacity` only, minimal `will-change`
[ ] Mobile: pinned sections adapt gracefully into clean vertical scroll choreography without horizontal overflow

## Prompt Presets (Motion Design — free public prompts, ready to paste into any AI)

Each file below is a full build spec (~20–80KB) captured from Motion Design's public `get-prompt` endpoint. Paste the contents into your AI alongside this skill to generate that exact site.

| Prompt | File | Category | Size | What it builds |
|---|---|---|---|---|
| Smoothie Slider | `prompts/smoothie-slider.md` | Product Slider | ~20KB | Blendy 4-flavour slider, pixel-exact tables, 970ms wipe curve, swipe + mobile |
| MindAI | `prompts/mind-ai.md` | AI SaaS | ~37KB | Questrial font, rem-unit scaling system, 7-pin anchor frame, masked video figure, WAAPI entrance timeline |
| Tidewell | `prompts/coastal-cards.md` | Scroll Story / Coastal | ~22KB | Pixel-icon hero build, paper-plane flight, fan→scatter→pile→wheel cards, sky panel, camera zoom-to-lens, sideways manifesto |
| Stride | `prompts/protein-bars.md` | 3D Product / E-commerce | ~38KB | Real-time 3D bar wrapper (Three.js R0.160), puffed-pillow geometry, drag arc with raycast, colour-circle reveal, traveller bar flips & lands on shop card |

**Usage:** `cat prompts/<name>.md` then paste into your AI with: "Use the Motion UI Design skill stack + this prompt preset to build the site."

## How to install this skill into another AI

1. Copy the whole `motion-ui-design/` folder (SKILL.md + prompts/ + any code snippets) into the target AI's skills directory.
2. Enable it in that AI's Skills screen.
3. Now that AI can design and build professional-grade interactive 3D sites using the same rules, stack, and prompt presets.
