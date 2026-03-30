# Boba Tracker — iOS App Design Document

**Project:** Boba Chronicles (working title)
**Author:** Emilee Chen
**Platform:** iOS (native)
**Status:** Pre-development — synthesized from three prior explorations
**Sources:**
- `boba-chronicles` GitHub repo (SVG cup visualizer + drink builder)
- Google Sheets tracker (four-tab system: Diary, Stats, Data, Config)
- Visual / UI explorations (Facebook)

---

## Background & Prior Work

This project has been explored across three separate mediums, each proving out a different layer of the concept:

**Google Sheets tracker** proved out the *data model and analytics layer*. Over the course of 2021, 196 drinks were logged with rich metadata. The Diary tab rendered a color-coded year-in-pixels calendar — each cell colored by drink type — with a "COLOURIZE" button to recompute. The Stats tab surfaced aggregate insights. The Data tab held the raw log. The Config tab managed the color mapping system.

**`boba-chronicles` (GitHub)** proved out the *visual / illustration layer*. SVG boba cup illustrations were hand-crafted with configurable straw color, drink color, milk opacity, topping arrangement, and animated wavy tea surface. The `bobaMaker` page was a live cup configurator.

**Visual explorations (Procreate concept art, July 2020)** established the illustration language for the cup icons. Two distinct cup styles were explored: a simplified flat icon (rectangular body, straw poking out the top, bubble dots at the bottom) intended for use as a repeating grid element, and a more detailed illustrated cup (tapered cup with lid, visible ice cubes, layered tea + milk). The flat icon style is the right choice for the Diary calendar grid cells; the detailed cup style is the right choice for the full-screen drink detail view.

The iOS app is where these two halves finally meet: rich drink logging + beautiful visual representation, in your pocket.

---

## Core Concept

A personal boba journal. Every drink you log becomes a little illustrated cup in your collection. Over time, your diary fills up with a colorful year of drinks — a visual record that's as satisfying to browse as it is to build.

---

## Data Model

Derived from the Sheets DATA tab (columns observed: No., Date, Weekday, Drink, Temp, Store, City, Topping, Garnish, Dairy, Sweetness, Price, Rating, Size, Notes, Classification):

```json
{
  "id": "uuid",
  "date": "2021-01-01",
  "drink": "Jasmine Milk Tea",
  "specialtyName": "Mango Magic",
  "temp": "Iced",
  "iceLevel": "regular",
  "store": "Gong Cha Beaverton",
  "storeGooglePlaceId": "ChIJ...",
  "storeBrandId": "brand-gong-cha",
  "toppings": [
    { "name": "Tapioca", "quantity": "regular" },
    { "name": "Grass Jelly", "quantity": "light" }
  ],
  "garnish": "Sea Salt Cheese Foam",
  "dairy": "Soy",
  "sweetness": 50,
  "price": 5.00,
  "rating": 4,
  "size": "Medium",
  "orderNotes": "Ask for mango pieces blended in. No sugar added.",
  "notes": ""
}
```

`specialtyName` captures the menu name of the drink if it's a named specialty (e.g. "Mango Magic", "Black Dragon"). `orderNotes` is a free-text field for anything needed to reproduce the exact order — customizations, off-menu requests, or details that don't fit the structured fields. `notes` remains a general personal note (impressions, memories, etc.).

### Reorder Card
On the detail view, if `orderNotes` or `specialtyName` is present, a **Reorder** card is shown below the cup illustration. It surfaces:
- The specialty name (if any)
- The full structured order at a glance (size, temp, ice, sweetness, dairy, toppings, garnish)
- The order notes in plain text

The intent is that a user can open this screen at the counter and read off exactly what to order. A "Copy order" button copies the full order as plain text to the clipboard.

### Classification Values
- **Boba** — tea-based drinks with tapioca or jellies
- **Coffee** — coffee-based drinks (lattes, Thai iced coffee, etc.)

### Known Drink Types (with default colors from Config tab)

| Drink | Default Color |
|-------|---------------|
| Jasmine Milk Tea | `#f1d2a5` |
| Jasmine Green Tea | `#d79851` |
| Black Milk Tea | `#b8896d` |
| Black Tea | `#a15123` |
| Oolong Tea / Oolong Milk Tea | `#a16223` |
| Matcha Latte | `#86945e` |
| Taro Milk Tea | `#bba8c4` |
| Thai Tea | `#f9a256` |
| Fresh Milk | `#fefcf6` |
| Grapefruit Tea | `#ff9f7b` |
| Strawberry Café Latte | `#d59a96` |

### Known Toppings (with default rendering hints)

