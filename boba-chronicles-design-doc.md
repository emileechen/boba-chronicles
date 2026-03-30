# Boba Chronicles — Design Document

**Project:** boba-chronicles  
**Author:** Emilee Chen  
**Status:** In Progress (prototype)  
**Repo:** https://github.com/emileechen/boba-chronicles

---

## Overview

Boba Chronicles is a personal boba tea tracker with a custom SVG-based boba cup visualizer. The core concept is to let users log and customize boba orders, represented as illustrated drink cups rendered entirely in SVG directly in the browser.

---

## Goals

- Track personal boba tea orders over time (shop, drink, toppings, customizations)
- Visually represent each drink as a cute, stylized SVG boba cup
- Allow drink customization (straw color, drink color, milk toggle, topping placement)
- Keep it lightweight — no backend, no framework, just HTML/CSS/JS

---

## Current State

The repo contains two pages and a shared JS module:

### `index.html` — Visual Prototype / Style Exploration
A sandbox of static SVG boba cup variants, used to explore and iterate on the cup illustration style. Includes:
- Multiple hand-crafted cup designs (different fill colors, topping arrangements, tea opacity)
- Animated wavy tea surface using SVG `<animateTransform>` and `<mask>`
- A dynamic boba cup (`#dynamicBoba`) targeted by `bobaMaker.js`

### `bobaMaker.html` — Interactive Drink Builder
A minimal UI for configuring a boba drink with live SVG preview:
- **Straw color** — color picker input
- **Straw size** — range slider (0–1)
- **Drink color** — color picker input
- **Milk toggle** — checkbox (affects drink opacity/color rendering)

### `bobaMaker.js` — SVG Generation Logic
Builds and updates the dynamic SVG cup (`#dynamicBoba`) in response to user inputs. Exposes:
- `configureStraw(color, size)` — updates straw fill and scale
- `configureDrink(color, milkEnabled)` — updates tea fill, opacity based on milk toggle

### `style.css` — Shared Styles
Defines visual classes used across both pages (`.cup`, `.tea`, `.toppings`, `.straw`, `.lid`).

---

## SVG Cup Anatomy

Each boba cup is composed of the following layered SVG elements:

| Layer | Element | Notes |
|-------|---------|-------|
| Cup body | `<polygon class="cup">` | Trapezoid shape, light blue or cream fill |
| Tea fill | `<polygon class="tea">` | Same shape, masked to show only below the tea line |
| Tea surface | `<mask>` + `<path>` | Wavy bezier curve; animated with `<animateTransform>` |
| Lid | `<rect class="lid">` | Dark rectangle across the top |
| Straw | `<polygon class="straw">` | Slightly angled; color + size configurable |
| Toppings (bubbles) | `<g class="toppings"><circle ...>` | Rows of circles at the bottom of the cup |

---

## Data Model (Proposed)

Each logged boba entry would store:

```json
{
  "id": "uuid",
  "date": "2020-07-15",
  "shop": "Tiger Sugar",
  "drink": "Brown Sugar Milk Tea",
  "size": "Large",
  "sugarLevel": 50,
  "iceLevel": 25,
  "toppings": ["boba", "pudding"],
  "milky": true,
  "drinkColor": "#b53e0d",
  "strawColor": "#BDADDA",
  "rating": 4,
  "notes": "The brown sugar swirl was perfect."
}
```

---

## Pages (Planned)

| Page | Description |
|------|-------------|
| **Log Entry** | Form to add a new boba order (shop, drink, customizations) → generates cup SVG |
| **Chronicle / Feed** | Scrollable list of logged entries, each shown as a rendered cup card |
| **Stats** | Simple summaries — most visited shops, favorite drinks, total count |
| **Boba Maker** | Standalone drink builder / playground (current `bobaMaker.html`) |

---

## Design Aesthetic

- Cute, minimal, hand-drawn feel
- SVG-only illustration (no image assets)
- Soft, pastel color palette (muted blues, creams, taupes, lavenders)
- Dark charcoal (`#3B3B3B`) for lid, straw accents, and bubbles
- Wavy animated tea surface as a signature interaction detail

---

## Technical Notes

- Pure vanilla HTML/CSS/JS — no build step, no framework
- SVG masks used to clip the tea fill to the cup shape
- `defer` attribute on script tags to avoid DOM access errors
- Each cup is a self-contained SVG; could be serialized as a string for storage
- LocalStorage is a natural fit for persisting entries without a backend

---

## Open Questions / Next Steps

- [ ] Define the full entry form fields and validation
- [ ] Decide on persistence strategy (localStorage vs. a backend / Firebase)
- [ ] Build the chronicle feed view with cup cards
- [ ] Add topping configuration to the boba maker (type, count, arrangement)
- [ ] Mobile-friendly layout (cups are 260px wide; need responsive grid)
- [ ] Consider export / share feature (save cup as PNG or share entry link)
