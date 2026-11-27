# Motion Design Studio Prompt — VELL Character Creator / Virtual Styling Studio
**Source:** Motion Design · Category: Interactive/Styling · Type: Free · Exact asset URLs captured live

**Prompt text (exact, captured live):**
Build one self-contained index.html with inline <style> and <script>, no framework and no build step. It must recreate the "VELL — Create a Character" interactive hero exactly as specified below.

**What it is:** a full-screen virtual-character styling studio. A photoreal young Korean woman stands full-body in the centre of an almost empty, cool-daylight city loft. Frosted dark-glass UI panels float around her: a top step-tab bar (DNA / BODY / STYLE / PERSONALITY / STORY); a profile card; a vertical style menu; an OUTFITS panel with category chips, a 4×2 outfit grid and collapsible piece lists; an Undo / Redo / Pose / Reset bar; a Realism slider; a Filter dropdown with five face thumbnails; a glowing SAVE TO LIBRARY button.

**Interaction:** Clicking an outfit swaps her clothes with a top-to-bottom reveal wipe, led by a glowing white scan line. Filters regrade the whole scene. Realism stylizes it. The tabs swap the right panel between Outfits, DNA, Body, Personality and Story views. Everything feeds a real undo / redo history.

**Rules:** Every number below is load-bearing. Where a value is given, use exactly that value. Do not add anything that is not described here.

## 1. Assets (exact URLs)
CDN = 'https://d8j0ntlcm91z4.cloudfront.net/user_38xzZboKViGWJOttwIXH07lWA1P/'
H(file, w) = 'https://images.higgs.ai/?default=1&output=webp&url=' + encodeURIComponent(CDN + file) + '&w=' + w + '&q=85'

Background: 2688×1520 PNG at w=2400 — hf_20261112_034551_6394b127-5366-40a8-9c82-3c416f1161f1.png — full URL: https://images.higgs.ai/?default=1&output=webp&url=https%3A%2F%2Fd8j0ntlcm91z4.cloudfront.net%2Fuser_38xzZboKViGWJOttwIXH07lWA1P%2Fhf_20261112_034551_6394b127-5366-40a8-9c82-3c416f1161f1.png&w=2400&q=85

Eight model cut-outs, each 1360×2048 transparent PNG, same woman same pose (head top y 28, feet y 2025, head centre x = 680), used at w=1000 for stage model/avatar/thumbnails and w=360 for grid cards. Preload all eight w=1000 images as Image objects at startup.

| # | Look name | Category | File |
|---|---|---|---|
| 0 | Denim Maxi | everyday | hf_20261112_034542_a6430ecf-9862-412c-8ef6-5745115bd78c.png |
| 1 | Cloud Set | everyday | hf_20261112_034738_73282737-acc8-41e9-a822-96c663e27b6c.png |
| 2 | Library Knit | everyday | hf_20261112_034742_9a8a92fd-79ae-4163-14ae2a68717f.png |
| 3 | Lilac Run | athletic | hf_20261112_034735_4e352e03-ad2b-44d1-9fcf-4b5b9454dc55.png |
| 4 | Satin Night | sleep | hf_20261112_034738_aeb8ea57-6399-4f3c-b54a-4a57d0bd971e.png |
| 5 | Night Suit | formal | hf_20261112_034736_aace5c5f-8c14-4b00-83ba-744dbad2e337.png |
| 6 | Sage Slip | party | hf_20261112_034735_3d9fb69e-b4e0-49f7-a2d4-e592bd616c27.png |
| 7 | Bomber Cargo | street | hf_20261112_034740_3e3c5ad7-689b-46a2-8e09-c7d36a569b9c.png |

Piece lists per look (name, colour, price USD) — see source prompt for full table. Preload all eight w=1000 images at startup.

## 2. Fonts (Google Fonts, display=swap)
- Figtree 300/400/500/600 — all UI text
- Syne 700/800 — only the VELL wordmark
- Stack: Figtree, system-ui, sans-serif; antialiased

## 3. Tokens
--glass: rgba(38,36,40,.30); --glass-2: rgba(255,255,255,.10); --line: rgba(255,255,255,.30); --line-strong: rgba(255,255,255,.75); --ink: #fff; --ink-2: rgba(255,255,255,.72); --ink-3: rgba(255,255,255,.5); --glow: 0 0 0 1px rgba(255,255,255,.85), 0 0 18px rgba(255,255,255,.35); .pill-on = --glow plus background rgba(255,255,255,.14)

