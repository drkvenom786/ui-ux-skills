# Motion Design Studio Prompt — Embers Foundry
**Source:** Motion Design · Category: Cinematic/Gate · Type: Free · Exact asset URLs captured live

**Prompt text (exact, captured live):**
Build a single-file, two-state landing page called "Embers Foundry". It is a dark, cinematic, full-viewport page with no document scroll. State 1 is a hero: straight-on view of an iron gate in a stone courtyard, giant word "Embers" behind two charcoal rock mounds. State 2 ("section 2") shows the same courtyard from a three-quarter angle, with a title, paragraph and three image cards. One wheel tick, swipe or key press switches between states. Between them, a pre-rendered camera-move video is scrubbed from a frame cache while text animates with masks. Every timing was measured frame by frame — copy the numbers exactly.

## 1. Assets (exact URLs; Higgsfield proxy pattern: https://images.higgs.ai/?default=1&output=webp&url=ENCODED&w=W&q=85)
- Hero background plate (1344×752): https://images.higgs.ai/?default=1&output=webp&url=https%3A%2F%2Fd8j0ntlcm91z4.cloudfront.net%2Fuser_38xzZboKViGWJOttwIXH07lWA1P%2Fhf_20261123_061107_c3030a30-c49e-4b74-be3f-c8a0750c193b.png&w=1344&q=85 — dark stone courtyard, black iron torii-style gate with glowing molten copper disc behind bars, two braziers with flames, warm skylight slit top, wet reflective floor, dark red tree at right edge
- Section 2 background plate (1344×752): https://images.higgs.ai/?default=1&output=webp&url=https%3A%2F%2Fd8j0ntlcm91z4.cloudfront.net%2Fuser_38xzZboKViGWJOttwIXH07lWA1P%2Fhf_20261123_061140_af2262a5-c52c-472a-be3c-ccfbdf621c3a.png&w=1344&q=85 — gate on right two-thirds, skylight diagonal, dark rock bottom-left foreground
- Rock mounds cut-out (1344×752 alpha PNG): https://images.higgs.ai/?default=1&output=webp&url=https%3A%2F%2Fd8j0ntlcm91z4.cloudfront.net%2Fuser_38xzZboKViGWJOttwIXH07lWA1P%2Fhf_20261123_071757_11ac0e5d-35f5-4e49-bdab-2cee6a7a2ae3.png&w=1344&q=85 — two charcoal mounds with orange rim light; left mound highest at left edge, right mound highest at right edge, slopes meet in V at bottom centre. Used twice: left half clipped, right half clipped. Load with crossorigin="anonymous"
- Card art sheet (2×2 grid, 1024×1024): https://images.higgs.ai/?default=1&output=webp&url=https%3A%2F%2Fd8j0ntlcm91z4.cloudfront.net%2Fuser_38xzZboKViGWJOttwIXH07lWA1P%2Fhf_20261123_061140_b66e0e91-d128-4f2f-9076-3a6fee12924e.png&w=1024&q=85 — quadrants: stone forge hall / lantern workshop / anvil with glowing bar / iron gate with braziers. Show each with background-size 200% 200%
- Camera-move video (Kling 3.0, 5s, 24fps, 121 frames, 1280×716, H.264, no audio): https://d8j0ntlcm91z4.cloudfront.net/user_38xzZboKViGWJOttwIXH07lWA1P/hf_20261123_061238_19527355-b1cd-46dc-b72e-6eb7e0efd788.mp4 — first frame = hero plate, last frame = section 2 plate, one continuous camera arc right. Access-Control-Allow-Origin: *

## 2. Fonts (base64 WOFF2 data URIs in standalone file)
- Archivo Wide (Archivo variable latin): https://fonts.gstatic.com/s/archivo/v25/k3kQo8UDI-1M0wlSfdnoLg.woff2 — font-weight 300 600, font-stretch 62% 125%, font-display swap. Hero title, big word, caption numbers, section 2 title
- Onest latin: https://fonts.gstatic.com/s/onest/v11/gNMKW3F-SZuj7xmf-HY.woff2 — weight 400-500, font-display swap. Body text, nav links, card labels. Falls back to system-ui/sans-serif

