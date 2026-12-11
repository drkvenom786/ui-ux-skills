# Interaction Systems (`interaction/`) ⚡

> **Pipeline Execution Order — Step 4 of 5 (`Conditional — ONLY IF User Requests Interactions`)**:
> 1. **Prerequisites**: Complete **Step 1 (`design/website-color-combinations`)** -> **Step 2 (`design/unslop`)** -> **Step 3 (`design/motion-ui-design` + `prompts/`)** first.
> 2. **Trigger Condition**: Integrate skills from `interaction/` (or components from [`../components/`](../components/)) **ONLY when the user explicitly requests interactions or interactive effects**.
> 3. **Strict Orchestration**: All backgrounds, typography pairings, multi-image galleries (`InfiniteSpiral`), single images (`WarpText`), card selection (`Lanyard`, `Folder`, `CardSwap`, `LaserFlow`), zero audio, low natural glow, zero browser alerts, SVG icons, and mobile navigation must obey [`../ORCHESTRATION_RULES.md`](../ORCHESTRATION_RULES.md).
> 4. **Final Step**: Once interactions are integrated and styled to the Step 1 palette, finish with **Step 5 SEO (`design/agentic-seo` + `design/web-quality-seo`)** last.

---

## Available Interactive Effect Skills (23 Standalone + React Engines)

Every directory contains:
- `SKILL.md` — Technical documentation, props API, physics/shader equations, and setup guide
- `assets/*.jsx` — React / Next.js component (`'use client'`)
- `assets/*.css` — Scoped stylesheet with CSS tokens
- `assets/*.js` — Standalone Vanilla JS UMD module

| Skill | Category | Primary Use Case |
|:---|:---|:---|
| [`antigravity-interactive-effect`](antigravity-interactive-effect/) | Particles | Instanced magnetic particle rings (explicit request only, low opacity) |
| [`ballpit-interactive-effect`](ballpit-interactive-effect/) | 3D Physics | Interactive 3D PBR spheres with spatial-hash collisions |
| [`card-swap-interactive-effect`](card-swap-interactive-effect/) | 3D Cards | Right-flank draggable card showcase deck (5+ cards) |
| [`dock-interactive-effect`](dock-interactive-effect/) | Desktop Dock | Responsive magnification application dock (desktop launchers only — NEVER mobile bottom nav) |
| [`dodge-field-interactive-effect`](dodge-field-interactive-effect/) | Micro-Interaction | Evasive cursor-repelled button mechanics |
| [`dotfield-interactive-effect`](dotfield-interactive-effect/) | Backgrounds | WebGL2 lens-warped dot grid (pair hero title with `ParticleText`) |
| [`elastic-mesh-interactive-effect`](elastic-mesh-interactive-effect/) | 3D Typography | Inflated deformable SDF typography and shapes |
| [`falling-text-interactive-effect`](falling-text-interactive-effect/) | Physics Text | Matter.js rigid-body interactive falling words |
| [`folder-interactive-effect`](folder-interactive-effect/) | Containers | Interactive 3D frosted-glass folder stacks (3–4 items) |
| [`glitch-text-interactive-effect`](glitch-text-interactive-effect/) | Typography | Multi-mode RGB tearing & scanline glitch display |
| [`glow-cursor-interactive-effect`](glow-cursor-interactive-effect/) | Cursors | Navier-Stokes fluid trail & soft bloom cursor |
| [`gooey-nav-interactive-effect`](gooey-nav-interactive-effect/) | Navigation | WebGL2 SDF metaball liquid pill navigation |
| [`infinite-spiral-interactive-effect`](infinite-spiral-interactive-effect/) | 3D Galleries | Unboxed multi-section continuous right-flank image helix |
| [`lanyard-interactive-effect`](lanyard-interactive-effect/) | 3D Physics | Three.js Verlet cloth-strap hanging single feature card |
| [`laser-flow-interactive-effect`](laser-flow-interactive-effect/) | Lighting | Theme-matched scroll-triggered volumetric beam (final section) |
| [`liquid-ether-interactive-effect`](liquid-ether-interactive-effect/) | Backgrounds | Navier-Stokes fluid dynamics backdrop (pair hero title with `WarpText`) |
| [`particle-text-interactive-effect`](particle-text-interactive-effect/) | Typography | Sampled kinetic particle hero headings |
| [`pill-nav-interactive-effect`](pill-nav-interactive-effect/) | Navigation | Ink-fill floating pill navigation bar |
| [`sling-button-interactive-effect`](sling-button-interactive-effect/) | Micro-Interaction | Slingshot catenary pull-to-send button physics |
| [`specular-border-interactive-effect`](specular-border-interactive-effect/) | Surfaces | Cursor-tracked rounded perimeter specular border lighting |
| [`splash-cursor-interactive-effect`](splash-cursor-interactive-effect/) | Cursors | Fluid ink dynamics with soft organic click splashes |
| [`staggered-menu-interactive-effect`](staggered-menu-interactive-effect/) | Mobile Navigation | **Mandatory mobile nav (`max-width: 768px`)** — top-corner slide-over GSAP staggered drawer (never bottom nav/dock) |
| [`warp-text-interactive-effect`](warp-text-interactive-effect/) | Typography / Images | Optical liquid refraction for headlines, subheadings (`clickWaveOnly`), multi-line copy, and single images |