Base: html,body background #cfd2d4, overflow hidden, white text. Buttons reset: no bg/border, inherit font+colour, pointer cursor.
.glass panels: absolute, bg --glass, 1px --line border, radius 22px; backdrop-filter: blur(22px) saturate(140%) + -webkit-; box-shadow: inset 0 1px 0 rgba(255,255,255,.35), 0 18px 40px -18px rgba(0,0,0,.35).

## 4. Scene layers (fixed, full viewport)
#scene fixed inset:0 overflow hidden.
#grade absolute inset:-3% transition filter .9s ease. Inside: #bg (inset:0, center/cover, transform translate3d(var(--bx),var(--by),0) scale(1.04) with .6s cubic-bezier(.2,.7,.2,1)), #tint (inset:0, mix-blend-mode soft-light, transition background .9s), #vignette (inset:0, two backgrounds).
Parallax on pointermove: x=clientX/innerWidth-.5, y=clientY/innerHeight-.5; --bx=-x*22px, --by=-y*12px on #bg; --mx=x*10px on model wrapper.

## 5. Stage
#stage fixed left:50% top:50%, size 1600×900, transform translate(-50%,-50%) scale(var(--s)) origin centre; --s = min(innerWidth/1600, innerHeight/900), recomputed on resize.

## 6. Model
#modelWrap.full > #shadow + #modelInner > #breath > (#figs, #scan, #hotspots).
#modelWrap: left 800px top 72px width 440px height 663px margin-left -220px; transform-origin 50% 100%; transition transform 1s cubic-bezier(.65,0,.2,1). Framing: .full none; .mid translateY(345px) scale(1.5); .portrait translateY(940px) scale(2.4).
#modelInner: transform translate3d(var(--mx),0,0) scaleX(var(--build)) scaleY(var(--height)); origin bottom centre; .7s cubic-bezier(.2,.7,.2,1).
#breath: animation breath 5.5s ease-in-out infinite, scaleY 1→1.006→1, origin bottom.
.fig: absolute inset:0 image center bottom/contain filter var(--real); one per look stacked in #figs.
#shadow: 300×34 ellipse bottom centre bottom:-6px; radial-gradient(closest-side, rgba(30,28,26,.55), rgba(30,28,26,0)) blur(4px).

### 6.1 Outfit swap
showLook(i): mark grid card i .on; await IMGS[i].decode() (token guards rapid clicks); append new .fig.in with look i image, .in starts clip-path inset(0 0 100% 0) runs wipe 1.05s cubic-bezier(.7,0,.25,1) forwards to inset(0 0 0 0) — top-to-bottom reveal, no opacity. Restart #scan.go: 2px line left:-10% right:-10% background linear-gradient(90deg, transparent, #fff 25%, #fff 75%, transparent), glow 0 0 22px 6px rgba(255,255,255,.55), 0 0 60px 18px rgba(214,226,255,.35); animation scan 1.05s same easing top:0→top:100%, fully visible until 92% then fades. On animationend remove older .figs and drop .in. Re-render accordion rows, hotspots, favourite states. rescan() replays scan line only.

### 6.2 Hotspots (full framing only)
One round marker per non-empty piece group at % of figure box: tops (60%,24%), full (60%,38%), bottoms (38%,47%), shoes (40%,95%), acc (56%,14%). Marker: 26px circle rgba(255,255,255,.25) fill, 1px white border, blur(6px) backdrop; 6px white dot centre; ::before ring ping 2.4s (scale .6→1.6, opacity 1→0); hover scale 1.18. Tooltip right left:34px slides from -6px, dark glass rgba(30,30,34,.55) blur(14px), text "**Piece name** — Colour — $Price". Click opens that accordion row. Hidden (opacity 0, no pointer) when framing not .full.

## 7. Top bar
Logo at (30,22): VELL Syne 800 46px line-height 1 letter-spacing -.02em; then 18px gap baseline-aligned "CREATE A VELL" 15px .06em tracking.
Tabs #tabs.glass: left 410 top 22, 720×54, radius 30, padding 4, flex; five equal buttons DNA/BODY/STYLE/PERSONALITY/STORY, 44px tall radius 24, 16px .05em tracking, colour --ink-2, active white; sliding #tabInd.pill-on (44px tall radius 24 top 5) animates left+width over .55s cubic-bezier(.7,0,.2,1). STYLE active by default.
Icon buttons right:28 top:24 gap 12: each 50px round glass with 22px white line icons — Cart (badge counts pieces), Heart (badge counts favourites, fills white when current look favourite), Bag/Library (badge counts saved looks, toggles Library drawer), More (⋯ toggles dropdown).
Badges: 20px white pill dark text 12px/600 at top-right corner; scale(0) when count 0, scale(1) otherwise, .35s cubic-bezier(.3,1.8,.5,1) spring; bump keyframe (scale 1.45 at 40%) on every change.
More menu: glass 210px wide under icons at top 84 origin top-right; closed scale .9 opacity 0; open normal; items: Share look / Export render / Duplicate / Settings; each closes menu and toasts "Share link copied"/"Exported 4K render"/"Duplicated as new VELL"/"Settings saved".

