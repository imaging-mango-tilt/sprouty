# Sprouty – Feature Specification (Version 1)

Status: agreed with the project owner on 2026-12-01. Basis for the data model. Complements [REQUIREMENTS.md](REQUIREMENTS.md) (framework, architecture, privacy).

Legend: **V1** = usable in the first release · **Model** = not in the V1 UI, but the data model provides for it now · **Later** = not planned yet.

---

## F1 Plants & life cycle (V1)

- A plant entry is an **individual plant or a group with a count** (e.g. 20 seedlings in a tray).
- Attributes: species (from plant database or user-defined), **variety**, **own nickname**, **origin** (seed batch · bought where/when · gift · propagated from plant X), **goals/notes** (free text), **tags** (free keywords, e.g. "Experiment 2027"), current location/container, current substrate, photos.
- **Life phases:** planned → sown → germinated → young plant → planted out → flowering → fruiting/harvest → dormant/overwintering. **Closing states:** harvested out, died, given away. Each phase change is a history event.
- **Splitting groups (pricking out):** new individual plants or sub-groups are split off and **inherit the full history** of the source group; the source count decreases. Losses ("3 did not germinate") are recorded as events.
- **Seasons:** plants can live across several years. Events and harvests are automatically assigned to a **season (calendar year)**; analyses work per season.

## F2 Locations & containers (V1)

- Freely nestable location tree: area (balcony, living room, garden) → bed/container → row/spot.
- **Location attributes:** indoor/outdoor (required, drives weather logic), light (sunny/partial shade/shade, optional compass direction), **rain-protected** (outdoor but rain does not count as watering), **heated/frost-free**, photo.
- **Container/bed attributes:** size (diameter or length × width, volume in litres — suggested from dimensions), material (clay, plastic, wood, fabric), drainage hole/saucer/water reservoir/self-watering.
- **Containers are reusable entities** that exist independently of plants (e.g. "Box no. 3" with its own QR label) and keep their own history.
- Light requirement of the species is compared with the location's light (hint on mismatch).

## F3 Materials library & inventory (V1)

- **Substrates — recipes and batches:** a recipe consists of components with percentages (e.g. 50 % coco, 30 % compost, 20 % perlite). A batch is mixed from a recipe ("Mix A, 40 l mixed on …"). Stock is tracked for **components and batches**; mixing a batch deducts components, potting deducts from the batch.
- **Fertilizers:** manufacturer/product name, N-P-K, type (organic/mineral; liquid/solid/slow-release), manufacturer dosage (e.g. 5 ml per 1 l — suggested when fertilizing), **price**.
- **Seeds:** variety, manufacturer/source, purchase date, best-before/germination viability, quantity; seeds link to the plants grown from them (origin).
- Stock units: l, kg, g, ml, pieces. Using a material in an event deducts stock.
- Price fields exist on all materials (**Model** for the later cost analysis).

## F4 History / events (V1)

- Timestamped events per plant (or per container/group, applied to all contained plants):
  sowing, germination, pricking out/splitting, repotting, moving, substrate change, fertilizing (product + amount), watering, pruning, phase change, **pest/disease** (see F5), harvest (see F9), measurement-free note, photo, loss, overwintering start/end.
- **Watering** is logged with one tap (timestamp only); amount optional.
- Events referencing materials deduct inventory.

## F5 Pests & diseases (V1)

- Event type "infestation": pest/disease (free text or from a list), severity, affected plants, photo.
- Follow-up: treatment (product/method, date) and outcome (resolved, improved, no effect, plant lost).
- Shown in the plant history and usable as a factor in analyses.

## F6 Propagation & lineage (V1, simple)

- A plant can have a **parent plant** (cutting, offshoot, own seed). Origin shows "propagated from plant X".
- Lineage tree view: **Later** (data already supports it).

## F7 Reminders, tasks & season planning (V1)

- Reminder types: watering, fertilizing, repotting, plus custom tasks.
- Intervals suggested from species data, adjustable per plant/group/container.
- **Completing a reminder creates the matching event automatically** (e.g. fertilizing with suggested fertilizer and dose; stock deducted).
- Actions: complete, **snooze** (e.g. tomorrow, in 3 days), **skip** (next date as scheduled).
- **One daily summary notification** ("Today: water 8 plants") instead of many single ones.
- **Season planning / to-dos:** planned sowings and tasks for the coming season; when done they become history events.
- **Batch actions:** complete or log for a whole location/container/row at once ("whole balcony watered").