## 3. Tokens & scaling
Tab title: "Embers Foundry". Viewport width=device-width, initial-scale=1. lang="en".
--deep #121110 (page/stage bg), --dark #1F1815 (card fill), --accent #5D3827 (copper shadow), --soft #C5794B (copper glow), --light #EDE3DA (text/icons/big word/menu lines)
Text tints: rgba(237,227,218,.86) paragraphs, .82 captions, .8 glyph icons, .4 caption dividers, .18 video-card border, .12 card borders
--u = min(100vw/1440, 100vh/810) (desktop UI unit, 1440×810 frame); --s = 100vw/1440 (scene unit for big word + mounds)
Reset: margin 0 padding 0 box-sizing border-box. html,body 100% tall overflow hidden bg --deep color --light overscroll-behavior none. Links inherit colour no underline.

## 4. Structure (DOM order, measurements in u at 1440×810)
One main element .stage fixed inset:0 overflow hidden bg --deep; on load carries class "pre". Layers back to front:
1. Hero plate img .plate.plate-h1: absolute inset:0 100%×100% object-fit cover fetchpriority high decoding async
2. Section 2 plate img .plate.plate-s2: same box, opacity 0 until section 2
3. Camera canvas .cam: internal 1280×720, same box object-fit cover, opacity 0 (opacity 1 when .cam-on)
4. Shade div: absolute inset:0 pointer-events none; vertical gradient rgba(18,17,16,.72)@0% .18@22% 0@40% 0@75% .35@100%
5. Foreground box .fg: absolute left 0 right 0 bottom 0 height (810 × --s) overflow hidden pointer-events none
   - Big word .word: absolute left -44s top 452s; Archivo Wide stretch 125% weight 600 size 340.6s line-height 1 letter-spacing -.035em colour --light nowrap; one span display inline-block transform scaleX(1.05) origin top-left; holds six italic elements E,m,b,e,r,s each inline-block font-style normal. Word runs off both edges slightly.
   - Left mound img .mounds.mound-l and right mound img .mounds.mound-r: absolute left 0 bottom 0 width 100% height (810 × --s × 0.64 + --mb) object-fit fill; left clip-path inset(0 50% 0 0), right clip-path inset(0 0 0 50%); --mb = 0 desktop. Word sits behind both.
6. Nav header z-index 5: absolute top height 86u flex space-between centred padding 0 30u 0 26u
   - Logo: 56×56 viewBox SVG drawn at width 52u (min 40px), stroke --light 1.6; outer circle r26, inner dashed circle r21 stroke .8 dasharray 1.5 3, filled flame path middle, two short horizontal anvil lines (17→39 at y41, 20→36 at y45 round caps); aria-label "Embers Foundry home"
   - Links: ul absolute left 436u vertically centred flex gap 80u; each li overflow hidden (mask for entrance); items Forges/Halls/Relics/Brazier s/Ashes; inline-block padding 6px 0 line-height 14px size max(11px,12.5u) weight 500 letter-spacing .02em uppercase opacity .92; hover opacity .6 over .3s
   - Menu button: max(28px,32u) × max(28px,24u); column flex gap max(6px,9u) two 1.5px lines --light; no bg/border; aria-label "Menu"
