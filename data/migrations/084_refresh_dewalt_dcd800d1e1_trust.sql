PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.dewalt.com/en-us/product/dcd800d1e1/20v-max-xr-brushless-cordless-12-drilldriver-kit', 'DEWALT DCD800D1E1 official product page', 'manufacturer', '2026-12-09'),
  ('https://www.dewalt.com/en-us/product/dcd800b/20v-max-xr-12-brushless-cordless-drilldriver-tool-only', 'DEWALT DCD800B official product page', 'manufacturer', '2026-12-09'),
  ('https://www.toolservicenet.com/en/p/DCD800B', 'DEWALT ServiceNet DCD800B Type 1 parts catalog', 'manufacturer', '2026-12-09'),
  ('https://assets.dewalt.com/GLOBALBOM/QU/DCD800B/1/Instruction_Manual/EN/NA229093_DCD800_DCD805_T1_NA.pdf', 'DEWALT DCD800 and DCD805 Type 1 instruction manual NA229093', 'manufacturer', '2026-12-09'),
  ('https://assets.dewalt.com/GLOBALBOM/QU/DCD800B/1/Exploded_Diagram/EN/DCD800.gif', 'DEWALT DCD800B Type 1 exploded diagram', 'manufacturer', '2026-12-09'),
  ('https://www.dewalt.com/en-us/support/warranty', 'DEWALT current warranty terms', 'manufacturer', '2026-12-09'),
  ('https://www.reddit.com/r/Dewalt/comments/1lbj28z/how_many_other_people_are_rocking_the_dcd800', 'DCD800 owner report after three years', 'owner-report', '2026-12-09'),
  ('https://www.reddit.com/r/Dewalt/comments/1gtj46k/ntd_i_finally_got_a_dcd800', 'DCD800 owner report after a couple of years of daily cabinet and millwork use', 'owner-report', '2026-12-09'),
  ('https://www.reddit.com/r/Dewalt/comments/1kp2tha/my_brand_new_drill_and_driver', 'DCD800 intermittent-operation report after just over two years', 'owner-report', '2026-12-09'),
  ('https://www.reddit.com/r/Dewalt/comments/1cfmgcn/dcd800', 'DCD800 owner use and early chuck-replacement reports', 'owner-report', '2026-12-09'),
  ('https://www.reddit.com/r/Dewalt/comments/1i0ti8r/will_the_dcd800_drill_be_upgraded_like_the_1007', 'DCD800 owner frozen-chuck report', 'owner-report', '2026-12-09'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC recall listing CSV', 'first-party', '2026-12-09'),
  ('https://www.amazon.com/dp/B00EOOZT5E', 'Amazon DCD800D1E1 exact-model destination', 'other', '2026-12-09')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd800d1e1');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.dewalt.com/en-us/product/dcd800d1e1/20v-max-xr-brushless-cordless-12-drilldriver-kit' AS url,
         'current exact kit identity, package contents, specifications, downloads, and product-specific warranty program' AS purpose
  UNION ALL SELECT 'https://www.dewalt.com/en-us/product/dcd800b/20v-max-xr-12-brushless-cordless-drilldriver-tool-only',
         'current DCD800 tool-body identity and specifications'
  UNION ALL SELECT 'https://www.toolservicenet.com/en/p/DCD800B',
         'current DCD800B Type 1 parts catalog, purchasability, and internally inconsistent stock snapshot'
  UNION ALL SELECT 'https://assets.dewalt.com/GLOBALBOM/QU/DCD800B/1/Instruction_Manual/EN/NA229093_DCD800_DCD805_T1_NA.pdf',
         'Type 1 operation, maintenance, safety, and service-routing instructions'
  UNION ALL SELECT 'https://assets.dewalt.com/GLOBALBOM/QU/DCD800B/1/Exploded_Diagram/EN/DCD800.gif',
         'Type 1 exploded diagram'
  UNION ALL SELECT 'https://www.dewalt.com/en-us/support/warranty',
         'current warranty terms and exclusions'
  UNION ALL SELECT 'https://www.reddit.com/r/Dewalt/comments/1lbj28z/how_many_other_people_are_rocking_the_dcd800',
         'anecdotal exact-model report after three years, with a worn chuck but continued operation'
  UNION ALL SELECT 'https://www.reddit.com/r/Dewalt/comments/1gtj46k/ntd_i_finally_got_a_dcd800',
         'anecdotal exact-model report after a couple of years of daily cabinet and millwork use'
  UNION ALL SELECT 'https://www.reddit.com/r/Dewalt/comments/1kp2tha/my_brand_new_drill_and_driver',
         'anecdotal exact-model intermittent-operation report after just over two years'
  UNION ALL SELECT 'https://www.reddit.com/r/Dewalt/comments/1cfmgcn/dcd800',
         'anecdotal exact-model use and early chuck-replacement reports'
  UNION ALL SELECT 'https://www.reddit.com/r/Dewalt/comments/1i0ti8r/will_the_dcd800_drill_be_upgraded_like_the_1007',
         'anecdotal exact-model frozen-chuck report'
  UNION ALL SELECT 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv',
         'bounded exact-term search of the current downloadable CPSC recall listing'
  UNION ALL SELECT 'https://www.amazon.com/dp/B00EOOZT5E',
         'exact commercial destination; automated retrieval reached Amazon validation and did not expose current price, rating, or availability'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'dewalt-dcd800d1e1';

UPDATE products
SET variant_notes = 'DCD800D1E1 is the U.S. kit containing one DCD800 drill/driver, one DCBP034 POWERSTACK battery, one DCB203 2Ah battery, one DCB112 charger, one kit bag, and one belt hook. It does not include an impact driver, despite that phrase in the current Amazon listing title.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'DEWALT currently identifies DCD800D1E1 as a DCD800 drill/driver kit with DCBP034 and DCB203 batteries, a DCB112 charger, bag, and belt hook; no impact driver is included. The current DCD800B Type 1 ServiceNet catalog exposes 26 entries and marks 25 purchasable, including the motor-and-switch assembly, transmission assembly, and chuck. All entries carry an in-stock status, but six purchasable rows report stock level zero, including the housing, compression spring, chuck, two labels, and bag; the non-purchasable charger row also reports zero. This is a volatile and internally inconsistent snapshot, not proof of complete or continued stock. Exact-model owner reports include three years of continued operation with a worn chuck, a couple of years of daily cabinet and millwork use without reported problems, intermittent operation after just over two years, and separate early or frozen chuck reports. These anecdotes do not establish representative service life or failure rate. The 10,157-row CPSC downloadable recall listing, current through November 25, 2026, returned no exact DCD800D1E1, DCD800B, or DCD800 text match; this bounded search is not safety clearance. Expected service life, representative failure rate, annual maintenance cost, repair economics, street price, and a buy-or-repair recommendation remain unverified.',
    last_reviewed_date = '2026-12-09'
WHERE slug = 'dewalt-dcd800d1e1';

UPDATE product_fields
SET raw_value = 'DEWALT identifies DCD800D1E1 as the U.S. 20V MAX XR brushless cordless 1/2-inch drill/driver kit containing one DCD800 drill/driver, one DCBP034 POWERSTACK battery, one DCB203 2Ah battery, one DCB112 charger, one kit bag, and one belt hook. The DCD800 body has 0-650 and 0-2,000 RPM speed settings, a 6.37-inch tool-head length, a 1/2-inch metal ratcheting chuck, and a three-position 70-lumen LED. No impact driver is included.',
    display_value = 'DCD800D1E1 drill/driver kit with two batteries and a DCB112 charger; DCD800 body has 0-650 / 0-2,000 RPM settings and a 6.37-inch head; no impact driver is included.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.dewalt.com/en-us/product/dcd800d1e1/20v-max-xr-brushless-cordless-12-drilldriver-kit'),
    verified_date = '2026-12-09',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd800d1e1')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The current exact DCD800B Type 1 ServiceNet catalog exposes 26 entries and marks 25 purchasable. Listed components include the housing, motor-and-switch assembly, transmission assembly, chuck, selector, LED light, belt hook, bag, battery, and charger. Every row carries an in-stock status, but six purchasable rows report stock level zero: housing, compression spring, chuck, rating label, label, and bag. The non-purchasable charger row also reports zero. This internally inconsistent snapshot does not prove checkout success, complete component coverage, future stock, or compatibility with every production revision.',
    display_value = 'Partial: Type 1 catalog exposes 26 entries and marks 25 purchasable, including motor-and-switch, transmission, and chuck assemblies; six purchasable rows report zero stock despite in-stock labels, so continued support is not guaranteed.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.toolservicenet.com/en/p/DCD800B'),
    verified_date = '2026-12-09',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd800d1e1')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'DEWALT publishes the NA229093 Type 1 DCD800 and DCD805 instruction manual covering operation, weekly clean-dry-air vent cleaning, mild-soap exterior cleaning, chuck and accessory procedures, battery care, and service routing. It directs repairs, maintenance, and adjustment to factory or authorized service and is not an owner-repair manual.',
    display_value = 'Official Type 1 operating and maintenance manual is available; it is not an owner-repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://assets.dewalt.com/GLOBALBOM/QU/DCD800B/1/Instruction_Manual/EN/NA229093_DCD800_DCD805_T1_NA.pdf'),
    verified_date = '2026-12-09',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd800d1e1')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'The Type 1 manual documents weekly clean-dry-air vent cleaning, mild-soap exterior cleaning, and ordinary chuck, accessory, battery, and charger procedures. Repairs, maintenance, and adjustment are routed to a DEWALT factory or authorized service center even though ServiceNet lists major assemblies.',
    display_value = 'Owner maintenance includes weekly air-vent cleaning and ordinary accessory care; repairs go to DEWALT factory or authorized service.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://assets.dewalt.com/GLOBALBOM/QU/DCD800B/1/Instruction_Manual/EN/NA229093_DCD800_DCD805_T1_NA.pdf'),
    verified_date = '2026-12-09',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd800d1e1')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'The exact kit page publishes a 3-year limited warranty, 1-year free service, and 90-day satisfaction guarantee. Current general terms cover defects due to faulty materials or workmanship for the original end-user purchaser, while normal wear, abuse, accessories, unauthorized repairs, unauthorized sellers, and proof requirements limit coverage.',
    display_value = '3-year limited warranty, 1-year free service, and 90-day money-back guarantee; current DEWALT terms and exclusions apply.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.dewalt.com/en-us/support/warranty'),
    verified_date = '2026-12-09',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd800d1e1')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-09',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd800d1e1')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-09',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd800d1e1')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.toolservicenet.com/en/p/DCD800B',
    repair_manual_available = 0,
    repair_manual_url = 'https://assets.dewalt.com/GLOBALBOM/QU/DCD800B/1/Instruction_Manual/EN/NA229093_DCD800_DCD805_T1_NA.pdf',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.toolservicenet.com/en/p/DCD800B'),
    verified_date = '2026-12-09'
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd800d1e1');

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
  '3-year limited warranty; 1-year free service; 90-day money-back guarantee.',
  'Faulty materials or workmanship for the original end-user purchaser; the first-year service contract covers maintenance and worn parts caused by normal use.',
  'Normal wear, tool abuse, accessories, unauthorized repair damage, and unauthorized-seller limitations apply; proof of purchase may be required.',
  s.id,
  '2026-12-09'
FROM products p
JOIN sources s ON s.url = 'https://www.dewalt.com/en-us/support/warranty'
WHERE p.slug = 'dewalt-dcd800d1e1'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-09'
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd800d1e1')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B00EOOZT5E?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '84');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-09');

COMMIT;