## 8. Profile card #profile.glass
left:24 top:96 476×124 flex centred gap 20 padding 0 16.
Avatar: 98×98 radius 18, 1.5px border rgba(255,255,255,.85) white glow; face crop of current look's image: 360×360 window of 1360×2048 source at (500,46), scaled so 360→98 (background-size 1360×k / 2048×k where k=98/360, position -500×k -46×k). Updates on look change.
Name: Han Seo-yeon, 28px/400; pencil button (38px round) and glass shuffle button (38px round).
Meta row (16px, --ink-2, separated by 1px+16px line dividers): 23 | Seoul, KR | cloud icon + 14°C; hover weather tooltip "Overcast — soft daylight".
Pencil: toggles contentEditable on name, selects all; while editing name gets white 1px ring and 14% white fill; Enter or clicking pencil ends editing, toast "Name updated".
Shuffle: rotates button +180° each click (.5s); cycles identities: Han Seo-yeon 23 Seoul KR 14°C; Kim Ha-eun 22 Busan KR 17°C; Yoon Ji-woo 25 Seoul KR 12°C; Park Min-ji 24 Incheon KR 13°C; Lee Soo-ah 21 Daegu KR 15°C. Updates age/city/temp and DNA seed VL-0{400+k·37}-KR.

## 9. Style menu #side.glass and Randomize
Style menu: left:24 top:236 172×470 padding 10 column gap 2; eight 54px buttons (radius 16, gap 14, 22px line icon + label, colour --ink-2, white on hover/active): Face, Hair, Makeup, Body, Outfits (active), Accessories, Tattoos, Details; sliding #sideInd.pill-on (152×54 radius 16) animates top over .45s cubic-bezier(.7,0,.2,1).
Randomize #rand.glass: left:24 top:722 220×52 radius 16; circular-arrows icon + "Randomize VELL". Both slide out left when active tab not STYLE: translateX(-240px) menu, -280px Randomize, .6s cubic-bezier(.7,0,.2,1).
Menu actions: Outfits → Outfits view; Body → Body view; any other → Tune view for that item.

## 10. Right panel #panel.glass
left:1112 top:96 464×680 padding 22 18 18 overflow hidden. Six absolutely stacked .view (inset:22px 18px 18px, flex column). Hidden views: opacity 0, transform translateX(30px), no pointer events, .55s transform + .4s opacity transition. View headers h3 17px/400 uppercase .06em tracking with right-aligned 12px --ink-3 note normal case.

### 10.1 Outfits view (default)
Header "OUTFITS" note "8 looks" (live count). Category chips (7, space-between): 58px column, 48px rounded-14 tile --glass-2 fill --line border 24px line icon, 12px label underneath; active chip gets --glow. Order: All/Everyday/Athletic/Sleep/Formal/Party/Street. Click filters grid: non-matching .out (opacity 0 scale .85 then display:none after 300ms); matching re-enter with stagger 45ms apart 500ms each from translateY(14px) scale(.96).
Grid: 4 columns gap 10 height 296 margin-top 16. Card 142px tall radius 14 1px --line border; background linear-gradient(180deg, rgba(255,255,255,.22), rgba(255,255,255,.06)); look image w=360 in inner .im layer extending 20% beyond each side center top / auto 104%. Hover: card lifts 3px, image scales 1.06, name tag slides up from below (11px dark-glass pill 6px insets). Active: --glow plus 3px rgba(255,255,255,.25) ring. Each card has 24px round heart badge top-right hidden, springs in when favourite.
Interaction: click pickLook(i) (ignored if already current) — swap model, update avatar and filter thumbnails, commit to history; double-click toggle favourite.
Accordion (margin-top: auto, gap 7): five rows TOPS/BOTTOMS/FULL BODY/SHOES/ACCESSORIES. Row radius 12 --glass-2 fill --line border; header button 42px 15px uppercase; piece count shows "— n" next to title; chevron rotates 180° when open; body opens grid-template-rows: 0fr→1fr over .4s cubic-bezier(.7,0,.2,1); only one row open at a time. Item lines: name, smaller muted colour, white price $NN, 28px round + button. + toggles piece in cart: turns into white filled ⛔, updates cart badge, toast "Added to cart".