7. Glyph column div z-index 4: absolute left 32u top 211u; column flex gap 13.8u holding seven 16×16 icons at width 17u (min 11px) colour rgba(237,227,218,.8): dagger cross, diamond outline, plus, four dots around centre dot, eight-spoke asterisk, filled four-point star, triangle with bar inside
8. Hero section .h1 absolute inset:0 pointer-events none (UI children re-enable pointer events)
   - Title h1: absolute left 38u top 93u overflow hidden padding-bottom .08em; Archivo Wide stretch 100% weight 400 size 48.4u line-height 1.2 letter-spacing .012em word-spacing .12em uppercase nowrap; inner span display block so text slides inside h1 mask; text "Forging ancient fire into lasting wisdom." spans x41 to x1180 one line
   - Body p: absolute left 1210u top 99u width 194u overflow hidden; Onest max(11px,12.6u) line-height 1.36 colour rgba(237,227,218,.86); inner block span; text "A timeless craft, where heat and patience shape something greater than metal." wraps three lines
   - Video card a aria-label "Play film": absolute left 92u top 206u 164u×114u 1px border rgba(237,227,218,.18) fill #1f1815 overflow hidden; background image = card art sheet background-size 200% 200% background-position 100% 100% (gate quadrant); overlay pseudo-element tint rgba(18,17,16,.18); centred play triangle: 24×24 SVG width 26u (min 16px) path 7,4→19,12→7,20 closed stroke #EDE3DA 1.4 no fill id "play"
   - Captions container absolute left 0 right 0 bottom 14u height 40u; captions absolutely positioned bottom with overflow hidden mask: numbers at left 37u/411u/786u/1173u; inside each flex row .mi centred gap 14u: number Archivo Wide stretch 104% weight 300 size 33.3u line-height 1; two-line span 1px left border rgba(237,227,218,.4) padding-left 12u size max(11px,11.6u) line-height 1.3 colour rgba(237,227,218,.82); texts: "Ancient techniques, / modern purpose.", "Crafted by fire, / refined by time.", "More than metal, / enduring legacy.", "The forge lives / in what we build."
9. Section 2 .s2 absolute inset:0; all UI starts opacity 0
   - Title h2: absolute left 74u top 124u; Archivo Wide stretch 90% weight 400 size 37.7u line-height 43u uppercase; three lines "Unveiling / deep halls / of the forge."
   - Paragraph: absolute left 74u top 289u width 246u; size max(11px,14.2u) line-height 1.5 colour .86; text "Step into the heart of the foundry..." seven lines
   - Arrow: 26×26 SVG absolute left 73u top 472u width 26u (min 24px); up-right arrow line 3,23→23,3 + corner 8,3→23,3→23,18 stroke 1.5
   - Cards row: absolute left 704u top 480u flex gap 19u; three links 216u×246u fill #1f1815 1px border rgba(237,227,218,.12) overflow hidden; inner image layer covers card using card art sheet background-size 200% 200%: card 1 position 0 0 (forge hall), card 2 100% 0 (workshop), card 3 0 100% (anvil); hover image scales to 1.05 over .9s --ease-out cubic-bezier(.16,1,.3,1); bottom gradient overlay rgba(18,17,16,0)@55%→rgba(18,17,16,.55)@100%; label "Exploring" left 16u bottom 14u size max(11px,16.5u) weight 500 letter-spacing .02em uppercase

## 5. Mounds clean-up (runtime)
When mounds image loads, draw to canvas, clean green edge from background removal per pixel: m = max(r,b); d = (g - m)/255; if d > 0 multiply alpha by (1 - smoothstep(.10,.38,d)) and set g = min(g, m*0.96). Write to blob URL given to both mound images; promise resolves once both decoded. Intro waits for it so mounds never blink.

## 6. Camera clip frame cache (runtime)
1.2s after script starts, fetch MP4 as ArrayBuffer. Parse moov box manually for avcC/codec/sample table (stsz/stsc/stco/co64/stss). Decode every sample with WebCodecs VideoDecoder. Draw each frame to 1280×720 canvas, encode toBlob JPEG quality .86. Keep blobs sorted by timestamp: 121 frames. Cache ready when >20 frames. If WebCodecs missing/fails, fall back to hidden muted video once grabbing frames with requestVideoFrameCallback.
Scrubbing: progress p 0→1 maps to frame round(p*(frames-1)). Up to 6 frames ahead in travel direction decoded with createImageBitmap, max 4 decodes in flight. Nearest already-decoded frame at or behind target drawn to visible canvas. Bitmaps >10 frames from playhead closed once >24 cached.
runCamera(forward, delay, duration): after delay add class "cam-on"; animate p from 0→1 (forward) or 1→0 (back) ease-out cubic 1-(1-x)^3 over duration; at end set section 2 plate opacity to 1 (forward) or 0 (back); going back also remove "cam-on". If cache not ready or prefers-reduced-motion, crossfade section 2 plate instead cubic-bezier(.33,1,.68,1) over same timing.