## F8 Weather-aware reminders (V1, outdoor plants only)

Source: Bright Sky (DWD), location = manually entered city/postcode, Germany only (see REQUIREMENTS §5).
- **Rain → postpone watering:** from a threshold (default ≥ 5 mm) counts as watered for outdoor, non-rain-protected locations.
- **Heat → water more often:** from a threshold (default 28 °C) the watering interval is shortened.
- **Frost warning:** night frost forecast and frost-sensitive plants outdoors (not frost-free location) → warning.
- **Storm/heavy-rain warning:** hint to secure containers/young plants.
- Thresholds adjustable in settings. DWD attribution shown in the app.

## F9 Harvest (V1)

- Quantity as **weight and/or count** (unit depends on plant), photo, note.
- **Harvest quick capture:** several harvests in a row via scanning (harvest day on the balcony).
- Harvest value (€) field: **Model** for later cost analysis.
- Harvest rating (stars): not requested for V1.

## F10 Analysis (V1)

- **Yield by factor:** yield per plant grouped by substrate, fertilizer, location, container size or variety.
- **Season comparison:** same variety across years.
- **Timeline comparison:** two plants side by side — sowing, repotting, first flower, first harvest.
- **Yield overview:** total harvest per season, top plants, chart over time.

## F11 QR & NFC labels (V1)

- Labels point to a **plant/group or a container**. A container label shows all plants inside; a plant label moves with the plant when repotted.
- Print formats: **A4 label sheets** (PDF), **label printers** (Bluetooth/thermal; supported models to be decided), **plant-stake format** (narrow, for weatherproof film/laminate). Labels show **text next to the QR code** (name, variety, sowing date) so they are readable without a phone.
- NFC: write/read tags with the same link as the QR code.
- **Scanning opens the detail page with quick actions:** watered, fertilized, photo, note, harvest (→ quick capture).

## F12 Photos & time-lapse (V1)

- Photos stored **inside the app, compressed** (e.g. max. 2048 px), included in backups; originals may remain in the gallery.
- **Time-lapse view:** photos of a plant in chronological order as a growth sequence.

## F13 Overwintering (V1)

- Modelled as location move to a winter quarters + overwintering start/end events with conditions (temperature, light, watering) and outcome (survived/lost).
- Frost-free/heated locations count as winter quarters.

## F14 Plant knowledge base (V1)

- Bundled, curated DE/EN database covering **vegetables, herbs, balcony flowers/fruit, houseplants**.
- Per species: names DE/EN + botanical name, plant family, light, watering and fertilizing needs, substrate preference, repotting interval, hardiness/frost sensitivity, sowing/pre-growing/planting-out/harvest windows (Central Europe), **companion planting** (good/bad neighbours).
- **Companion planting (V1):** hint when plants in the same bed/container are good or bad neighbours.
- Users can add their own species and override values for their plants.

## F15 Calendar (V1)

- Shows **own plants, plans and due tasks** (not a general sowing calendar of all species).
- **Wish list "want to grow":** mark species; the app reminds when the sowing window starts.

## F16 Backup (V1)

- Export/import of a complete backup file (database + photos). See REQUIREMENTS §3.

---

## Later (data model prepares where noted)

| Feature | Model now? |
|---|---|
| Home-screen widget (due tasks) | – |
| Share care/vacation plan (PDF/list) | – |
| Cost & savings analysis | price fields on materials, harvest value |
| Reports / export (PDF season report, CSV) | – |
| Lineage tree view | parent plant reference |
| Growth measurements (height, pH, EC) | – (not selected) |
| Germination rate per seed batch | seed ↔ plant link exists |
| Crop rotation warnings | plant family + bed history exist |
| Cloud sync, graphical garden plan, photo plant ID | see REQUIREMENTS §7 |

## Open points

- App navigation / main sections → to be discussed in detail in the design step.
- Which label printers (brands/models) to support.
- Lists for pests/diseases (curated list vs. free text only).
