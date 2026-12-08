PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.makitatools.com/products/details/MAC210Q', 'Makita exact MAC210Q product page', 'manufacturer', '2026-12-08'),
  ('https://cdn.makitatools.com/apps/cms/doc/prod/MAC/79423a15-98e1-4185-b52b-d513cfbf30ec_MAC100Q_IM.pdf', 'Makita MAC100Q MAC210Q MAC320Q instruction manual', 'manufacturer', '2026-12-08'),
  ('https://www.makita.ca/data/upload/parts_breakdown/MAC210Q%20-%20JUN2025.pdf', 'Makita MAC210Q parts list dated May 29 2025', 'manufacturer', '2026-12-08'),
  ('https://cdn.makitatools.com/apps/PriceManagement/upload/Oct%202026%20Parts%20Price%20List_2026_10_16_0637AM.xlsx', 'Makita USA parts price list effective October 15 2026', 'manufacturer', '2026-12-08'),
  ('https://www.makitatools.com/service/warranty', 'Makita USA current warranty policy', 'manufacturer', '2026-12-08'),
  ('https://makitatools.com/company/press-releases/2020/makita-launches-new-quiet-series-electric-air-compressors', 'Makita Quiet Series compressor launch announcement dated May 2020', 'manufacturer', '2026-12-08'),
  ('https://www.reddit.com/r/Makita/comments/17deniq/choosing_between_compressors', 'Exact-model MAC210Q owner workload report without ownership duration', 'owner-report', '2026-09-21'),
  ('https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=MAC210Q', 'SaferProducts exact-title MAC210Q recall API query', 'other', '2026-12-08'),
  ('https://www.amazon.com/dp/B084GYHQFY', 'Amazon exact Makita MAC210Q destination', 'other', '2026-12-08')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-mac210q');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.makitatools.com/products/details/MAC210Q' AS url,
         'current exact-model identity, specifications, applications, dimensions, and current product-page weight' AS purpose
  UNION ALL SELECT 'https://cdn.makitatools.com/apps/cms/doc/prod/MAC/79423a15-98e1-4185-b52b-d513cfbf30ec_MAC100Q_IM.pdf',
         'exact-family operating manual covering MAC210Q specifications, duty-cycle boundary, maintenance, troubleshooting, and authorized-service route'
  UNION ALL SELECT 'https://www.makita.ca/data/upload/parts_breakdown/MAC210Q%20-%20JUN2025.pdf',
         'exact-model parts breakdown dated May 29 2025 covering structural, pneumatic, electrical, and pump components'
  UNION ALL SELECT 'https://cdn.makitatools.com/apps/PriceManagement/upload/Oct%202026%20Parts%20Price%20List_2026_10_16_0637AM.xlsx',
         'October 2026 Makita USA price-list snapshot with 29 MAC210Q-labeled REG entries; not live inventory or checkout proof'
  UNION ALL SELECT 'https://www.makitatools.com/service/warranty',
         'current one-year general-product warranty and exclusions'
  UNION ALL SELECT 'https://makitatools.com/company/press-releases/2020/makita-launches-new-quiet-series-electric-air-compressors',
         'manufacturer launch timing for the MAC210Q Quiet Series family'
  UNION ALL SELECT 'https://www.reddit.com/r/Makita/comments/17deniq/choosing_between_compressors',
         'September 2026 capture of an exact-model owner workload report without purchase date or ownership duration; current Reddit retrieval was blocked'
  UNION ALL SELECT 'https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=MAC210Q',
         'exact-title recall API query returned an empty JSON array on December 8 2026; not universal safety clearance'
  UNION ALL SELECT 'https://www.amazon.com/dp/B084GYHQFY',
         'current exact MAC210Q commercial destination; no price, rating, or availability claim'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'makita-mac210q';

UPDATE products
SET variant_notes = 'MAC210Q identifies the U.S. 120V, 1 HP, 2-gallon oil-free Quiet Series compressor package with one universal coupler. Keep it separate from the 1-gallon MAC100Q, 3-gallon MAC320Q, and renewed MAC210Q-R condition. Current manufacturer documents conflict on weight: the product page lists 44 pounds while the instruction manual lists 45.2 pounds.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'Makita currently identifies MAC210Q as a 120V, 1 HP, 2-gallon oil-free Quiet Series compressor rated at 2 CFM at 90 PSI, 135 PSI maximum pressure, and 60 dBA. Current manufacturer documents conflict on weight: the product page lists 44 pounds while the instruction manual lists 45.2 pounds, so this record preserves both. The exact-model parts list dated May 29, 2025 names the motor assembly, reed-valve head, piston ring, air filter, check valve, switch, power cord, capacitor, tank, safety valve, regulator, gauges, coupler, and drain valve. Makita USA''s price list effective October 15, 2026 contains 29 entries whose descriptions explicitly name MAC210Q and marks them REG, including the motor, switch, power cord, capacitor, check valve, air filter, regulator, and tank. That dated price-list presence does not prove live stock, successful checkout, compatibility across every production revision, or future supply. The manual documents tank draining after each use, air-filter inspection, safety-valve checks, leak checks, yearly intake, exhaust, and check-valve inspection, a maximum 50 percent duty cycle, and an authorized-service route for abnormal operation and repair. The current warranty remains one year from original purchase for general Makita products, subject to exclusions. A previously captured exact-model owner report describes driving close to 3,500 framing nails while finishing a basement and successful trim-nailer use but provides no ownership duration; current Reddit retrieval was blocked, and the renewed-product page previously used as a one-year owner source no longer exposes that specific report, so it has been removed from current attribution. A bounded current search found no retrievable qualifying multi-year exact-model owner history. The exact-title SaferProducts query returned an empty JSON array on December 8, 2026, which is not safety clearance. Expected service life, representative failure rate, annual maintenance cost, repair economics, street price, and a Buy-It-for-Life recommendation remain not yet verified.',
    expected_service_life_basis = 'Not yet verified. The accepted exact-model owner evidence is a workload report covering close to 3,500 framing nails without purchase date, ownership duration, controlled workload, complete repair history, or representative sampling; no retrievable qualifying multi-year exact-model owner history was found in the current bounded search.',
    last_reviewed_date = '2026-12-08'
