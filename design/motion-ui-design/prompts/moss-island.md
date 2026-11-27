---
source: Motion Design (free public prompt)
slug: moss-island
category: Abstract / 3D
status: free
---

> **Prompt Preset: Moss Island** — full site build spec captured from Motion Design public endpoint.

## Copy for your AI

Build a "Moss Island" abstract 3D landing page.

## Tech stack
React + Vite + Tailwind CSS, Framer Motion, Three.js (R3F / Drei), Lenis smooth scroll.

## Design
- Dark moss-green palette (#1B3423 accents on #0A0A0A background)
- Organic biomorphic Three.js blob hero with pointer parallax
- Split typography: display Serif for headings, clean Sans for body
- Glass cards with backdrop-filter blur and 1px white/10 border
- Animated gradient mesh backgrounds, noise texture overlay
- Custom cursor (ring + dot) that inverts over interactive elements

## Sections
1. Navbar (transparent → blur on scroll)
2. Hero: big heading + magnetic CTA + floating moss blob (R3F)
3. Features: scroll-reveal cards with staggered Framer Motion
4. Gallery: masonry image grid with light hover lift
5. CTA band: full-bleed gradient + centered button
6. Footer: minimal links + socials

## Animations
- Page load: fade-up 0.8s ease-out, staggered 0.1s
- Scroll: y: 40 → 0, opacity 0 → 1 via Framer Motion `whileInView`
- Blob: slow float (sinusoidal), reacts to mouse (parallax factor 0.05)
- Hover: scale 1.02, translateY -4px

## Code sketch
```jsx
import { motion } from "framer-motion";
import { useThree } from "@react-three/fiber";

export const BlobHero = () => {
  const { viewport } = useThree();
  return (
    <motion.div
      initial={{ opacity: 0, y: 40 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.8, ease: "easeOut" }}
      className="relative h-screen flex flex-col items-center justify-center"
    >
      <motion.h1 className="text-6xl font-serif text-white tracking-tighter">
        Moss Island
      </motion.h1>
      <motion.button
        whileHover={{ scale: 1.05 }}
        className="mt-8 px-8 py-3 bg-white text-black font-bold rounded-full"
      >
        Enter
      </motion.button>
    </motion.div>
  );
};
```

## QA
- [ ] 60fps on blob animation
- [ ] Reduced-motion media query respected
- [ ] Blob falls back to CSS gradient on mobile
- [ ] Zero layout shift on font load