### 10.2 Tune view
Layout top to bottom: header item name + note "changes re-render the model"; optional row of 34px colour swatches (active gets 3px white ring); preset chips (.opt radius 12, 9×14 padding, 14px; active gets --glow); sliders.
Face: sliders Smile 35 Jawline 50 Freckles 10; presets Soft/Defined/Natural/Sculpted. Hair: sliders Volume 60 Shine 70; presets High bun/Low bun/Long straight/Bob/Ponytail. Makeup: sliders Blush 30 Lip tint 45 Glow 55; presets No-makeup/Glass skin/Soft glam/Editorial. Accessories: multi-select "Add items": Gold hoops/Silver chain/Shoulder bag/Sunglasses/Watch/Hair clip. Tattoos: slider Opacity 40; presets None/Fine line/Floral/Script/Minimal dots. Details: sliders Skin texture 70 Fabric detail 80 Lighting softness 60; presets Studio/Natural/Cinematic.
Behaviour: picking a preset replays scan line and toasts "Hair: Bob" etc.; picking swatch or releasing slider replays scan line; state remembered per item.
Slider style: 4px track filled white up to --p and rgba(255,255,255,.28) after; 22px white thumb with 5px translucent white border and white glow; label row shows name left, bold value right.

### 10.3 DNA view
Header "DNA" note "identity seed". 300×120 SVG animated double helix: 26 rungs 11px apart; strand points 60 + sin(i·.42 + t)·38; t grows .03 per frame; dot radius 2+depth·2.4 alpha .4+depth·.6; rung alpha .15+depth·.25. Rows: Seed VL-0423-KR, Heritage Korean, Age 23, Eye colour Dark brown, Hair Black — high bun. Full-width "Re-seed identity" outline button (46px radius 14 white 1.5px border, white fill on hover): same as profile shuffle plus a scan.

### 10.4 Body view
Height (cm) slider 150→185 default 168: sets --height = 1 + (v-168)/168·0.9. Build slider 0→100 default 50: sets --build = 1 + (v-50)/50·0.07. Both commit to history on release. Posture chips: Relaxed (active)/Confident/Editorial replay scan. Framing chips: Full body/Mid shot/Portrait set framing, stay in sync with Pose button.

### 10.5 Personality view
Header "PERSONALITY" note "pick up to 3". Ten trait chips: Curious/Bold/Calm/Witty/Romantic/Driven/Playful/Gentle/Creative/Loyal. Default Curious, Creative, Gentle. Picking a fourth drops oldest. Every change recomputes five radar values deterministically from trait names (30–94). Radar 250×210 SVG: five axes Openness/Energy/Warmth/Focus/Humour radius 78; four concentric grid pentagons; 11px labels; value polygon filled rgba(255,255,255,.28) 1.5px white stroke. Openness and Energy sliders below radar edit those axes live.

### 10.6 Story view
Header "STORY" note "auto-written from your choices". Rounded glass text box 16px/1.6. Every time tab opens it types a bio, 2 chars every 22ms, blinking 2px caret. Bio built from name/height/city/look/traits: "{name} is {height} cm of {trait1} energy from {city}. Mornings start with a long walk along the river in her {look name lowercase} look; friends call her {trait2} and a little {trait3}. She collects film cameras, keeps a sketchbook of strangers' outfits, and is saving for a studio of her own." Rewrite story picks three random traits and types again.

## 11. Bottom controls
### 11.1 Control bar #ctrl.glass
left:504 top:742 592×54 radius 18. Four equal 44px buttons (17px, icon gap 12): Undo/Redo/Pose/Reset. Disabled buttons 40% opacity. Pose always has --glow and label shows current framing: Full/Mid/Portrait.
History: S = {look, grade, real, height, build}, default {0, 0, 75, 168, 50}. Every committed change pushes a copy and truncates redo tail. Undo/Redo re-apply a snapshot; look swapped with full wipe animation. Cmd/Ctrl+Z undoes, Shift+Cmd/Ctrl+Z redoes; ArrowLeft/ArrowRight step through looks.
Pose cycles framing full→mid→portrait. Reset applies defaults with full framing, commits, toast "Reset to default".

