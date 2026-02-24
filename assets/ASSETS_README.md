# 22 BilliardCues — Assets Naming Guide

All images go into: `assets/images/`
Supported formats: `.png` (preferred) or `.jpg`

---

## Screen 1 — Splash (Loader)

| File name | What it is |
|-----------|-----------|
| `splash_bg.png` | Full-screen background (dark diagonal stripes, green/pink gradient) |
| `splash_logo.png` | App logo — "22 BilliardCues" text with billiard cues graphic |

---

## Screen 2 — Onboarding (3 slides)

| File name | What it is |
|-----------|-----------|
| `onboarding_1.png` | Slide 1 image — billiard table with "Reserve" sign |
| `onboarding_2.png` | Slide 2 image — gifts, bonuses, discount card on billiard table |
| `onboarding_3.png` | Slide 3 image — golden padlocks with trophies and billiard balls |

---

## Screen 3 — Main Menu

| File name | What it is |
|-----------|-----------|
| `menu_bg.png` | Full-screen dark background for main menu |
| `menu_logo.png` | Large logo — billiard cues crossed with "22" and "BilliardCues" text |

---

## Screen 4 — Promotions

| File name | What it is |
|-----------|-----------|
| `promo_double_break.png` | Promo banner — "Double Break" (second hour free) |
| `promo_iron_friday.png` | Promo banner — "Iron Friday" (discounts after 18:00 on Fridays) |
| `promo_night_glow.png` | Promo banner — "Night Glow" (discount for night games on weekdays) |
| `promo_table_for_two.png` | Promo banner — "Table for Two" (special price for couples) |

---

## Screen 5 — Price List

| File name | What it is |
|-----------|-----------|
| `pricelist_bg.png` | Background for price list screen (dark, billiard-themed) |

> No images per tariff — prices are shown as text rows.

---

## Screen 6 — Booking (Book a Table)

| File name | What it is |
|-----------|-----------|
| `booking_bg.png` | Background for booking form screen |

---

## Screen 7 — QR Code

| File name | What it is |
|-----------|-----------|
| `qr_bg.png` | Background for QR scanner / My QR screen |
| `qr_scan_frame.png` | Scan frame corners graphic (optional, can be drawn in code) |

---

## Screen 8 — Game Rules

| File name | What it is |
|-----------|-----------|
| `rules_bg.png` | Background for rules screen |

---

## Screen 9 — Tournaments

| File name | What it is |
|-----------|-----------|
| `tournaments_bg.png` | Background for tournaments screen |
| `tournament_1.png` | Image for first tournament (e.g., Amateur Pool Cup) |
| `tournament_2.png` | Image for second tournament (e.g., 22 Cues Snooker Open) |
| `tournament_3.png` | Image for third tournament (optional, 3rd event) |

---

## Screen 10 — Loyalty Card

| File name | What it is |
|-----------|-----------|
| `loyalty_bg.png` | Background for loyalty card screen |
| `loyalty_card.png` | The card graphic itself (gradient card with "22" logo, name, status) |

---

## Screen 11 — Live Score

| File name | What it is |
|-----------|-----------|
| `livescore_bg.png` | Background for live score screen |

---

## Screen 12 — Quests (Achievements)

| File name | What it is |
|-----------|-----------|
| `quests_bg.png` | Background for quests screen |

---

## Bottom Navigation Bar Icons

| File name | Screen |
|-----------|--------|
| `nav_promotions.png` | Promotions (tag icon) |
| `nav_tournaments.png` | Tournaments (calendar icon) |
| `nav_home.png` | Main Menu (home icon) |
| `nav_qr.png` | QR Code (QR icon) |
| `nav_profile.png` | Profile / Loyalty Card (person icon) |

> Active/inactive states: name them `nav_home_active.png` / `nav_home_inactive.png` if the designer provided two variants.

---

## Summary — Full File List

```
assets/images/
├── splash_bg.png
├── splash_logo.png
├── onboarding_1.png
├── onboarding_2.png
├── onboarding_3.png
├── menu_bg.png
├── menu_logo.png
├── promo_double_break.png
├── promo_iron_friday.png
├── promo_night_glow.png
├── promo_table_for_two.png
├── pricelist_bg.png
├── booking_bg.png
├── qr_bg.png
├── qr_scan_frame.png
├── rules_bg.png
├── tournaments_bg.png
├── tournament_1.png
├── tournament_2.png
├── tournament_3.png
├── loyalty_bg.png
├── loyalty_card.png
├── livescore_bg.png
├── quests_bg.png
├── nav_promotions.png
├── nav_tournaments.png
├── nav_home.png
├── nav_qr.png
└── nav_profile.png
```

---

## Notes

- All images should be exported at **3x resolution** (for iPhone Retina displays).
- Recommended dimensions for full-screen backgrounds: **390 × 844 px** (iPhone 14 base size, scaled up ×3 = **1170 × 2532 px**).
- Promo banners: roughly **360 × 200 px** (×3 = **1080 × 600 px**).
- Tournament images: roughly **120 × 80 px** (×3 = **360 × 240 px**).
- Logos and card graphics: export with transparent background (`.png`).
- Nav icons: **30 × 30 px** (×3 = **90 × 90 px**), transparent background.
