---
source: Motion Design (free public prompt)
slug: protein-bars
title: Stride — plant protein bar site with one travelling 3D bar
category: 3D Product / E-commerce
status: free
---

> **Prompt Preset: Stride (protein-bars)** — full site build spec captured from Motion Design public endpoint.

## Copy for your AI

Build a single-file, four-section landing page for a fictional plant protein bar brand called **Stride**. It sells five bar flavours. Its centrepiece is a real-time 3D bar wrapper (Three.js / WebGL). Every bar on the hero arc is 3D.

## Stack
Single-file HTML/CSS/JS, Three.js 0.160.0 (via import map), RoomEnvironment addon, fonts: Archivo Black (display), Inter (variable, UI), DM Mono (captions), Higgsfield asset proxy.

## Colour tokens
- `--ink` `#1c1a1f`, `--cream` `#f0e8e0`, `--dark` `#191a1e`, `--flav` (live flavour colour)
- `--ease: cubic-bezier(.22,.8,.24,1)`
- `--u = min(100vw/1440, 100vh/900)`

## Layering
One `<canvas id="gl">` (fixed, inset 0, z-index 2, pointer-events none) draws all 3D bars. Everything above: hero title, next button, autoplay, nav. Below: hero counter, rings, floating bits.

## 3D bar (mesh physical material)
- PlaneGeometry(1, BH≈2.085, 30, 64), vertices pushed along z for puffed-pillow shape + crimp teeth seals
- Two surfaces (front +z, back -z), shared geometry pair, normals recomputed
- MeshPhysicalMaterial: alphaTest 0.5, roughness 0.45, clearcoat 0.5, envMapIntensity 0.42
- Lighting: RoomEnvironment PMREM (0.04), ambient white 0.55, directional key light from (-0.6, 0.9, 1.4)
- Each bar has soft contact shadow plane behind it

## Sections
1. **Hero carousel (#flavors)** — 100svh, background `var(--flav)`, arc of 3D bars (slots k=0..4, dx up to 860u, ry up to 40°), title (Archivo Black, per-letter spans), counter (outline text 200u), next button (white circle 52u), autoplay toggle (on by default), 5 floating ingredient sprites
2. **Flavour change** — drag/tap on arc with raycast, snap to slots, colour circle grows from centre (radial gradient mask, 420ms), title letter-rise with fade (old -110%/out, new +110%/in), counter crossfade
3. **"What's inside" pinned section** — selected bar flies in, flips 180° at every step, spins through ingredient storm, lands on its shop card
4. **Shop grid** — five flavour cards; traveller bar lands exactly on its card

## Scaling
- `--u = min(100vw/1440, 100vh/900)`, hero laid out on centred 1440×900 frame
- Below 820px: separate phone layout, `--u = min(vw/560, vh/980)`
- Pixel ratio: min(devicePixelRatio, 2), or 1.75 below 820px

## QA checklist
- Bar wrapper aspect BH = (849+8)/(403+8) ≈ 2.085 units tall
- Alpha silhouette follows wrapper art (alphaTest 0.5)
- Drag: snap to round(pos + clamp(v·220, -2, 2)), max 2 extra bars on flick
- Colour circle: r = R·ease(t) over 420ms, feather f = max(60px, 0.35r)
- Autoplay advances every 3200ms of no interaction, only while hero ≥60% in view
- Traveller bar flips 180° at each step in "what's inside" section
- All assets via Higgsfield proxy, only Inter/Archivo Black/DM Mono used
