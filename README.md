# Youtube — SwiftUI recreation

![BimBCaky8VfJvUWP](https://github.com/iamvikasraj/Youtube/assets/14306259/b8c6ba85-5da9-4777-afe5-352b3008bd71)

A design-engineered YouTube-style iOS shell in **SwiftUI**, built from Figma measurements and filled with real portfolio motion work.

Early clip: [x.com/Vraj247/status/1783440981083246637](https://x.com/Vraj247/status/1783440981083246637)

---

## Why this exists

Familiar products are the best teachers. You already know how YouTube *should* feel — so when spacing, chrome, or motion is off, you notice before you can name it.

This repo is a practice ground for that loop: **measure in Figma → prove in SwiftUI → fill with real content → fix what feels wrong.**

More process notes: [designengineer.ing](https://designengineer.ing)

---

## What’s in the app

| Tab | What you get |
| --- | --- |
| **Home** | Top nav, filter chips, Shorts shelf, long-form cards with cached first-frame thumbs |
| **Shorts** | Full-bleed vertical paging; only the active clip plays |
| **Create (`+`)** | Custom sheet (camera stage, modes, tool rail) — an action, not a fake fifth feed |
| **Subscriptions** | Channel strip, chips, Shorts shelf, portfolio feed |
| **You** | Profile (LinkedIn photo), History / Playlists shelves, menu rows, Premium block |

Shared chrome:

- Collapsing top header on Home / Subscriptions / You
- Bottom nav with Create as a sheet trigger
- Light tab-change motion (short upward offset, no crossfade)

Media comes from portfolio clips on [vry.works](https://vry.works) (Doctor On Demand, LinkedIn AI, ET Money, Zomato Weather, Contra, Notion AI, …).

---

## Stack

- SwiftUI (iOS)
- AVFoundation — Shorts playback + first-frame thumbnail cache
- Lottie — splash
- Figma as the source of truth for layout, icons, and spacing

Open `Youtube.xcodeproj` in Xcode, pick an iPhone simulator, run.

---

## Project map

```
Youtube/
├── App/           # ContentView, router, splash
├── Views/         # Home, Shorts, Channels (Subs), You, VideoView
├── Components/    # TopNav, BottomNav, Create sheet, collapsing header,
│                  # Shorts shelf, looping player, profile avatar
├── Models/        # FeedVideo (portfolio data + filters)
├── Theme/         # Colors, type, layout tokens
└── Assets.xcassets
```

---

## How to build something similar

A path that works if you’re a designer learning to ship in code:

1. **Scope one product language** — here: the mobile tab shell, not all of YouTube.
2. **Measure in Figma** on a real device width (e.g. 393). Write down gaps, radii, avatar sizes, shelf ratios.
3. **Ship chrome first** — top nav + bottom nav + one empty scroll.
4. **One perfect card**, then repeat the pattern.
5. **Add one signature interaction** — collapsing header, Shorts paging, or a Create sheet.
6. **Replace gray placeholders** with your own work so the UI feels emotionally true.
7. **Use it for five minutes** and fix only what broke your eye.

Icons: export the **24×24 frame**, not a stretched glyph. Empty space in the canvas is part of the design.

Feed thumbs: cache the **first frame once**. Don’t attach a looping player to every card — save playback for Shorts.

---

## Learnings

- **Recreation grades your taste.** Moodboards can hide bad systems; a clone can’t.
- **Chrome is the skeleton.** Dress navigation before decorating cards.
- **Motion should explain state** (collapse, active Short, tab swap) — not decorate.
- **Dummy content is a design choice.** Portfolio media changes how you judge layout.
- **Layout + media are craft.** `scaledToFill` without a fixed frame will blow up shelves.
- **Create is a verb.** Keep it a sheet/action so IA stays honest.

---

## Author

**Vikas Raj Yadav** — staff product designer / design engineer  
[designengineer.ing](https://designengineer.ing) · [vry.works](https://vry.works) · [@Vraj247](https://x.com/Vraj247)