| Topping | Color | Shape | Opacity |
|---------|-------|-------|---------|
| Tapioca (classic boba) | `#6a5a49` | circle | 1.0 |
| Mini Tapioca | `#6a5a49` | circle (small) | 1.0 |
| Grass Jelly | `#2d2d2d` | square | 1.0 |
| Pudding | `#ffd97d` | square | 0.9 |
| Aloe | `#f6edd3` | rectangle | 0.6 |
| Aiyu Jelly | `#fff3a1` | square | 0.5 |
| Lychee Jelly | `#f5f1e5` | rectangle | 0.5 |
| Mango Bits | `#ffc052` | square | 1.0 |
| Dragonfruit | `#c43377` | square | 0.8 |
| Lychee | `#f5f1e5` | circle | 0.8 |

Shapes: **circle** = round pearls/fruit; **square** = cube-cut chunks or jellies; **rectangle** = long-cut slices (aloe, lychee jelly).

Each topping entry also has a **quantity** modifier: Regular (default) or Light. Light simply renders fewer pieces — not a separate topping type.

A drink can have **0–3 toppings**. Capping at 3 keeps the cup illustration readable and reflects realistic orders.

### Known Garnishes

| Garnish | Color |
|---------|-------|
| Cheese Foam | `#f6efe2` |
| Sea Salt Cheese Foam | `#f6efe2` |
| Tea Shot | `#d79851` |
| Cinnamon | `#d07d31` |
| Strawberry | `#b5232a` |
| Coconut Cream | `#f6efe2` |
| Sea Salt Cream | `#f6efe2` |
| Whipped Cream | `#fefcf6` |

Grass Jelly is a topping only — not a garnish.

---

## App Structure — Four Screens

Mirroring the four-tab structure proven out in the Sheets tracker:

### 1. Diary (Primary / Home)
A year-in-pixels calendar grid. Each day you had a drink shows a colored square; empty days are dark/empty.

- Grid: 12 rows (months) × 31 columns (days)
- Each filled cell is colored by the drink's color from Config — updates automatically whenever Config changes
- Tapping a cell opens a detail card showing the cup illustration + entry metadata
- Supports browsing multiple years (year selector at top)
- Streak indicators: highlight longest streak, current streak

### 2. Stats
A dashboard of aggregate insights, tile-based layout:

| Stat | Description |
|------|-------------|
| Total drink count | All-time log count |
| Total spent | Sum of all `price` fields |
| Average rating | Mean of all `rating` fields |
| Longest streak | Most consecutive days with a drink |
| Longest dry spell | Most consecutive days without |
| Top 3 drinks | Most logged drink names with counts |
| Favourite store | Most visited store with visit count |
| Free drinks | Count of entries with `price == 0` |
| Preferred weekday | Day of week with most entries |

Additional potential stats for iOS:
- Monthly frequency chart (bar or sparkline)
- Top cities
- Sweetness preference over time
- Rating distribution

### 3. Log (replaces raw DATA tab)
Searchable, filterable list of all entries, newest first. Each row shows:
- Date
- Drink name (or specialty name if present) + store
- Small cup icon colored by drink
- Rating (star display)

**Search and filter:**
- Free-text search across drink name, specialty name, store, and notes
- Filter by store — tapping a store name anywhere in the app (log row, stats tile, detail view) filters the log to that store only
- When filtered to a store, entries are shown newest first with ratings visible — designed to be useful standing at the counter deciding what to order

**Store view:**
Filtering to a store effectively becomes a store profile: all your past orders there, sorted by recency, with ratings and cup illustrations at a glance. Your highest-rated orders float to the top as a natural "order this again" signal.

For chain stores linked to a brand, the store view has a toggle between **This location** and **All locations** — so you can see what you've ordered at just the Beaverton Gong Cha, or across every Gong Cha you've visited. Straw color in the brand view reflects the brand color.

### 4. Config
Manage the color mapping system for drinks, toppings, and garnishes. Each category has a preloaded set of defaults, but the user can freely extend any list and assign colors to new items.

**Preloaded defaults** (editable per item, not deletable):
- Drinks: Jasmine Milk Tea, Jasmine Green Tea, Oolong Milk Tea, Taro Milk Tea, Thai Tea, Matcha Latte, Black Milk Tea, Fresh Milk, Grapefruit Tea, etc.
- Toppings: Tapioca, Grass Jelly, Pudding, Aloe, Aiyu Jelly, Lychee Jelly, Mango Bits, Dragonfruit, Lychee
- Garnishes: Cheese Foam, Sea Salt Cheese Foam, Tea Shot, Cinnamon, Strawberry, Coconut Cream, Sea Salt Cream, Whipped Cream
- Shops: No preloaded defaults — shops are added automatically the first time a store is logged, and assigned a color at that point. The user can reassign colors anytime.
- **Brands:** Optional grouping for chain stores. A brand has a name and a color (which becomes the straw color for all locations under it). When a new shop is logged, if its name resembles an existing brand (fuzzy match), the app suggests linking it. The user can also manually assign or unassign a brand to any shop in Config. Independent shops with no chain affiliation simply have no brand — their own shop color is used for the straw.

