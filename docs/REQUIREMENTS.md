# Sprouty – Requirements

Status: agreed in project interview on 2026-12-01. Changes to this document must be agreed with the project owner.

## 1. Vision

Sprouty is a garden and plant-tracking app for balconies, indoor plants, gardens and raised beds. Its core promise: **no information about a plant is ever lost again.** For every plant the user can trace its full history — sowing, pricking out, repotting, location moves, substrate, fertilizer, care and harvest — and compare across seasons which conditions produced the best growth and yield.

Origin: pot labels fell off; plants could only be identified by phenotype, and it was no longer known which substrate and fertilizer each plant had received.

**Differentiator vs. existing apps:** existing apps offer reminders or plant lists, but none keep a holistic, historical record (substrate mixes, fertilizer, moves, yields) that allows year-over-year comparison.

## 2. Framework

| Topic | Decision |
|---|---|
| Platform | Android first. iOS/Web possibly later → cross-platform stack |
| Tech stack | Flutter (Dart); local SQLite via Drift |
| Business | Commercial. Monetization model still open → architecture must allow gating premium features (cloud sync is a natural candidate) |
| Team | One developer (advanced) + Claude |
| Languages | App UI German + English from day one (i18n). Code, comments, docs in English |
| Quality | Automated tests (unit, widget, integration), GitHub Actions CI, strict linting |
| Legal | GDPR (DSGVO) applies; data minimization by design |
| Timeline | Open; quality over speed |

## 3. Data & storage architecture

- **Local-first:** the on-device Drift database is the single source of truth; the app is fully functional offline.
- **Sync-ready from day one** (cloud sync is a later, optional feature, e.g. Supabase EU or Firebase):
  - UUID primary keys (no auto-increment IDs)
  - Every record has `createdAt`, `updatedAt`, `deletedAt` (soft delete)
  - Photos stored as files, referenced by ID in the database
  - Repository layer encapsulates all data access; UI never touches the DB directly
- **Backup (MVP):** export/import of a complete backup file (database + photos).

## 4. Domain model (conceptual)

- **Location** – freely nestable tree with a type per node, e.g. Area (balcony, living room, garden) → Bed/Container (raised bed, pot Ø 40 cm) → Row/Spot. Containers have attributes such as diameter/volume.
- **Species** – care profile (light, watering, fertilizing, repotting, substrate preferences, hardiness, sowing/harvest windows). Source: bundled curated database (see §6) or user-created.
- **Plant** – an individual plant **or** a group with a count (e.g. 10 lettuce in a row). Groups can be split (e.g. when pricking out). Has species/variety, current location, current substrate.
- **Substrate** – tracked **per plant** (not per container), since plants in one bed may have different soil.
- **Materials library with inventory** – reusable entries for substrate mixes (e.g. "Mix A: 50 % coco, 30 % compost, 20 % perlite"), fertilizers and seeds, each with stock levels.
- **Event (history)** – timestamped entries per plant: sowing, germination, pricking out, repotting, moving, substrate change, fertilizing (product + amount), watering, pruning, pest/disease, harvest, note, photo. Events referencing materials deduct from inventory.
- **Harvest** – quantity (weight or count), photos, notes, rating (taste, health).
- **Reminder** – watering, fertilizing, repotting etc.
- **Label** – QR code / NFC tag linked to a plant or container.

## 5. MVP scope (version 1.0)

Detailed, binding feature specification: **[FEATURES.md](FEATURES.md)** (F1–F16). Overview:

1. **Inventory & history** – locations, plants (individual/group), materials library with inventory, complete event timeline per plant.
2. **Reminders** – intervals suggested from species data, adjustable per plant; local notifications.
3. **Weather-aware reminders** – e.g. postpone watering for outdoor plants after rain, frost warnings. Weather source: **Bright Sky** (DWD open data, free incl. commercial use, CC BY 4.0, attribution "Deutscher Wetterdienst" required, **Germany only**). Location entered manually as city/postcode — **no GPS**. Weather provider must be swappable behind an interface (e.g. Open-Meteo paid plan later for international users).
4. **QR + NFC labels** – generate printable QR labels, write/read NFC tags; scanning opens the plant/container with its history.
5. **Harvest & analysis** – record yields, photo timeline, notes/ratings; comparison analysis (e.g. yield by substrate, fertilizer, location, season).
6. **Backup export/import.**

## 6. Plant knowledge base

- **Own curated database, bundled with the app**, German + English, tailored to Central Europe; initially ~100–200 common vegetables, herbs, balcony and houseplants.
- Entries are compiled by Claude and **reviewed by the project owner** (gardener).
- Users can add and edit their own species.
- External plant APIs evaluated 2026-12-01 and rejected for now: Perenual (English/US-only; commercial use only on paid plans from $59.99/month; ToS forbids altering/derivative use and redistribution), Trefle (botanical, little care data), OpenFarm (shut down April 2025), Permapeople (non-commercial only). May be revisited as an optional add-on.

## 7. Later / undecided

- Cloud sync with optional account (likely premium)
- Graphical garden/balcony layout plan
- Photo-based plant identification – only if running costs are acceptable
- iOS / Web release
- Monetization model
- Design direction (no preference stated yet)
- Android package name (permanent after Play Store release); trademark/store availability of "Sprouty" not yet checked
- Further legal topics (imprint, privacy policy, business registration)

## 8. Privacy (GDPR) principles

- No account, no server, no tracking required for the MVP; all data stays on the device.
- Only outbound requests: weather data for a manually entered city/postcode.
- Privacy policy required for the Play Store regardless.
