---
source: Motion Design (free public prompt)
slug: coastal-cards
title: Tidewell — "Tides in Motion" scroll story
category: Scroll Story / 3D / Coastal
status: free
---

> **Prompt Preset: Tidewell (coastal-cards)** — full site build spec captured from Motion Design public endpoint.

## Copy for your AI

Build a single-file, four-part scroll-story landing page for a fictional coastal motion studio called **Tidewell**. It is one `index.html` with inline CSS and vanilla JavaScript (no libraries, no build step).

## Stack
Single-file HTML/CSS/JS, no build step, Inter font (self-hosted WOFF2), Higgsfield image proxy for assets, Kling 3.0 video clip.

## Design tokens
- Page canvas bg: `#F1ECEA` (warm shell-pink off-white)
- Ink: `#1F2430`, muted: `#938B90`, dark: `#12141B`
- Scaling: `--u = min(W/1440, H/800)`, mobile breakpoint `W < 820 && W < H*1.1`

## Sections (story = 1600vh, manifesto = 950vh)
1. **Fixed nav** — logo SVG (head circle + wave band), links Home/Our Team/Cases/Features/Pricing/Contact, "View Collections" pill button
2. **Hero** — headline assembled from 7 pixel icons (plane, shell, sailboat, lighthouse, fish, wave, sun), paper plane flies a Catmull-Rom path and lands on first icon
3. **Pinned stage** — cards fan → scatter → pile → wheel (right-to-left arc), sky panel grows from rounded window, dawn sky plate + Kling cloud timelapse video, retro instant camera yaws and zooms into lens
4. **Manifesto** — horizontal track scrolls sideways, characters drop in with stagger, stickers/objects pop with spring back-out

## Animations
- Load: logo fade, nav links stagger, button wipe, paper plane flight (0.33–1.27s), hero cards rise (0.53–0.86s), pixel icons pop (1.27s+)
- Icon-to-letter morph: every 0.22s one character of "Tides in Motion" appears, icon squashes into ink stroke
- Smooth scroll: wheel-intercepted, ~0.8s glide
- Sky panel gated: starts only after wheel finishes turning and cards settle

## Mobile / reduced motion
- Below 820px: nav links hide, alternative fan/scatter/wheel sizes
- `prefers-reduced-motion`: intro jumps to end state, no sky video, no inertia/wheel smoothing

## QA checklist
- Hero headline fully formed at ~5.2s; plane lands exactly on first icon
- Fan → scatter → pile → wheel → wheel turns right-to-left, all with staggered inertia
- Sky grows from rounded centre window; camera yaws then zooms into lens to black
- Manifesto letters drop in, stickers pop with spring
- No horizontal scroll at 375×812, 320×568, 812×375, 568×320, 768×1024