## 7. Load sequence (ms from first frame; all Web Animations fill both)
Intro starts two animation frames after fonts + hero plate decode + cleaned mounds ready; 2500ms failsafe starts anyway. On start remove class "pre". While "pre": all UI/nav links/menu/foreground box opacity 0; hero plate pre-scaled to 1.3.
Easings: QOUT = cubic-bezier(.25,1,.5,1); COUT = cubic-bezier(.33,1,.68,1); CIN = cubic-bezier(.32,0,.67,0)
| Element | From → to | Delay | Duration | Easing |
| Hero plate zoom-out | scale(1.3) → none | 0 | 1350 | QOUT |
| Right mound slide in from right | translateX(45%) → none | 0 | 1700 | QOUT |
| Left mound slide in from left | translateX(-45%) → none | 40 | 1700 | QOUT |
| Nav links 1-5 inside li masks | translateY(-110%) → none | 100/200/300/400/500 | 300 each | COUT |
| Menu icon | opacity 0 → 1 | 530 | 200 | linear |
| Hero title inner block (slides down out of top mask) | translateY(-100%) → none | 390 | 950 | COUT |
| Hero body inner block (slides up out of bottom mask) | translateY(100%) → none | 450 | 900 | COUT |
| Video card | opacity 0 → 1 | 570 | 260 | linear |
| Glyph column | opacity 0, translateX(10px) → opacity 1 none | 600 | 400 | COUT |
| Big word letters E,m,b,e,r,s | opacity 0, translateY(.06em) → opacity 1 none | 630+[0,100,270,240,200,370] | 450 each | COUT |
| Play triangle | opacity 0 → 1 | 970 | 230 | linear |
| Caption rows 01-04 (slide up out of masks) | translateY(100%) → none | 730/870/970/1000 | 220 each | COUT |
Letters appear in order 1,2,5,4,3,6. Mounds start just off-screen (sliver of right mound on first frame), close until they meet at bottom centre. Scrolling locked until 1450ms.

## 8. Scroll transition hero → section 2
Triggers: wheel |deltaY| > 4 (all wheel events preventDefault); touch swipe > 30px (non-passive touchmove preventDefault); ArrowDown/PageDown/Space down; ArrowUp/PageUp up. Lock ignores input while transition runs. Before each transition commitStyles + cancel all running animations.
**Hero out:**
| Element | Motion | Delay | Duration | Easing |
| Hero title inner block | none → translateY(-100%) | 0 | 280 | CIN |
| Hero body inner block | none → translateY(100%) | 50 | 250 | CIN |
| Caption rows 1-4 | none → translateY(100%) | 0/20/40/60 | 260 | CIN |
| Video card | opacity 1 → 0 | 350 | 130 | linear |
| Letters 1-6 | none → translateY(D) | i*65 | 450 | CIN |
| Left mound | none → translateX(-51%) | 20 | 560 | CIN |
| Right mound | none → translateX(51%) | 150 | 450 | CIN |
D = distance from word's top to bottom of foreground box + 8px. Letters drop out of clipped box one by one left to right.
**Section 2 in:** each element from one viewport height below its place up to its place; 55-keyframe linear animation 1800ms; keyframe k at offset k/54 time t=k/54*1.8s; remaining offset f(t) = 1-1.506*t while t<0.47s; after f(t) = 0.293*e^(-(t-0.47)/0.232); last keyframe exactly 0. Transform translateY(f × innerHeight px), opacity 1 throughout. Base delay 180ms plus lags: title 0, paragraph 100, arrow 100, card1 0, card2 150, card3 300.
Camera: runCamera(forward) with 550ms delay, 1700ms duration. At 2300ms add class "is-s2" to stage; unlock. Nav/logo/menu/glyphs never move during transitions.