WHERE slug = 'makita-mac210q';

UPDATE product_fields
SET raw_value = 'MAC210Q is the current U.S. 120V Quiet Series compressor with a 1 HP induction motor, 2-gallon oil-free dual-piston pump, 2 CFM at 90 PSI, 135 PSI maximum pressure, 60 dBA rating, and one universal coupler. Current manufacturer documents conflict on weight: the product page lists 44 pounds while the instruction manual lists 45.2 pounds.',
    display_value = 'MAC210Q: 120V, 1 HP, 2-gallon oil-free compressor rated at 2 CFM at 90 PSI, 135 PSI maximum, and 60 dBA. The product page lists 44 pounds while the manual lists 45.2 pounds, an unresolved documentation conflict.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.makitatools.com/products/details/MAC210Q'),
    verified_date = '2026-12-08',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-mac210q')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'Makita publishes an exact-model parts list dated May 29, 2025 covering the motor assembly, reed-valve head, piston ring, air-filter set, check valve, switch, power cord, capacitor, tank, safety valve, regulator, gauges, coupler, and drain valve. Makita USA''s price list effective October 15, 2026 contains 29 entries whose descriptions explicitly name MAC210Q and marks them REG. This is a dated catalog and price-list snapshot, not proof of live inventory, successful checkout, every production revision, or future supply.',
    display_value = 'Partial: the May 2025 exact-model list covers the motor, reed-valve head, piston ring, tank, check valve, controls, and fittings; the October 2026 U.S. price list has 29 MAC210Q-labeled REG entries, but REG does not prove live stock or checkout.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/PriceManagement/upload/Oct%202026%20Parts%20Price%20List_2026_10_16_0637AM.xlsx'),
    verified_date = '2026-12-08',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-mac210q')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'Makita publishes an instruction manual explicitly covering MAC210Q operation, setup, tank draining, air-filter care, safety-valve and check-valve inspection, routine maintenance, troubleshooting, and storage. It directs abnormal operation and repairs to authorized service and is not a component-repair manual.',
    display_value = 'Official operating, maintenance, and troubleshooting documentation covers MAC210Q; it is not a component-repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/cms/doc/prod/MAC/79423a15-98e1-4185-b52b-d513cfbf30ec_MAC100Q_IM.pdf'),
    verified_date = '2026-12-08',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-mac210q')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owner procedures include draining the tank daily or after each use, keeping the air filter clean, manually checking safety valves, inspecting air lines and fittings for leaks, checking the pump intake and exhaust valves and the check valve yearly, and keeping fasteners tight. The manual limits operation to no more than a 50 percent duty cycle and routes abnormal operation and repairs to Makita authorized service.',
    display_value = 'User-maintainable for tank draining after each use, air-filter care, safety-valve and leak checks, and yearly pump and check-valve inspection, within a 50% duty cycle; repairs route to authorized service.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/cms/doc/prod/MAC/79423a15-98e1-4185-b52b-d513cfbf30ec_MAC100Q_IM.pdf'),
    verified_date = '2026-12-08',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-mac210q')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'Makita covers general products against defects in workmanship and materials for one year from original purchase and may repair or replace after inspection. Repairs made or attempted by others, normal wear and tear, abuse, misuse, improper maintenance or operation, and alterations are excluded under current terms.',
    display_value = '1-year general-product limited warranty from original purchase; normal wear, unauthorized repair, abuse, misuse, improper maintenance or operation, and alterations are excluded.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.makitatools.com/service/warranty'),
    verified_date = '2026-12-08',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-mac210q')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-08',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-mac210q')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-08',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-mac210q')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://cdn.makitatools.com/apps/PriceManagement/upload/Oct%202026%20Parts%20Price%20List_2026_10_16_0637AM.xlsx',
    repair_manual_available = 0,
    repair_manual_url = 'https://cdn.makitatools.com/apps/cms/doc/prod/MAC/79423a15-98e1-4185-b52b-d513cfbf30ec_MAC100Q_IM.pdf',
    serviceability = 'user-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/PriceManagement/upload/Oct%202026%20Parts%20Price%20List_2026_10_16_0637AM.xlsx'),
    verified_date = '2026-12-08'
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-mac210q');

INSERT INTO warranties (
  product_id,
  warranty_length,
  warranty_coverage,
  warranty_exclusions,
  source_id,
  verified_date
)
SELECT
  p.id,
  '1-year general-product limited warranty.',
  'Defects in workmanship and materials from the date of original purchase; Makita may repair or replace after inspection.',
  'Repairs made or attempted by others, normal wear and tear, abuse, misuse, improper maintenance or operation, and alterations are excluded; current Makita terms apply.',
  s.id,
  '2026-12-08'
FROM products p
JOIN sources s ON s.url = 'https://www.makitatools.com/service/warranty'
WHERE p.slug = 'makita-mac210q'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-08'
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-mac210q')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B084GYHQFY?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '83');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-08');

COMMIT;