For all three categories, the user can override any default's color (and for toppings: shape and opacity) without losing the original. A "Reset to default" option per item restores the original values.

**User-defined entries:**
- Any category can have new items added via a simple "+ Add" flow: enter a name, pick a color (and for toppings: shape, size, opacity), save
- User-defined items appear alongside defaults in the selection list when logging
- User-defined items can be renamed, recolored, or archived
- Archived items no longer appear in the selection list when logging, but are retained in the data — past entries that reference an archived item still render correctly
- Default items can also be archived if the user never orders them, keeping the selection list clean
- A separate "Archived" section in Config lets the user view and restore any archived item

**Color precedence:** User-defined color > user-edited default > system default.

---

## Cup Illustration System

Two illustration styles serve distinct roles in the app. Both are built from the same set of visual components, just at different levels of detail.

### Visual Components (layered bottom to top)

**1. Main Liquid**
The primary fill of the cup. Color and opacity come from the drink config.
- Opacity reflects dairy: milky drinks (Milk/Soy/Cream) are more opaque; pure teas are more translucent
- Layered drinks (e.g. Matcha Latte, Thai Tea) render distinct color bands
- Hot drinks: cup is a different shape (no lid recess, more ceramic-like), with steam wisps rising from the top
- Iced drinks: standard cup with lid

**2. Toppings** (0–3, rendered at the bottom of the cup)
Each topping renders as a cluster of shapes with its own color, shape, and opacity from config:
- Circle — round pearls (tapioca)
- Square — cube-cut jellies (grass jelly, pudding, aiyu, lychee)
- Rectangle — half-cut slices (aloe, mango jelly)
- Multiple toppings stack or arrange side by side at the bottom
- Quantity modifier (regular / light) controls piece density

**3. Ice** (iced drinks only)
Light blue semi-transparent cube shapes near the top of the liquid. Amount scales with ice level:
- None / No Ice — omitted
- Light Ice — 2–3 cubes
- Regular Ice — 4–6 cubes
- Extra Ice — 7+ cubes, nearly filling the upper portion

**4. Garnish** (optional, rendered at the top of the cup / lid area)
- Cheese Foam / Sea Salt Cheese Foam — fluffy textured layer sitting on top of the lid
- Tea Shot — small dark layer visible just below the foam
- Cinnamon — fine speckle pattern dusted over the foam

**5. Cup Shape & Straw**
- Iced: tapered plastic cup with a dark lid and straw
- Hot: rounder, more upright cup without a lid; straw omitted or replaced with a sip hole
- **Straw color is determined by the shop.** Each shop in the user's history has an assigned color in Config, and the straw renders in that color. This means at a glance — in both the flat icon and the detailed cup — you can read not just *what* the drink was (body color) but *where* it came from (straw color). Shops without an assigned color get a default neutral straw.
- **Straw width (detail view only) reflects toppings.** If the drink has any toppings, the straw renders thick (wide enough to suck up pearls or chunks). If there are no toppings, the straw renders thin. Functionally accurate and readable at a glance.

---

### Style A — Flat Icon (Calendar / Log list)
Compact, ~32–48pt. Rectangular body, straw, topping dots at the bottom. Liquid color is the dominant read — detail is minimal but toppings and garnish are hinted at.

### Style B — Detailed Cup (Detail view / Log entry)
Full-size, centered on screen. All five components rendered with care. This is the cup the user sees as they build their drink in the log form — it updates live with each field selection.

---

### Rendering Parameters Summary

| Component | Source |
|-----------|--------|
| Liquid color + opacity | Config: drink → color; dairy field → opacity modifier |
| Liquid layers | Detected from drink name (matcha, thai tea, etc.) |
| Topping shape, color, opacity, size | Config: per topping type (size: regular or small for mini variants) |
| Topping count / density | Quantity modifier (regular / light) |
| Ice cubes | Entry: ice level field |
| Garnish appearance | Config: per garnish type |
| Cup shape | Entry: temp field (iced vs. hot) |
| Straw color | Config: color assigned to the shop |
| Straw width (detail view) | Thick if toppings present, thin if none |

---

### Stir Animation
On saving a new log entry, a brief celebratory animation plays: the straw swirls and the toppings and ice tumble and settle, as if the drink was just stirred. Plays once on save, not on subsequent views. Should feel cute and satisfying — the reward for logging.

---

## Visual Design Direction

Established across all three explorations:

**Both light and dark mode are supported.** The Procreate concept art used a light background; the Sheets tracker used a dark background — both looked great. The cup illustrations work in either context because the color comes from the drinks themselves, not the UI chrome.

