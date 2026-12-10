PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.makitatools.com/products/details/RF1101', 'Makita RF1101 official product page', 'manufacturer', '2026-12-10'),
  ('https://cdn.makitatools.com/apps/cms/doc/prod/RF1/71c406df-49e6-4f04-8ffa-2fe5cf660011_RF1101_IM.pdf', 'Makita RF1101 instruction manual', 'manufacturer', '2026-12-10'),
  ('https://cdn.makitatools.com/apps/cms/doc/prod/RF1/d592ab2b-3110-437b-b4b1-963239e0f331_RF1101_PB.pdf', 'Makita RF1101 parts breakdown', 'manufacturer', '2026-12-10'),
  ('https://cdn.makitatools.com/apps/PriceManagement/upload/Nov%202026%20Parts%20Price%20List_2026_11_16_0956AM.xlsx', 'Makita USA parts price list effective November 16 2026', 'manufacturer', '2026-12-10'),
  ('https://www.makitatools.com/service/warranty', 'Makita USA current warranty policy', 'manufacturer', '2026-12-10'),
  ('https://www.makitatools.com/service/directrepair', 'Makita Direct Repair', 'manufacturer', '2026-12-10'),
  ('https://www.sawdustzone.org/forum/discussions/project-related-discussions/52941-shelf-pin-jig/page2', 'RF1101 owner report after six or seven years', 'owner-report', '2026-12-10'),
  ('https://sawmillcreek.org/threads/warning-about-routers.274839/page-5', 'RF1101 seven-year speed-control report', 'owner-report', '2026-12-10'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC recall listing CSV', 'first-party', '2026-12-10'),
  ('https://www.amazon.com/dp/B00004YN3N', 'Amazon exact Makita RF1101 destination', 'other', '2026-12-10')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-rf1101');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.makitatools.com/products/details/RF1101' AS url,
         'current exact-model identity, package boundary, specifications, construction, and linked documentation' AS purpose
  UNION ALL SELECT 'https://cdn.makitatools.com/apps/cms/doc/prod/RF1/71c406df-49e6-4f04-8ffa-2fe5cf660011_RF1101_IM.pdf',
         'exact-model operation, safety, carbon-brush maintenance, and authorized-service instructions'
  UNION ALL SELECT 'https://cdn.makitatools.com/apps/cms/doc/prod/RF1/d592ab2b-3110-437b-b4b1-963239e0f331_RF1101_PB.pdf',
         'exact-model 65-identifier parts breakdown'
  UNION ALL SELECT 'https://cdn.makitatools.com/apps/PriceManagement/upload/Nov%202026%20Parts%20Price%20List_2026_11_16_0956AM.xlsx',
         'November 2026 comparison against the exact breakdown: 49 identifiers present, 44 unstarred, five marked discontinued, four of those with alternatives, and 16 absent; not live-stock or checkout proof'
  UNION ALL SELECT 'https://www.makitatools.com/service/warranty',
         'current one-year general-product warranty and exclusions'
  UNION ALL SELECT 'https://www.makitatools.com/service/directrepair',
         'current factory repair path, estimate option, and warranty-cost boundary'
  UNION ALL SELECT 'https://www.sawdustzone.org/forum/discussions/project-related-discussions/52941-shelf-pin-jig/page2',
         'anecdotal RF1101 report after six or seven years describing smooth and accurate plunge action without slop'
  UNION ALL SELECT 'https://sawmillcreek.org/threads/warning-about-routers.274839/page-5',
         'retrievable discussion preserving an anecdotal RF1101 speed-surging report after seven years and suspected controller failure'
  UNION ALL SELECT 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv',
         'bounded exact-term search of the current downloadable CPSC recall listing'
  UNION ALL SELECT 'https://www.amazon.com/dp/B00004YN3N',
         'current exact RF1101 commercial destination; no price, rating, or availability claim'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'makita-rf1101';

UPDATE products
SET variant_notes = 'RF1101 is the standalone U.S. fixed-base package with the RF1101 motor, 1/4-inch and 1/2-inch collets, and wrenches. It is not RF1101KIT2, the separate kit that adds a plunge base. The current product page still contains a conflicting Base: Plunge specification line, so that line is not treated as package evidence.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'Makita currently identifies RF1101 as a corded fixed-base router with an 11-amp motor, 8,000 to 24,000 RPM variable speed, soft start, electronic speed control, aluminum motor housing, all-ball-bearing construction, externally accessible brushes, and 1/4-inch and 1/2-inch collets. The standalone package includes both collets and wrenches; RF1101KIT2 is the separate package that adds a plunge base, despite a conflicting Base: Plunge line on the current RF1101 page. The exact parts breakdown exposes 65 unique identifiers. Makita USA''s price list effective November 16, 2026 matches 49 of those identifiers: 44 are unstarred, five are marked discontinued, four of the five name alternatives, and 16 breakdown identifiers are absent. The workbook is a dated catalog and price-list snapshot, not proof of live stock, successful checkout, revision compatibility, or future supply. The manual documents regular inspection and paired replacement of the externally accessible carbon brushes, while directing every other repair, maintenance task, or adjustment to Makita Authorized or Factory Service Centers. Direct Repair remains available with no user cost for covered warranty work and an estimate option for non-warranty repairs. Current general warranty terms provide one year against defects in workmanship and materials from original purchase, subject to normal-wear, attempted-repair, abuse, misuse, improper-maintenance, improper-operation, and alteration exclusions; the prior 30-day guarantee language is not retained because the current warranty page does not publish it. Exact-model owner evidence remains mixed and anecdotal: one owner reported a six- or seven-year-old RF1101 with smooth and accurate plunge action and no slop, while a separate preserved report describes speed surging after seven years and suspected controller trouble. These reports do not establish representative service life or failure rate. The 10,157-row CPSC downloadable recall listing, current through November 25, 2026, returned no exact RF1101, B00004YN3N, or 088381032568 text match; this bounded search is not safety clearance. Expected service life, representative failure rate, annual maintenance cost, repair economics, street price, and a buy-or-repair recommendation remain not yet verified.',
    expected_service_life_basis = 'Not yet verified. The accepted exact-model evidence consists of one six- or seven-year positive owner report and one seven-year speed-control failure report rather than controlled workload, complete repair history, or representative sampling.',
    last_reviewed_date = '2026-12-10'
WHERE slug = 'makita-rf1101';

UPDATE product_fields
SET raw_value = 'RF1101 is a corded fixed-base router with an 11-amp motor, 2-1/4 maximum horsepower, 8,000 to 24,000 RPM variable speed, soft start, electronic speed control, aluminum motor housing, all-ball-bearing construction, externally accessible brushes, and 1/4-inch and 1/2-inch collets. The standalone package includes both collets and wrenches; RF1101KIT2 separately adds a plunge base.',
    display_value = 'RF1101 fixed-base 11-amp router with 8,000-24,000 RPM variable speed, soft start, and 1/4-inch and 1/2-inch collets; RF1101KIT2 is the separate plunge-base kit.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.makitatools.com/products/details/RF1101'),
    verified_date = '2026-12-10',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-rf1101')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The exact RF1101 parts breakdown exposes 65 unique identifiers for electrical, structural, control, bearing, brush, collet, cord, and hardware components. Makita USA''s price list effective November 16, 2026 matches 49 of those identifiers: 44 are unstarred, five are marked discontinued, four discontinued rows name alternatives, and 16 breakdown identifiers are absent. This dated workbook does not prove live stock, successful checkout, compatibility with every production revision, or future supply.',
    display_value = 'Partial: the exact breakdown has 65 identifiers; the November 2026 U.S. workbook matches 49, with 44 unstarred, five marked discontinued, four alternatives, and 16 absent. It is not live-stock or checkout proof.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/PriceManagement/upload/Nov%202026%20Parts%20Price%20List_2026_11_16_0956AM.xlsx'),
    verified_date = '2026-12-10',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-rf1101')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'Makita publishes an RF1100, RF1101, RD1100, and RD1101 operating and safety manual. It documents regular inspection and paired replacement of the externally accessible carbon brushes, but it directs every other repair, maintenance task, or adjustment to Makita Authorized or Factory Service Centers and is not a component-repair manual.',
    display_value = 'Official operating manual documents paired carbon-brush replacement; it is not a component-repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/cms/doc/prod/RF1/71c406df-49e6-4f04-8ffa-2fe5cf660011_RF1101_IM.pdf'),
    verified_date = '2026-12-10',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-rf1101')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owners can inspect and replace both externally accessible carbon brushes together using the documented procedure. The manual routes every other repair, maintenance task, or adjustment to Makita Authorized or Factory Service Centers. Makita Direct Repair remains available; covered warranty repairs cost the user nothing, while non-warranty work can be estimated before authorization.',
    display_value = 'User-serviceable for paired carbon brushes; other work routes to authorized or factory service, including Makita Direct Repair.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/cms/doc/prod/RF1/71c406df-49e6-4f04-8ffa-2fe5cf660011_RF1101_IM.pdf'),
    verified_date = '2026-12-10',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-rf1101')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'Makita''s current general-product warranty covers defects in workmanship and materials for one year from original purchase and may provide repair or replacement after inspection. Repairs made or attempted by others, normal wear and tear, abuse, misuse, improper maintenance or operation, and alterations are excluded. The current warranty page does not publish the previously recorded 30-day guarantee.',
    display_value = '1-year general-product limited warranty; normal wear, attempted repair, abuse, misuse, improper maintenance or operation, and alterations are excluded.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.makitatools.com/service/warranty'),
    verified_date = '2026-12-10',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-rf1101')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-10',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-rf1101')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-10',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-rf1101')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://cdn.makitatools.com/apps/PriceManagement/upload/Nov%202026%20Parts%20Price%20List_2026_11_16_0956AM.xlsx',
    repair_manual_available = 0,
    repair_manual_url = 'https://cdn.makitatools.com/apps/cms/doc/prod/RF1/71c406df-49e6-4f04-8ffa-2fe5cf660011_RF1101_IM.pdf',
    serviceability = 'user-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/PriceManagement/upload/Nov%202026%20Parts%20Price%20List_2026_11_16_0956AM.xlsx'),
    verified_date = '2026-12-10'
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-rf1101');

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
  '2026-12-10'
FROM products p
JOIN sources s ON s.url = 'https://www.makitatools.com/service/warranty'
WHERE p.slug = 'makita-rf1101'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-10'
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-rf1101')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B00004YN3N?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '85');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-10');

COMMIT;