### 11.2 Realism #real.glass
left:24 top:796 452×88 padding 16 20. Title Realism 16px; slider 0→100 default 75 with "75%" value on right; end labels Stylized/Hyper Realistic 13px under it. Mapping k = max(0,(80-v)/80): model --real = saturate(1+k·0.9) contrast(1+k·0.25) blur(k·1.4px) brightness(1+k·0.05); background blur(k·5px) saturate(1+k·0.5).

### 11.3 Filter #filt.glass
left:494 top:796 640×88 flex gap 16. Dropdown: title "Filter" over 156×38 dropdown button showing current filter name + chevron (rotates when open); list opens upward bottom:46px as glass list with one button per filter. Five 64×64 radius-12 thumbnails each a face crop of current look (same crop as avatar, k=64/360), each previews its own filter (CSS filter on thumbnail + <i> soft-light tint overlay). Active gets --glow; hover lifts 3px. Click applies filter and commits. 36px round ⋯ button rotates five-thumbnail window by one, nudging row from -14px back to 0 over 350ms.
Filters (#grade filter / #tint background): Daylight none/transparent; Soft Film contrast(.92) saturate(.85) brightness(1.06) / linear-gradient(180deg, rgba(255,226,214,.35), rgba(180,200,220,.35)); Cool Studio saturate(.9) brightness(1.06) contrast(1.04) / linear-gradient(180deg, rgba(150,190,255,.55), rgba(200,220,255,.3)); Blue Hour brightness(.82) contrast(1.1) saturate(1.1) / linear-gradient(180deg, rgba(70,60,170,.75), rgba(150,90,170,.55)); Mono grayscale(1) contrast(1.12) brightness(1.03) / transparent; Golden Hour saturate(1.1) brightness(1.02) / linear-gradient(180deg, rgba(255,180,90,.6), rgba(255,140,80,.4)). Both properties transition over .9s.

### 11.4 Save #save.glass
left:1302 top:796 274×88 padding 14. SAVE TO LIBRARY 17px .06em tracking radius 16 1.5px white border; glow 0 0 18px rgba(255,255,255,.35), inset 0 0 14px rgba(255,255,255,.15); hover white fill dark text. On click: skewed white shine sweeps across button .9s; Library drawer opens; flyer clone of current look (with current grade filter) starts over model's box middle 50% of width and flies over .8s cubic-bezier(.7,0,.2,1) to next 72×104 slot in library row; after 860ms slot becomes real saved card (pops in from scale .4), Library badge counts up, toast "Saved to library". Clicking a saved card loads that look.

### 11.5 Library drawer #lib.glass
left:504 top:560 592×170 above control bar. Hidden: translateY(20px) scale(.97) opacity 0 .4s. LIBRARY header with note "n saved", horizontal row of 72×104 saved cards; empty text "Save a look to start your library." Clicking outside, Bag button, or Save button closes it.

## 12. Randomize
Icon spins +360° (.8s). Roulette highlight steps across visible cards 12 times slowing from 50ms by +8ms per step. Lands on random different look and swaps in with wipe. Also sets random filter from first four and random realism 55–99, then commits.

## 13. Toast
Glass pill centred at stage top 96 with white check icon 15px text. Drops in from -20px with .35s cubic-bezier(.3,1.4,.5,1) spring, auto-hides after 1.8s.

## 14. Initial state and acceptance checklist
Initial state: Look 0 (Denim Maxi) shown without animation; Daylight filter, realism 75%, height 168, build 50, Full framing; Undo and Redo disabled; STYLE tab with Outfits menu item active; indicators positioned after layout and again on load.
Checklist:
- [ ] Scene is cool neutral daylight, not yellow; loft nearly empty.
- [ ] All eight looks show same Korean woman same pose. Swapping is top-to-bottom clip wipe with glowing scan line, never cross-fade.
- [ ] Avatar and five filter thumbnails are face crops of the current look.
- [ ] Chips filter with stagger; accordion shows real pieces and prices; cart/favourite/library badges spring; undo/redo/reset follow real history.
- [ ] Pose re-frames full→mid→portrait with head kept in frame; hotspots hide outside full framing.
- [ ] Tabs slide indicator, swap right-panel views, slide style menu and Randomize away outside STYLE.
- [ ] Panels are dark smoked glass with white text and --glow active state everywhere.
- [ ] 1600×900 stage scales to fit; background parallax follows cursor.