**The palette is the drinks.** Warm ambers, milky creams, deep browns, occasional pops of matcha green, taro purple, and fruit pink — the visual character of the app is generated by the user's own log, not by the app's color scheme.

**Cup color language:** The cup body color is always the drink. The straw color is the shop — each store in your history gets its own color, so scanning a grid of cups you can read both what you drank and where you got it. This is what makes a wall of cups feel like a personal map, not just a color chart.

**Two cup density contexts:**
- *Macro (calendar/grid):* Dozens of tiny cups visible at once — the gestalt is a colorful mosaic. Individual detail matters less; overall color rhythm matters most.
- *Micro (detail view):* One cup, full screen — every layer, the ice, the foam, the bubble arrangement is rendered with care.

**Typography:** Personal and editorial — soft display font for section headers ("twenty twenty one", "a year in drinks ✨"), clean sans-serif for data. Avoid clinical or productivity-app fonts.

**Aesthetic:** A personal journal, not a productivity tool. Warm, collected, slightly nostalgic. The concept art caption said it best: *"Some concept art for a side project called ~ boba chronicles ~ . ✨"* — that's the exact register the app should live in.

---

## Are the Two Projects the Same Concept?

**Yes — they are two halves of the same idea**, explored independently:

| | `boba-chronicles` (GitHub) | Google Sheets Tracker |
|---|---|---|
| **Focus** | Visual / illustration layer | Data / analytics layer |
| **Strength** | Beautiful SVG cup rendering | Rich logging + year calendar |
| **Missing** | Any data storage or logging | Beautiful drink visualization |
| **Medium** | Browser (HTML/JS/SVG) | Google Sheets |

The iOS app is the synthesis: the Sheets tracker's data model and calendar Diary meet the GitHub project's cup illustration system, in a native mobile experience.

---

## iOS-Specific Considerations

- **Entry flow:** Quick-log from home screen via a floating + button. Pre-fill store and drink from recents. Only Drink + Date are required; everything else is optional.
- **Store field via Google Places:** Store selection uses the Google Places API (or MapKit local search as an Apple-native alternative) — the user searches for a shop name and picks from autocomplete results. This gives consistent naming, a Place ID for deduplication, full address, and coordinates. City is derived from place data automatically — no separate city field needed. Coordinates unlock a future **boba map** view showing every shop you've visited as pins.
- **Persistence:** SwiftData, local-only for v1. iCloud sync via CloudKit in v2.
- **Widgets:** A "today's drink" widget, or a mini calendar heatmap widget for the home screen.
- **Haptics:** Light haptic on cup illustration render; satisfying tap on diary cells.
- **Sharing:** Export a year-in-drinks image (like the Spotify Wrapped aesthetic) at year end.
- **Notifications:** Optional "time for boba?" reminder at a user-set time.

---

## Open Questions

- [x] **Multi-drink diary cells show one color with a count badge.** Defaults to the most recent drink's color, but the user can tap into the day and pin a different drink as the representative. Keeps the calendar macro view clean while preserving the full log.
- [x] **Minimum viable log entry: Drink + Date.** Store and Price are optional — useful when you remember them, never a blocker when you don't.
- [x] **The cup illustration renders live during logging.** As the user fills in each field, the cup updates in real time — pick a drink and the body color fills in, add a topping and bubbles appear, toggle milk and a pale layer appears, select iced and ice cubes populate. The illustration sits above the form, always visible, so logging feels like building your drink rather than filling out a form.
- [x] **Classification is part of the drink config**, not a per-entry field. Each drink has a default classification (Boba / Coffee) that the user can override, consistent with how color works.
- [x] **Local-only for v1 using SwiftData.** iCloud sync deferred to v2 — SwiftData makes that upgrade path straightforward when the time comes.
- [x] **Entries are editable after saving.** The log screen supports edit mode for any past entry. Date is also editable, allowing backdated logging.
- [x] **Diary supports multiple years.** A year selector at the top of the Diary screen lets the user browse past years. All years with logged entries are accessible.
- [x] **Toppings UI in the log form uses progressive dropdowns.** A single dropdown defaults to "None". Once a topping is selected, a + button appears to add a second dropdown. Same pattern for a third (max 3). Each dropdown can be reset to "None" which collapses subsequent ones. At the bottom of every dropdown list is a "New topping…" option that opens the topping editor inline — same editor as in Config. The same pattern applies to the drink and garnish selectors: "New drink…" and "New garnish…" open their respective editors without leaving the log form.
- [x] **Onboarding: empty diary with a prompt.** First launch lands on the Diary screen with a gentle "Log your first drink ✨" nudge. No intro screens — the app speaks for itself once there's data in it.
