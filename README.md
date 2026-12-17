# Sıhhiye Open Core

**Sovereign, Offline-First Medication Safety & Plain-Language Public Health Infrastructure for Older Adults (50–70+) and Multilingual Families**

[English](README.md) · [Türkçe](README.tr.md) · [Live Portfolio](https://umutcakici.github.io/portfolio/?lang=en) · [BİLGE 1B Benchmark](benchmarks/bilge_1b_pilot_2026-12-14.md) · [Open Catalog Schema](schemas/medication_catalog_schema.sql)

---

## Why This Exists

Millions of adults aged 50–70 already use smartphones daily without knowing what "AI" or "cloud sync" means. Yet commercial medication apps force account creation, harvest sensitive prescription histories, and lock basic safety features behind paywalls—while official drug leaflets remain trapped in dense regulatory text.

**Sıhhiye Open Core** is the open-source architecture, safety specification, catalog schema, and local-AI benchmark layer behind **Sıhhiye** (currently in private TestFlight beta v1.2.2 with **414/414 automated tests passing**, **23,137 official Turkish medicines**, and **10,525 package leaflets** indexed offline).

### Core Principles (Zero-Cloud, Zero-Surveillance)
- **Zero Cloud · Zero Accounts · Zero Tracking:** Medication lists, schedules, allergies, and notes stay strictly on the user's phone. Serverless family handoff works locally via **QR code and NFC tap** (`"Set up for a loved one"`).
- **Zero-Byte Offline Spoken Readout & Domain-Biased Voice Lookup:** On-device spoken readout (medicine name, time, remaining count, expiry date) with zero network traffic—plus a split-trust, zero-PHI vocabulary-biased voice drug lookup R&D track (1,000+ drug/ingredient lexicon locked to local BİLGE 1B verification so noisy speech never hallucinates an unverified drug).
- **Live Camera Medicine-Box Recognition ("What is this box?"):** Point-and-read printed medicine box recognition paired with native on-device cropping (`VisionKit` / `ML Kit`, `+0 MB`, `$0`), strictly prohibiting loose pill color/shape guessing and falling back to `"Couldn't verify — show your pharmacist"` whenever uncertain.
- **GPS-Private Duty Pharmacy Lookup:** Location coordinates never leave the phone; the device fetches only city-level public listings and computes nearest-pharmacy distance locally.
- **Deterministic Safety Gates (Zero Hallucinations):** Native on-device box cropping (`VisionKit` / `ML Kit`, `+0 MB`, `$0`), OCR, and GS1 DataMatrix verification reject uncertain matches (`"Couldn't verify — show your pharmacist"`) instead of guessing. Every simplified safety badge (food, driving, pregnancy) is anchored to a verbatim official leaflet quote, alongside active-ingredient interaction and allergy checks.
- **Clear Medicine vs. Supplement Separation:** Dietary supplements are strictly separated from licensed medicines with permanent warnings (`"Not a medicine · Dietary supplement · No official leaflet"`) and regulatory upper-limit references.
- **Built for Everyday, Low-End Phones & Underserved Languages:** Live **Turkish, English, and Kurdish (Kurmancî)** UI modules with offline human-recorded calm voice reminders for languages lacking mobile TTS, expanding via pluggable country registry adapters (Turkey → Serbia `ALIMS`, Balkans, European diaspora, Global South).

---

## In-App Screens & Permanent Design Language

Sıhhiye uses a **Warm Matte-Ceramic 3D** design language (calm warm-paper surfaces `#FAF6EE`, sage/earth accents, matte porcelain tactile pill icons, soft layered shadows) paired with a one-tap **WCAG AAA High-Contrast ("Clearer") mode** (`>= 7.02:1` text contrast, sharp vector fallback) designed specifically for 50–70+ readers.

| Warm Matte-Ceramic 3D (v2 Today) | WCAG AAA High-Contrast (v1.2.2 Live) | Human-in-the-Loop Box Confirm | Large-Text Official Leaflet |
|---|---|---|---|
| <img src="assets/v2_ceramic_today.jpg" width="210" alt="Sihhiye v2 Warm Matte-Ceramic 3D Today screen"> | <img src="assets/v1_2_high_contrast_today.png" width="210" alt="Sihhiye v1.2.2 High-Contrast Today screen"> | <img src="assets/v1_2_scan_confirm.png" width="210" alt="Sihhiye box verification confirmation screen"> | <img src="assets/v1_2_leaflet_large_text.png" width="210" alt="Sihhiye large-text official leaflet screen"> |

---

## Sovereign On-Device AI Benchmark (TÜBİTAK BİLGE 1B Pilot)

Tested locally on Apple Silicon (100% offline, zero cloud API calls) against 30 real licensed medicines and full regulatory leaflets (`2026-12-14`):

| Metric | Result |
|---|---|
| Indexing 30 full official leaflets (`Bilge-embedding-1B`, MLX 8-bit) | **2.28 seconds** |
| Plain-language Turkish search (15 everyday queries) | **Top-1: 86.7% (13/15)** · **Top-3: 93.3% (14/15)** · `23.1 ms/query` |
| Noisy Box/Prescription OCR → Official Registry Lock (15 valid + 5 invalid) | **100% match (15/15)** · **100% reject (5/5)** · **0 false positives** |
| Quote-anchored safety badges (food / driving / pregnancy) | **12 / 24 / 30** (each tied to verbatim leaflet sentence) |

Full reproducible table: [benchmarks/bilge_1b_pilot_2026-12-14.md](benchmarks/bilge_1b_pilot_2026-12-14.md).  
*Model attribution:* `Bilge ile geliştirilmiştir — https://bilge.gov.tr/license`

---

## Repository Contents

- [`schemas/medication_catalog_schema.sql`](schemas/medication_catalog_schema.sql) — Country-agnostic, offline SQLite schema separating licensed medicines, official leaflet quotes, dietary supplements, and multi-language labels.
- [`benchmarks/bilge_1b_pilot_2026-12-14.md`](benchmarks/bilge_1b_pilot_2026-12-14.md) — Sovereign local-AI OCR verification and plain-language search evaluation report.
- `assets/` — Sanitized in-app screenshots (zero personal or patient data).

---

## 12-Month Open-Core Roadmap (2027–2028)

1. **Q1:** Open-source offline catalog schema, GS1 + OCR verification engine with deterministic `"reject-when-uncertain"` gate, GPS-private duty-pharmacy distance module, and an open 100-photo real-world medicine box benchmark.
2. **Q2:** Sovereign local-AI quote-anchored simplification pipeline (1B–9B open models) with reproducible hallucination checks.
3. **Q3:** Field co-design with 40–60 adults aged 50–70 and family caregivers; open WCAG AAA elderly-first UI kit + community-recorded offline voice alerts (Kurdish Kurmancî, Turkish, German).
4. **Q4:** Country-adapter toolkit enabling rapid country-by-country expansion (starting with a Balkan / Serbia `ALIMS` adapter) and public governance docs.

---

## Public Data Advocacy & Non-Medical Boundary

- **Not a medical device:** Sıhhiye does not diagnose, prescribe, or recommend dosages. It simplifies official regulatory text and supports adherence with double-dose and expiry checks.
- **Official public-data requests:** Formal public-data access request filed with Turkey's Ministry of Health / TİTCK (`CİMER #2606598900`, Nov 2026), with follow-up requests prepared for official duty-pharmacy feeds and Ministry of Agriculture (`GGBS`) approved-supplement records.

## License

All specifications, schemas, benchmarks, and documentation in this repository are released under the [MIT License](LICENSE).  
*Attribution:* `Bilge ile geliştirilmiştir — https://bilge.gov.tr/license`
