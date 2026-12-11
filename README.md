# UI/UX Design & Interactive Systems ⚡🎨

A comprehensive, production-ready repository of **elite design pipelines**, **modular UI component libraries**, and **high-performance interactive components** for modern web applications.

The repository is structured into three specialized domains:
- [**`design/`**](#-design-systems-design): Strict design pipelines, architectural quality gates, color systems, motion UI blueprints, and technical SEO standards.
- [**`interaction/`**](#-interaction-systems-interaction): Curated, physics-driven interactive UI/UX components (React/Next.js + Standalone Vanilla JS).
- [**`components/`**](#-ui-component-library-221-components-components): Complete modular library of **221 components** across Animations, Backgrounds, Components, Micro, and TextAnimations in JSX, Tailwind, and TypeScript.

> **[Master Interaction & UI/UX Orchestration Rules](ORCHESTRATION_RULES.md)**: Defines the **Mandatory 5-Phase Execution Pipeline** plus strict technical rules for typography-background pairings, light mode contrast, multi-image galleries, single-image water refraction, card architecture, zero margin spacing, low glow levels, custom toasts, strict SVG icons, mobile navigation (`StaggeredMenu` — never bottom navigation), and SEO dominance.

---

## 🧭 Mandatory 5-Phase Execution Pipeline

Always use these skills in the exact order below when creating or upgrading any website or web application:

| Phase | Stage | Skill / Directory | Execution Rule |
|:---:|:---|:---|:---|
| **1** | **Color Combination** | [`website-color-combinations`](design/website-color-combinations/) | **Start here first.** Pick a harmonious 60-30-10 palette, define semantic CSS tokens, and verify WCAG 2.1 contrast ratios before writing layout code. |
| **2** | **Anti-Slop Craft** | [`unslop`](design/unslop/) | **Run second.** Define the 5-line Product Direction, enforce the 4px spacing grid, strip AI slop (generic glows, emoji clutter, purple gradients), and polish chrome. |
| **3** | **Motion UI & Prompts** | [`motion-ui-design`](design/motion-ui-design/) | **Run third.** Focus primarily on **scroll-driven effects** (parallax, pinned showcases, scrub reveals, sticky storytelling) using the Motion UI stack and [`prompts/`](design/motion-ui-design/prompts/) — never add meaningless 3D spheres or decorative blobs to the header. |
| **4** | **Interactions *(Conditional)*** | [`interaction/`](interaction/) or [`components/`](components/) | **Run ONLY if the user asks for interactions.** Choose physics/WebGL effects from `interaction/` or modular widgets from `components/`, following all placement rules in [`ORCHESTRATION_RULES.md`](ORCHESTRATION_RULES.md). |
| **5** | **SEO *(Final Step)*** | [`agentic-seo`](design/agentic-seo/) + [`web-quality-seo`](design/web-quality-seo/) | **Always run last.** After visual craft, motion, and interactions are complete, embed the 500+ keywords matrix, meta/social tags, Schema.org JSON-LD, `sitemap.xml`, `robots.txt`, and CWV/AEO checks. |

---

## 🎨 Design Systems (`design/`)

Strict protocols that override average AI generation defaults with real spatial hierarchy, editorial typography, tight palettes, and surgical visual redesigns.

| Skill | Focus | Description |
|:---|:---|:---|
| [**`awwwards-hero`**](design/awwwards-hero/) | Frontend | Hero section pipeline for award-winning heroes: viewport-scale type, single focal point, extreme whitespace. |
| [**`awwwards-motion`**](design/awwwards-motion/) | Animations | Motion choreography, scroll reveals, kinetic typography, and fluid micro-interactions. |
| [**`awwwards-sections`**](design/awwwards-sections/) | Frontend | Below-the-fold sections pipeline: bento grids, pricing cards, feature showcases, and footers with zero slop. |
| [**`brandkit-gen`**](design/brandkit-gen/) | Identity | Studio-grade brand boards, logo concepts, and brand guidelines decks with 8-phase quality gates. |
| [**`imagegen-frontend`**](design/imagegen-frontend/) | Art Direction | Frontend image direction for generating implementation-friendly website section reference visuals. |
| [**`motion-ui-design`**](design/motion-ui-design/) | Scroll & Motion | Blueprint for scroll-driven websites (GSAP ScrollTrigger, Lenis, Framer Motion) with curated scene recipes and prompt presets — zero random hero 3D shapes. |
| [**`pixel-perfect`**](design/pixel-perfect/) | Image-to-Code | Exact design replica pipeline across 7 layers (grid, type, color, spacing, components, atmosphere, interaction). |
| [**`visual-redesign`**](design/visual-redesign/) | Redesign | Surgical aesthetic upgrade for existing React code without breaking functional business logic or state. |
| [**`website-color-combinations`**](design/website-color-combinations/) | Color Systems | 45 battle-tested palettes across 9 styles, WCAG 4.5:1 / 3:1 contrast auditing, 60-30-10 distribution, and tokens. |
| [**`agentic-seo`**](design/agentic-seo/) | Search & Rank #1 | SEO audit engine with 89 scripts, 16 sub-skills, 10 specialist agents, 500+ keyword topical clusters, schema validation, and ranking plans. |
| [**`web-quality-seo`**](design/web-quality-seo/) | Technical SEO | Lighthouse SEO, Core Web Vitals, crawlability, robots.txt, XML sitemaps, structured data, and AI crawler controls. |
| [**`unslop`**](design/unslop/) | Anti-Slop & Polish | Redline review pipeline that eliminates AI slop (purple glows, generic blobs, emoji labels) and crafts intentional, product-driven character across 9 passes. |

---

## ⚡ Interaction Systems (`interaction/`)

A curated collection of **23 high-performance interactive UI/UX components and visual effects** with dedicated standalone zero-dependency engines.

Every interaction skill includes:
1. **`SKILL.md`**: Mathematical formulations, props API table, and integration guides.
2. **React Component (`assets/*.jsx`)**: Fully typed, SSR-safe (`'use client'`).
3. **Stylesheet (`assets/*.css`)**: Scoped CSS with customizable custom properties.
4. **Vanilla JS Engine (`assets/*.js`)**: Zero-dependency UMD module (`Class.init(...)`).

| Component Name | Category | Technology / Physics | React Component | Vanilla JS Engine |
|:---|:---|:---|:---|:---|
| [**Antigravity**](interaction/antigravity-interactive-effect/) | Particles & Fields | WebGL2, Instanced Geometry, Oklab | `Antigravity.jsx` | `antigravity.js` |
| [**Ballpit**](interaction/ballpit-interactive-effect/) | 3D Physics Simulation | WebGL2 Raymarching, Spatial Hash, PBR | `Ballpit.jsx` | `ballpit.js` |
| [**CardSwap**](interaction/card-swap-interactive-effect/) | 3D Stacks & Cards | 3D Transforms, Fling Gesture, Springs | `CardSwap.jsx` | `cardswap.js` |
| [**Dock**](interaction/dock-interactive-effect/) | Navigation & Menus | Sub-stepped Euler Spring, SVG Pathing | `Dock.jsx` | `dock.js` |
| [**DodgeField**](interaction/dodge-field-interactive-effect/) | Micro-Interactions | Repulsion Vectors, Exponential Falloff | `DodgeField.jsx` | `dodge-field.js` |
| [**DotField**](interaction/dotfield-interactive-effect/) | Particle Grids | WebGL2, Lens Warping, OKLab Blending | `DotField.jsx` | `dotfield.js` |
| [**ElasticMesh**](interaction/elastic-mesh-interactive-effect/) | 3D Typography | WebGL2, SDF Poisson Solver, 480Hz Spring | `ElasticMesh.jsx` | `elastic-mesh.js` |
| [**FallingText**](interaction/falling-text-interactive-effect/) | Typography & Physics | Matter.js 2D Rigid-Body Dynamics | `FallingText.jsx` | `fallingtext.js` |
| [**Folder**](interaction/folder-interactive-effect/) | 3D & Containers | CSS 3D Transforms, Perspective Physics | `Folder.jsx` | `folder.js` |
| [**GlitchText**](interaction/glitch-text-interactive-effect/) | Typography Effects | Procedural Canvas Tearing, RGB Shadows | `GlitchText.jsx` | `glitchtext.js` |
| [**GlowCursor**](interaction/glow-cursor-interactive-effect/) | Cursors & Trails | WebGL2 Fluid Navier-Stokes, 5-Level Bloom | `GlowCursor.jsx` | `glowcursor.js` |
| [**GooeyNav**](interaction/gooey-nav-interactive-effect/) | Navigation | WebGL2 SDF Metaballs, Cubic Bézier | `GooeyNav.jsx` | `gooeynav.js` |
| [**InfiniteSpiral**](interaction/infinite-spiral-interactive-effect/) | 3D Galleries | 3D Cylindrical Helix, Smoothstep Depth Blur | `InfiniteSpiral.jsx` | `infinite-spiral.js` |
| [**Lanyard**](interaction/lanyard-interactive-effect/) | 3D Physics | Three.js, Verlet Cloth, Rigid Body | `Lanyard.jsx` | `lanyard.js` |
| [**LaserFlow**](interaction/laser-flow-interactive-effect/) | Volumetric Lighting | WebGL2, Ray-Sphere Impacts, Edge Washes | `LaserFlow.jsx` | `laserflow.js` |
| [**LiquidEther**](interaction/liquid-ether-interactive-effect/) | Fluid Dynamics | WebGL2 Navier-Stokes, Pressure Projection | `LiquidEther.jsx` | `liquidether.js` |
| [**ParticleText**](interaction/particle-text-interactive-effect/) | Typography & Particles | HTML5 2D Canvas, Staggered Intro | `ParticleText.jsx` | `particletext.js` |
| [**PillNav**](interaction/pill-nav-interactive-effect/) | Navigation | Spring Dynamics, SVG Ink-Fill, ResizeObserver | `PillNav.jsx` | `pillnav.js` |
| [**SlingButton**](interaction/sling-button-interactive-effect/) | Buttons & Feedback | Tangent Catenary Band, Recoil Spring | `SlingButton.jsx` | `sling-button.js` |
| [**SpecularBorder**](interaction/specular-border-interactive-effect/) | Buttons & Borders | WebGL2, Edge Ray-Tracing, Glassmorphism | `SpecularButton.jsx` | `specular.js` |
| [**SplashCursor**](interaction/splash-cursor-interactive-effect/) | Cursors & Fluids | WebGL2 Navier-Stokes, Multi-Pass Bloom | `SplashCursor.jsx` | `splashcursor.js` |
| [**StaggeredMenu**](interaction/staggered-menu-interactive-effect/) | Navigation & Menus | GSAP Timelines, Staggered Prelayers, Numbering | `StaggeredMenu.jsx` | `staggeredmenu.js` |
| [**WarpText**](interaction/warp-text-interactive-effect/) | Typography & Optics | WebGL2 Refraction, Chromatic Dispersion | `WarpText.jsx` | `warptext.js` |

---

## 📦 UI Component Library (221 Components) (`components/`)

The full collection of **221 modular UI components, WebGL backgrounds, and micro-interactions**.

Every component is available in **4 code variants**:
1. [**`components/default/`**](components/default/): React JSX + Scoped CSS (`JS-CSS`)
2. [**`components/tailwind/`**](components/tailwind/): React JSX + Tailwind CSS (`JS-TW`)
3. [**`components/ts-default/`**](components/ts-default/): TypeScript TSX + Scoped CSS (`TS-CSS`)
4. [**`components/ts-tailwind/`**](components/ts-tailwind/): TypeScript TSX + Tailwind CSS (`TS-TW`)

| Category | Component Count | Highlights | Directory |
|:---|:---:|:---|:---|
| **Animations** | **39** | BlobCursor, SplashCursor, LaserFlow, ElasticMesh, ImageTrail, Ribbons, RippleDistortion | [`components/default/Animations/`](components/default/Animations/) |
| **Backgrounds** | **66** | Antigravity, LiquidEther, DotField, Aurora, Ballpit, Galaxy, Hyperspeed, MoltenMetal | [`components/default/Backgrounds/`](components/default/Backgrounds/) |
| **Components** | **48** | CardSwap, Dock, Folder, Lanyard, InfiniteSpiral, StaggeredMenu, PillNav, DecayCard | [`components/default/Components/`](components/default/Components/) |
| **Micro** | **35** | DodgeField, SlingButton, FlipCard, HoldButton, JellyRadio, SlideCommit, PulseHeart | [`components/default/Micro/`](components/default/Micro/) |
| **TextAnimations** | **33** | ParticleText, WarpText, FallingText, GlitchText, BlurText, TextPressure, TrueFocus | [`components/default/TextAnimations/`](components/default/TextAnimations/) |

> See [**`components/README.md`**](components/README.md) for the complete index and table of all 221 components.

---

## 📂 Repository Structure

```
ui-ux-skills/
├── README.md
├── ORCHESTRATION_RULES.md
├── .gitignore
├── design/
│   ├── agentic-seo/
│   │   ├── SKILL.md
│   │   ├── scripts/ (89 SEO audit scripts)
│   │   └── resources/ (16 sub-skills, 10 specialist agents)
│   ├── awwwards-hero/
│   ├── awwwards-motion/
│   ├── awwwards-sections/
│   ├── brandkit-gen/
│   ├── imagegen-frontend/
│   ├── motion-ui-design/
│   │   ├── SKILL.md
│   │   └── prompts/ (3D scene recipes & prompt presets)
│   ├── pixel-perfect/
│   ├── visual-redesign/
│   ├── web-quality-seo/
│   │   ├── SKILL.md
│   │   └── references/ (STRUCTURED-DATA.md)
│   ├── unslop/
│   │   ├── SKILL.md
│   │   ├── references/ (signs, tokens, visuals, effects)
│   │   └── scripts/ (snapshot, story, story-path)
│   └── website-color-combinations/
│       ├── SKILL.md
│       └── assets/ (palettes.json, color-utils.js)
├── interaction/
│   ├── README.md
│   ├── antigravity-interactive-effect/
│   ├── ballpit-interactive-effect/
│   ├── card-swap-interactive-effect/
│   ├── dock-interactive-effect/
│   ├── dodge-field-interactive-effect/
│   ├── dotfield-interactive-effect/
│   ├── elastic-mesh-interactive-effect/
│   ├── falling-text-interactive-effect/
│   ├── folder-interactive-effect/
│   ├── glitch-text-interactive-effect/
│   ├── glow-cursor-interactive-effect/
│   ├── gooey-nav-interactive-effect/
│   ├── infinite-spiral-interactive-effect/
│   ├── lanyard-interactive-effect/
│   ├── laser-flow-interactive-effect/
│   ├── liquid-ether-interactive-effect/
│   ├── particle-text-interactive-effect/
│   ├── pill-nav-interactive-effect/
│   ├── sling-button-interactive-effect/
│   ├── specular-border-interactive-effect/
│   ├── splash-cursor-interactive-effect/
│   ├── staggered-menu-interactive-effect/
│   └── warp-text-interactive-effect/
└── components/
    ├── README.md
    ├── default/ (221 components: JSX + CSS)
    ├── tailwind/ (221 components: JSX + Tailwind)
    ├── ts-default/ (221 components: TSX + CSS)
    ├── ts-tailwind/ (221 components: TSX + Tailwind)
    └── metadata/ (Information.js, code/)
```

---

## 📄 License
MIT License.
