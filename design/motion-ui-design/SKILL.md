# Motion UI Design — Build Award-Winning Interactive 3D Websites

Skill for designing and building award-winning interactive 3D websites, threeui.com,
21st.dev, and interactive UI Pro templates (Arclight, 3D Portfolio, etc.).

## Pipeline Execution Order — Step 3 of 5 (`After Color & Unslop`)
1. **Prerequisites**:
   - **Step 1 (`website-color-combinations`)**: Lock the 60-30-10 color tokens and high-contrast values first.
   - **Step 2 (`unslop`)**: Establish the 5-line Product Direction, 4px grid, and zero-slop craft rules second.
2. **This Step (`motion-ui-design` + `prompts/`)**: Apply the Design DNA, section recipes, and curated scene specs from `prompts/` tailored to your Step 1 palette and Step 2 direction.
3. **Next Steps**:
   - **Step 4 (Conditional)**: ONLY if the user explicitly asks for interactions, integrate interactive components from `interaction/` (`<skill-name>-interactive-effect`) or `components/` (`interactive-components`). Otherwise skip Step 4.
   - **Step 5 (Final)**: Always finish with SEO (`agentic-seo` + `web-quality-seo`).

## When to use
Any request for: 3D website, motion site, interactive landing page, awwwards-style site,
animated portfolio, SaaS landing with hero motion, WebGL/Three.js scenes.

## Core stack (default)
- React + Vite + Tailwind CSS
- Framer Motion (motion/react) for DOM animation
- @react-three/fiber + @react-three/drei + three for 3D/WebGL
- GSAP + ScrollTrigger for scroll choreography
- Lenis (lenis/react) for smooth scrolling
- Optional: OGL for lightweight shaders, interactive component libraries via CLI (`npx shadcn@latest add "#>-<variant>-<lang>-<type>"`)

## Design DNA (distilled from the 4 reference sites)
1. **Dark-first**: near-black bg (#050508–#0a0a12), subtle grid/aurora backdrops.
2. **One 3D hero moment**: a single WebGL object (floating geometric shape, particle field,
   gradient blob, distorted sphere, shader plane) — never multiple competing 3D scenes.
3. **Text reveal on load**: split-char or split-line stagger, 60–90ms per item,
   translateY 100% → 0 with clip-path or overflow hidden, expo-out easing.
4. **Magnetic buttons**: cursor-follow translation (0.2–0.35 strength), spring back on leave.
5. **Scroll choreography**: pinned sections, horizontal scroll galleries,
   parallax layers at different speeds (0.2x / 0.5x / 1x), fade+scale on enter.
6. **Marquee strips**: infinite text/logos marquee, 20–40s loop, slight -3° rotation.
7. **Glass UI**: cards = bg-white/5, border-white/10, backdrop-blur-xl, rounded-2xl.
8. **Noise/grain overlay**: SVG turbulence or PNG, opacity 0.04–0.08, pointer-events-none.
9. **Micro-interactions everywhere**: hover lifts (-translate-y-1 + shadow-glow),
   border-glow on hover, link underline slides, icon rotations.
10. **Custom cursor**: dot + trailing ring, scales up over interactive elements.

## Section recipes (copy these structures)
**Hero**: full-screen; 3D canvas absolute behind; h1 split-char reveal; sub copy fade-up; dual CTA (solid white pill + ghost outline); scroll indicator with animated line; badge pill top ('New: v2.0' style).
**Social proof**: 'Trusted by' + logo marquee or static grayscale row.
**Features**: bento grid (2 large + 4 small), each card glass, hover: border glow + icon spin.
**Showcase**: pinned horizontal scroll section, cards 60vw wide, snap.
**Testimonials**: auto-scroll marquee rows (opposite directions) or 3-col masonry with quotes.
**Pricing**: 3 tiers, middle highlighted (gradient border + 'Most popular' pill), toggle monthly/yearly.
**FAQ**: accordion with plus-to-minus rotate, height animate.
**Footer**: giant brand text (10-14vw) with hover letter wave, columns above, 'Built with' note.

## Signature effects library
- SplitText char/line reveal (framer-motion staggerChildren)
- Magnetic wrapper: onMouseMove -> translate toward cursor * 0.3, spring on leave
- Scroll progress bar (framer useScroll + scaleX)
- Count-up stats on viewport enter (useInView + animate)
- Tilt cards: rotateX/Y from pointer position, max 8deg, perspective 1000
- Gradient aurora bg: 2-3 blurred radial gradients animating position slowly
- Text gradient headings: bg-clip-text with animated bg-position
- Shimmer button: pseudo-element gradient sweeping on hover
- Parallax: useScroll + useTransform(y: [0, 500] -> [0, -150])
- Page transitions: AnimatePresence, fade+slide, 0.4s

## 3D scene recipes (react-three/fiber)
- **Floating geometry**: Float(wrap) + distorted sphere/torus with MeshDistortMaterial, env preset 'city', slow rotate.
- **Particle field**: 2-5k points, additive blending, slow drift + mouse parallax (rotate group toward pointer, lerp 0.05).
- **Gradient blob**: shader plane or Sphere with fresnel fragment shader, colors from brand palette.
- **Scroll-linked 3D**: useScroll progress -> group.rotation / camera position via useFrame.
- **Hero text-in-3D**: drei Text3D or DOM text layered over canvas with mix-blend.
- Performance: dpr [1, 1.75], frameloop 'always' only when visible, Suspense + preload, dispose unused.

## Copy tone
Short, confident, verb-led. 'Ship interfaces that feel alive.' / 'Not another template.' /
'Zero config. Full control.' Stats with + and K (12K+ devs). Keep hero under 12 words.

## Quality checklist before delivering
[ ] Hero animates in < 1.2s after load, no layout shift
[ ] Every section has a scroll-triggered entrance (viewport once)
[ ] At least: 1 magnetic element, 1 marquee, 1 parallax, 1 tilt/glow card
[ ] Custom cursor (desktop only, hidden on touch)
[ ] Reduced-motion respected (prefers-reduced-motion -> disable heavy anims)
[ ] 60fps: transform/opacity only animations, will-change sparingly
[ ] Mobile: 3D simplified or static poster, stagger reduced, no custom cursor
[ ] Lighthouse-usable: no render-blocking 3D above fold without Suspense fallback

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