## 9. Scroll transition section 2 → hero
Remove "is-s2" at once. Section 2 elements run mirrored curve: offset = 1-f(t), from place down to one viewport below over 1800ms no base delay; lags reversed (lower elements lead): title 100, paragraph 0, arrow 0, card1 300, card2 150, card3 0. Camera runs backwards 200ms delay over 1700ms. Hero entrance from section 7 replays with 800ms base offset (covers mounds sliding in, title, body, video card, play icon, letters, captions; nav links/menu/glyphs/scene zoom left out). Unlock after 2300ms.

## 10. Small screens
Phone: width ≤ 820px or portrait aspect (1/1 or taller). --u = 100vw/390. Nav padding 16px 18px 0 flex-wrap; logo 42px; links drop to second full-width row static space-between gap 8px margin-top 4px 11px text; menu 30×28 gap 7px. Shade stronger top shade .9@0% .62@30% .25@48% 0@60% .45@100%. Hero title left/right 18px top 118px wrapping size min(26px,6.4vw) line-height 1.2. Body and video card at top 118px + 3 × 1.2 × title size + 14px; body left min(300px,60vw) at 12.5px; video card right min(120px,26vw)×min(84px,18vw). Glyphs horizontal row left 18px top 94px gap 12px icons 13px. Captions 2×2 grid 18px from sides 16px bottom gap 12px static row gap 10px numbers 22px text 11px. Foreground box bottom 0 height 100vw × 810/1440 + 192px; --mb = 96px so mounds reach behind captions and stay on very bottom edge. Section 2 title left 18px top 118px size min(24px,6vw) line-height 1.28; paragraph below min(330px, 100vw-36px) at 12.5px. Cards three equal (100vw-52px)/3 wide at 216:246 ratio 18px from sides 20px bottom gap 8px labels 11px. Arrow just above cards.
Tablet portrait (width ≥ 600px and portrait): --u = 100vw/760. Title min(40px,5.4vw) top 130px. Body 14px 300px wide. Video card 200×140. Links one centred absolute row gap 36px at 12px. Captions 4 columns. Foreground box height scene + 152px --mb 76px. Section 2 title min(34px,4.6vw). Cards (100vw-92px)/3 gap 14px.
Short landscape phones (height ≤ 520px landscape): --u = 100vh/470. Links centred absolute row gap 22px. Title top-left 58vw wide clamp(15px,2.6vw,22px). Body top-right at 11px. Video card/glyph column/arrow hidden. Captions 4-column row 8px from bottom. Foreground box height scene + 36px --mb 36px. Cards bottom-right min(150px,15vw) each. Text never smaller than 11px. Touch targets at least 24px (nav links get 6px vertical padding).

## 11. Reduced motion
prefers-reduced-motion: no intro animation; page shows final state at once; stage gets class "rm"; scrolling switches state instantly; "is-s2" hides foreground box and shows section 2 plate; card hover zoom has no transition.

## 12. Acceptance checklist
- First frame is zoomed-in scene (1.3) with no UI; only sliver of right mound at bottom-right edge
- Scene settles to 1.0 by 1.35s; mounds glide in sideways along bottom edge meet in V at bottom centre by ~1.7s
- Nav links drop in one by one 0.1s apart
- Title block slides down from behind top edge; body slides up from behind bottom edge
- Big word's letters fade up in order 1,2,5,4,3,6; captions pop up left to right
- One wheel tick down: title exits up into mask; letters drop out left to right; mounds slide out sideways left first; section 2 text rises from below screen on glide-then-settle curve paragraph and cards trailing; camera arcs to angled view between 0.55s and 2.25s
- One wheel tick up reverses with no overlaps
- Nav and glyphs never move during transitions
- No horizontal scroll; no UI block overlaps another from 320×568 up to 2560×1440