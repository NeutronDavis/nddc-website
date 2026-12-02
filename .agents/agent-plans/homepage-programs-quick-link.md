# Homepage Quick Links — Add "Programs"

**Plan file:** `.agents/agent-plans/homepage-programs-quick-link.md`
**Created:** 2026-12-02
**Repo:** `C:\Users\user\Documents\Davis\NDDC-Website-2024`
**Target page:** `NDDC-Website-2024/Pages/Index.cshtml` (`/index`)

---

## 1. Summary (TL;DR)

Add a seventh quick-link card, **Programs**, to the icon quick-links section directly below the homepage hero. It links to `/WhatWeDo/Programs`.

To keep the layout balanced with seven cards:

- Insert **Programs** after **Projects** (thematically adjacent).
- Use the Material Symbols icon `handshake`.
- Change the desktop grid from six columns to:
  - `md:grid-cols-4` → two balanced rows on tablets (4 + 3).
  - `lg:grid-cols-7` → one row on desktop.

The mobile horizontal slider continues to work unchanged.

---

## 2. Current State

File: `NDDC-Website-2024/NDDC-Website-2024/Pages/Index.cshtml`, lines **235–283**.

The section currently has six cards:

| # | Label | Link | Icon |
|---|---|---|---|
| 1 | Our Mission | `/WhoWeAre/Vision` | `account_balance` |
| 2 | Our Leadership | `/WhoWeAre/Board` | `groups` |
| 3 | Projects | `/Services/ProjectDatabase/index` | `architecture` |
| 4 | Online Forms | `/Services/OnlineForms` | `description` |
| 5 | Tenders | `/Services/Tenders` | `campaign` |
| 6 | Empowerment | `/Services/Jobs` | `school` |

The grid wrapper currently uses:

```html
<div class="flex overflow-x-auto snap-x snap-mandatory gap-3 pb-3 md:pb-0 md:grid md:grid-cols-6 md:gap-4 no-scrollbar">
```

Each card uses the same class pattern:

```html
<a class="min-w-[140px] sm:min-w-[150px] md:min-w-0 flex-1 flex-shrink-0 snap-start bg-white rounded-xl p-4 sm:p-6 shadow-[0px_4px_20px_rgba(0,75,68,0.05)] border-b-4 border-transparent hover:border-[#006D37] transition-all duration-300 flex flex-col items-center text-center group"
   href="...">
    <div class="w-10 h-10 sm:w-12 sm:h-12 bg-surface-container rounded-full flex items-center justify-center mb-3 sm:mb-4 group-hover:bg-[#006D37]/10 transition-colors">
        <span class="material-symbols-outlined text-primary group-hover:text-[#006D37] text-xl sm:text-2xl">ICON</span>
    </div>
    <span class="font-label-sm text-xs sm:text-label-sm text-on-surface font-medium">LABEL</span>
</a>
```

---

## 3. Implementation Steps

### Step 1 — Adjust the grid wrapper

In `NDDC-Website-2024/NDDC-Website-2024/Pages/Index.cshtml`, replace:

```html
md:grid md:grid-cols-6 md:gap-4
```

with:

```html
md:grid md:grid-cols-4 lg:grid-cols-7 md:gap-4
```

The full wrapper becomes:

```html
<div class="flex overflow-x-auto snap-x snap-mandatory gap-3 pb-3 md:pb-0 md:grid md:grid-cols-4 lg:grid-cols-7 md:gap-4 no-scrollbar">
```

Why:

- `md:grid-cols-7` at 768px would make each card too narrow for the icon and labels.
- Four columns on tablet gives two balanced rows (4 + 3).
- Seven columns from `lg` (1024px) upward keeps all cards in one row.
- Mobile (< 768px) remains the existing horizontal slider.

### Step 2 — Insert the Programs card after Projects

Immediately after the Projects card (currently `<!-- Item 3 -->`, lines 253–259) and before `<!-- Item 4 -->` (Online Forms), insert:

```html
<!-- Programs -->
<a class="min-w-[140px] sm:min-w-[150px] md:min-w-0 flex-1 flex-shrink-0 snap-start bg-white rounded-xl p-4 sm:p-6 shadow-[0px_4px_20px_rgba(0,75,68,0.05)] border-b-4 border-transparent hover:border-[#006D37] transition-all duration-300 flex flex-col items-center text-center group"
   href="/WhatWeDo/Programs">
    <div class="w-10 h-10 sm:w-12 sm:h-12 bg-surface-container rounded-full flex items-center justify-center mb-3 sm:mb-4 group-hover:bg-[#006D37]/10 transition-colors">
        <span class="material-symbols-outlined text-primary group-hover:text-[#006D37] text-xl sm:text-2xl">handshake</span>
    </div>
    <span class="font-label-sm text-xs sm:text-label-sm text-on-surface font-medium">Programs</span>
</a>
```

Notes:

- Link is exactly `/WhatWeDo/Programs`, matching the public programme listing route.
- Label is **Programs** as requested.
- Icon `handshake` is a valid Material Symbol and fits the "programmes and interventions" context.
- Keep the existing card classes unchanged so the new card matches the others exactly.

### Step 3 — Renumber the card comments (cleanup)

Update the HTML comments so they remain sequential:

- Online Forms → `<!-- Item 5 -->`
- Tenders → `<!-- Item 6 -->`
- Empowerment → `<!-- Item 7 -->`

This is cosmetic but keeps the section readable.

---

## 4. Relevant Files

| Path | Action | Notes |
|---|---|---|
| `NDDC-Website-2024/NDDC-Website-2024/Pages/Index.cshtml` | Edit | Add the seventh card and update the grid wrapper. |
| `NDDC-Website-2024/NDDC-Website-2024/Pages/WhatWeDo/Programs.cshtml` | No change | Existing programme listing page; only linked. |
| `NDDC-Website-2024/NDDC-Website-2024/Pages/Index1.cshtml` | No change | Alternate/legacy homepage; out of scope. |

---

## 5. Verification

### Build

```powershell
dotnet build "C:\Users\user\Documents\Davis\NDDC-Website-2024\NDDC-Website-2024\NDDC-Website-2024.csproj" --nologo
```

### Manual checks

1. Open `/index`.
2. Confirm the quick-links section now shows **seven** cards:
   Our Mission, Our Leadership, Projects, **Programs**, Online Forms, Tenders, Empowerment.
3. Confirm the **Programs** card links to `/WhatWeDo/Programs` and the programme listing page loads.
4. Desktop ≥ 1024px: all seven cards appear in **one row**.
5. Tablet 768–1023px: cards appear in **two rows** (4 + 3), not squashed or overflowing.
6. Mobile < 768px: the horizontal slider works and the Programs card is reachable by scrolling.
7. Check that the new card has the same height, hover border, icon size, and text styling as the other six.
8. Confirm no horizontal page overflow at 360px, 768px, 1024px, and 1280px widths.

### Regression checks

- The other six quick links still navigate to their original URLs.
- The hero section and the section immediately below the quick links are unaffected.

---

## 6. Decisions & Non-Goals

### Decisions

- Label: **Programs** (exact user wording).
- Link: `/WhatWeDo/Programs`.
- Position: after **Projects**.
- Icon: `handshake`.
- Responsive grid: `md:grid-cols-4` + `lg:grid-cols-7`.

### Non-Goals

- No change to the programme listing/detail pages.
- No change to the CMS.
- No change to `Index1.cshtml`.
- No change to the hero carousel or other homepage sections.
- No new images/assets; uses an existing Material Symbols icon.

---

## 7. Approval

- [ ] Plan reviewed and approved.
- [ ] Execute now in this session or hand off to a fresh session.
- [ ] If executing, re-read this file first; it is the authoritative contract.
