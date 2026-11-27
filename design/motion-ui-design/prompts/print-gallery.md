# Motion Design Studio Prompt — Print Gallery (Zestwell Citrus Season)
**Source:** Motion Design · Category: Art/Gallery · Type: Free · Exact asset URLs captured live

**Prompt text (exact, captured live):**
Build a single-file web page (one index.html, no build step) for a fictional art-print shop called **Zestwell**. The page is a first-person **3D curved gallery passage** rendered in WebGL with three.js. Prints hang on both walls of a ring-shaped corridor, and the visitor scrolls or drags to walk forward along the curve. Clicking a print glides the camera up to it, and clicking it again opens a **print product page** with option chips, Add to bag, accordions, a "Get the collection" row and a **bag drawer** that slides in from the right. A **List** view shows all nine prints as cards. The page is warm cream, butter and blush, with deep plum-ink type.

## Assets
- Artwork sheet PNG (1744 × 2336, 3×3 grid of nine prints): https://d8j0ntlcm91z4.cloudfront.net/user_38xzZboKViGWJOttwIXH07lWA1P/hf_20261120_071134_02d2d6ba-ed91-4c3f-87c4-1354b61b5882.png — load through image proxy https://images.higgs.ai/?default=1&output=webp&url=https%3A%2F%2Fd8j0ntlcm91z4.cloudfront.net%2Fuser_38xzZboKViGWJOttwIXH07lWA1P%2Fhf_20261120_071134_02d2d6ba-ed91-4c3f-87c4-1354b61b5882.png&w=1744&q=85
- three.js: https://cdn.jsdelivr.net/npm/three@0.160.0/build/three.module.js (ES module, import map key "three")

**Sheet cell pixel boxes:** Columns x [0–575], [585–1158], [1168–1743]. Rows y [0–769], [779–1545], [1555–2335]. Inset every cell by 6px. Print i (0–8) uses column i mod 3, row floor(i/3).

## Fonts (self-host WOFF2, font-display: swap)
- Oswald — variable 200–700 (headline, print title, buttons)
- Newsreader — variable 200–800 roman + italic (logo, nav, artist names)
- DM Mono — 400/500 (chips, prices, micro type)

## Colour tokens
--wall #FFF9EC, --floor #F8E7D2, --ink #3A3550, --ink-60 rgba(58,53,80,.6), --ink-35 rgba(58,53,80,.35), --ink-15 rgba(58,53,80,.15), --lemon #FBE46D, --blush #F7D2D1, --chip-on #FCEB93, --drawer #F9E3DF, --page #FFF9EF

## Scaling
--u = min(100vw/1440, 100vh/900) for gallery UI/nav; --w = 100vw/1440 for print page/list/drawer. Minimum text max(11px, …). Small-screen query: (max-width: 819px) or portrait/landscape constraints → --u and --w become 1px.

## 3D room (three.js)
- Antialias, DPR min(devicePixelRatio,2), SRGB output, scene #FFF9EC, fog 10–46
- PerspectiveCamera near 0.05 far 100, FOV 56° (w≥h) / 70° (w<h)
- Ring: outer radius 18, inner radius 12.2, wall height 6.2, corridor 5.8m wide
- Outer wall CylinderGeometry(18,18,6.2,160) BackSide; inner pillar CylinderGeometry(12.2,12.2,6.2,120) FrontSide; floor CircleGeometry(18,160); ceiling #FAF1E0
- Prints: outer wall 36 at angles s·2π/36 radius 17.98; inner wall 24 at angles (k+0.5)·2π/24 radius 12.22. Each print 1.36m wide × 1.83m tall at height 1.95m. Frame group: halo, shadow, frame box #D3AA72, print plane with texture crop, label plane with artist/title/year

## Camera poses
Walk: r=15.6, yaw=-0.30, y=1.92, pitch=-0.12. Focus outer wall: r=13.74, yaw=+π/2, y=1.43, pitch=0. Focus inner wall: r=16.46, yaw=-π/2, y=1.43, pitch=0. Start th=0+0.14. Smoothing time constant 0.36s.

## DOM (desktop in u)
Nav 58u tall fixed top; Gallery main#gallery full screen; GUI with arrows, hint, toggle (GALLERY/LIST), caption block (kicker "YOU ARE WALKING PAST", headline "CITRUS SEASON" Oswald 600 170u, link "ENTER THE COLLECTION"); Print page section#page with sticky print box, meta row, title, artist, description, price, option chips (Paper/Size/Signature/Frame), buy row qty stepper + ADD TO BAG, accordion (Paper & Sizes / Delivery Info / Returns Policy), collection band "GET THE COLLECTION" with 4 cards. List view section#list with 9 cards. Drawer aside.drawer right 387w wide with YOUR BAG header, items, subtotal, CHECKOUT button.

## Interactions & timings
- Wheel deltaY × 0.0016 rad to target angle; drag threshold 6px; arrow keys snap to 2π/36 slots; exponential follow e^(−dt/0.36)
- Focus glide 0.95s: th quartic ease-out, yaw quadratic, r/y/pitch cubic
- Print page flyer from projected screen rect via Web Animations API 300ms cubic-bezier(.25,.75,.25,1)
- Drawer slide-in translateX(101%)→0 over 0.45s cubic-bezier(.1,.85,.2,1)
- Entrance: veil fade 900ms, camera step-forward 1400ms expo-out, text lines stagger 250ms+index·60ms over 1000ms cubic-bezier(.2,.7,.2,1)

## Reduced motion
prefers-reduced-motion → all animations 0ms, cuts instead of glides.

## Acceptance checklist
- First frame shows cream curved passage with framed prints and serif labels on both walls, floor sweeping from bottom
- Scrolling down walks forward; release glides ~0.8s; nothing in room moves on its own
- Click print → glide ~0.95s; Esc steps back; opening flies image into left column 0.3s, details at ~1.0s
- ADD TO BAG slides drawer 0.45s; item appears ~0.75s after click
- LIST shows all nine prints; GALLERY returns to room; no overflow at 320px–2560px; text ≥11px; tap targets ≥24px