# Sıhhiye × TÜBİTAK BİLGE 1B Offline Pilot Benchmark (2026-12-14)

**Mandatory License Attribution:** `Bilge ile geliştirilmiştir — https://bilge.gov.tr/license`  
**Scope:** 30 licensed Turkish medicines and full official package leaflets (`KT`), evaluated 100% locally on Apple Silicon (zero cloud calls, zero patient data).

## Summary Metrics

| Evaluation Task | Sample Size | Result |
|---|---|---|
| Full leaflet indexing (`Bilge-embedding-1B`, MLX 8-bit) | 30 official leaflets | **2.28 s** total |
| Plain-language Turkish semantic search | 15 everyday symptom/drug queries | **Top-1: 86.7% (13/15)** · **Top-3: 93.3% (14/15)** · `23.1 ms/query` |
| Noisy Box/Prescription OCR → Official Registry Verification | 15 valid noisy + 5 invalid/fake | **100.0% match (15/15)** · **100.0% reject (5/5)** · **0 false positives** |
| Quote-anchored safety badges (food / driving / pregnancy) | 30 official leaflets | **12 / 24 / 30** (every badge locked to verbatim regulatory text) |

## Deterministic Safety Gate Samples (Noisy OCR → Registry Lock)

| Noisy OCR Input | Expected | Engine Decision |
|---|---|---|
| `PAR0L 10 MG/ML 1NFUZY0N` | match | Matched official record (`PAROL 10 MG/ML`) |
| `AUGMENT1N 500 MG/125 MG` | match | Matched official record (`AUGMENTIN 500 MG/125 MG`) |
| `C0RASP1N 100 MG ENTER1K` | match | Matched official record (`CORASPIN 100 MG`) |
| `EUTHYR0X 100 MCG TABLET,` | match | Matched official record (`EUTHYROX 100 MCG`) |
| `BELOC ZOK 9999 MG` *(invalid dose)* | reject | Rejected (`dose_mismatch: 9999 mg`) |
| `MUCIZE BITKISEL KAPSUL 999 MG` *(unlicensed)* | reject | Rejected (`low_brand_similarity`) |
| `KIRMIZI YUVARLAK HAP` *(ambiguous)* | reject | Rejected (`low_brand_similarity`) |
| `OKUNAMAYAN EL YAZISI` *(unreadable)* | reject | Rejected (`low_brand_similarity`) |

## Known Limitations (Transparent Reporting)
- Current OCR benchmark uses synthetically degraded medicine strings; Q1 of the Fellowship builds a 100-photo real-world medicine-box gold test set across low-end smartphone cameras.
- Handwritten doctor prescriptions are explicitly out of scope for standalone OCR; only printed boxes, GS1 DataMatrix codes, and printed e-prescriptions are verified.
