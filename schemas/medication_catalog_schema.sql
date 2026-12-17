-- Sihhiye Open Core — Country-Agnostic Offline Medication & Supplement Schema (SQLite)
-- License: MIT (Copyright 2026 Umut Cakici)
-- Purpose: Pluggable national registry adapter (e.g., TR TITCK, RS ALIMS, EU national lists)
-- Privacy: Designed for 100% on-device local storage with zero cloud sync.

CREATE TABLE IF NOT EXISTS catalog_meta (
  country_code      TEXT NOT NULL,          -- ISO-3166-1 alpha-2 (e.g., 'TR', 'RS')
  registry_name     TEXT NOT NULL,          -- e.g., 'TITCK', 'ALIMS'
  catalog_version   TEXT NOT NULL,
  published_at      TEXT NOT NULL,          -- ISO-8601 date
  source_attribution TEXT NOT NULL,
  PRIMARY KEY (country_code, registry_name)
);

-- Stable, country-scoped primary key (never relies on volatile row IDs)
CREATE TABLE IF NOT EXISTS products (
  product_key       TEXT PRIMARY KEY,       -- format: '<country>:<gtin14>:<normalized_root>'
  country_code      TEXT NOT NULL,
  item_kind         TEXT NOT NULL CHECK (item_kind IN ('medicine', 'supplement')),
  gtin14            TEXT,                   -- GS1 DataMatrix / barcode identifier
  approval_number   TEXT,                   -- Official national license / supplement approval ID
  brand_name        TEXT NOT NULL,
  dosage_form       TEXT,                   -- tablet, capsule, syrup, gel, inhaler, etc.
  strength_text     TEXT,
  active_ingredients TEXT,                  -- JSON array of standardized active substances
  has_official_leaflet INTEGER NOT NULL DEFAULT 0,
  updated_at        TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_products_gtin ON products(gtin14);
CREATE INDEX IF NOT EXISTS idx_products_country_kind ON products(country_code, item_kind);

-- Verbatim official leaflet excerpts powering quote-anchored safety badges (zero hallucinations)
CREATE TABLE IF NOT EXISTS leaflet_safety_quotes (
  quote_id          INTEGER PRIMARY KEY AUTOINCREMENT,
  product_key       TEXT NOT NULL REFERENCES products(product_key) ON DELETE CASCADE,
  badge_type        TEXT NOT NULL CHECK (badge_type IN ('food_timing', 'driving', 'pregnancy', 'interaction_note', 'storage')),
  language_code     TEXT NOT NULL,          -- e.g., 'tr', 'en', 'ku', 'sr', 'de'
  short_label       TEXT NOT NULL,          -- Plain-language 50-70+ badge label
  verbatim_quote    TEXT NOT NULL,          -- Exact regulatory sentence from official leaflet
  section_ref       TEXT NOT NULL,          -- Leaflet section reference
  verified_by_human INTEGER NOT NULL DEFAULT 0
);

CREATE INDEX IF NOT EXISTS idx_quotes_product ON leaflet_safety_quotes(product_key, language_code);
