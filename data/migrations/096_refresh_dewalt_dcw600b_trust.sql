PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.dewalt.com/en-us/product/dcw600b/20v-max-xr-brushless-cordless-compact-router-tool-only', 'DEWALT DCW600B official product page', 'manufacturer', '2026-12-22'),
  ('https://www.toolservicenet.com/en/Dewalt/WOODWORKING/ROUTERS/p/DCW600B-CA_1', 'DEWALT ServiceNet DCW600B-CA Type 1 parts catalog', 'manufacturer', '2026-12-22'),
  ('https://assets.dewalt.com/GLOBALBOM/QU/DCW600B/1/Instruction_Manual/EN/NA115327_DCW600_JUL22.pdf', 'DEWALT DCW600 Type 1 instruction manual NA115327', 'manufacturer', '2026-12-22'),
  ('https://assets.dewalt.com/GLOBALBOM/QU/DCW600B/1/Exploded_Diagram/EN/EA025823.gif', 'DEWALT DCW600B Type 1 exploded diagram EA025823', 'manufacturer', '2026-12-22'),
  ('https://www.dewalt.com/support/warranty', 'DEWALT current warranty support', 'manufacturer', '2026-12-22'),
  ('https://yo.asmbly.org/t/compact-router-broken-replacement/15448', 'Asmbly shared-shop DCW600 failure report', 'owner-report', '2026-12-22'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC downloadable recall listing', 'first-party', '2026-12-22'),
  ('https://www.amazon.com/dp/B07KSRTDML', 'Amazon exact DEWALT DCW600B destination', 'other', '2026-12-22'),
  ('https://r.jina.ai/http://www.amazon.com/dp/B07KSRTDML', 'Current Amazon B07KSRTDML DCW600B text readback', 'other', '2026-12-22')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcw600b');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.dewalt.com/en-us/product/dcw600b/20v-max-xr-brushless-cordless-compact-router-tool-only' AS url,
         'current exact tool-only package, included fixed base and wrench, features, and warranty statement' AS purpose
  UNION ALL SELECT 'https://www.toolservicenet.com/en/Dewalt/WOODWORKING/ROUTERS/p/DCW600B-CA_1',
         'current Type 1 catalog with 46 service-part rows and internally inconsistent stock fields'
  UNION ALL SELECT 'https://assets.dewalt.com/GLOBALBOM/QU/DCW600B/1/Instruction_Manual/EN/NA115327_DCW600_JUL22.pdf',
         'Type 1 speed range, collet, owner maintenance, adjustments, and authorized-service boundary'
  UNION ALL SELECT 'https://assets.dewalt.com/GLOBALBOM/QU/DCW600B/1/Exploded_Diagram/EN/EA025823.gif',
         'Type 1 exploded diagram'
  UNION ALL SELECT 'https://www.dewalt.com/support/warranty',
         'current original-purchaser, authorized-seller, proof-of-purchase, coverage, and exclusion terms'
  UNION ALL SELECT 'https://yo.asmbly.org/t/compact-router-broken-replacement/15448',
         'bounded shared-shop duration, workload, seized-spindle, and difficult-disassembly report'
  UNION ALL SELECT 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv',
         'bounded exact-identifier recall-list scan, not safety clearance'
  UNION ALL SELECT 'https://www.amazon.com/dp/B07KSRTDML',
         'exact tagged commercial destination identity'
  UNION ALL SELECT 'https://r.jina.ai/http://www.amazon.com/dp/B07KSRTDML',
         'current exact-ASIN DCW600B title readback without republishing merchant price or availability'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'dewalt-dcw600b';

UPDATE products
SET variant_notes = 'DCW600B is the United States tool-only 20V MAX XR brushless compact-router package. The current DEWALT page lists the router, fixed base, and wrench and states that the battery and charger are sold separately. Type 1 service evidence is specific to DCW600B-CA_1 and should not be assumed to cover every production revision or regional package.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'The current exact Type 1 ServiceNet payload exposes 46 distinct service-part rows. All 46 carry an inStock status, but only 37 expose a positive numeric stock level; nine expose stock level zero, 45 are purchasable with a price, and the depth adjuster is non-purchasable without a price. This internally inconsistent snapshot does not prove successful checkout, complete revision coverage, continued stock, or future supply. A shared-shop report describes frequent use of a DCW600 believed to be more than five years old before its spindle seized and disassembly proved unusually difficult. That single anecdote does not establish representative lifespan or failure frequency. A case-insensitive scan of the current 10,196-row CPSC listing returned no exact DCW600B, DCW600, B07KSRTDML, or DEWALT router text match; this bounded result is not safety clearance. Current Amazon text identifies B07KSRTDML as the DCW600B tool-only router, so the exact destination is verified on December 22, 2026 without publishing Amazon price, rating, seller, or availability claims. Representative service life, failure rate, annual maintenance cost, complete repair economics, current street price, and a Buy-It-for-Life or buy-or-repair recommendation remain unverified.',
    last_reviewed_date = '2026-12-22'
WHERE slug = 'dewalt-dcw600b';

UPDATE product_fields
SET raw_value = 'DEWALT identifies DCW600B as the tool-only 20V MAX XR brushless cordless compact router. The exact package includes the router, fixed base, and wrench; the battery and charger are sold separately. The Type 1 manual documents a seven-setting variable-speed range from approximately 16,000 to 25,500 RPM and a 1/4-inch collet.',
    display_value = 'DCW600B 20V MAX XR brushless compact router, tool only, with fixed base and wrench; 16,000-25,500 RPM.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.dewalt.com/en-us/product/dcw600b/20v-max-xr-brushless-cordless-compact-router-tool-only'),
    verified_date = '2026-12-22',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcw600b')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The exact DCW600B-CA Type 1 ServiceNet payload contains 46 distinct service-part rows. All 46 carry an inStock status, but only 37 expose a positive numeric stock level; nine expose stock level zero, 45 are marked purchasable with a price, and the PA23984SV depth adjuster is marked non-purchasable with no price. The catalog includes a motor-and-switch assembly, collet assembly, housings, LED light, height adjuster, and base assembly. These internally inconsistent status fields do not prove successful checkout, continued supply, complete revision coverage, or future availability.',
    display_value = 'Partial: 46 Type 1 rows; 45 purchasable, 37 with positive stock levels, and 9 at zero despite an inStock status. Checkout, continued supply, complete revision coverage, and future availability remain unverified.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.toolservicenet.com/en/Dewalt/WOODWORKING/ROUTERS/p/DCW600B-CA_1'),
    verified_date = '2026-12-22',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcw600b')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'DEWALT publishes the NA115327 Type 1 instruction manual. It covers operation, bit and collet handling, fixed-base and depth adjustment, weekly dry-air vent cleaning, dry-cloth cleaning, and waxing the motor and base. It routes internal repairs, maintenance, and adjustment to DEWALT factory or authorized service and is not a component-level owner repair manual.',
    display_value = 'Official operating and maintenance manual covers weekly vent cleaning, dry-cloth care, and motor/base waxing; it is not a component-level repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://assets.dewalt.com/GLOBALBOM/QU/DCW600B/1/Instruction_Manual/EN/NA115327_DCW600_JUL22.pdf'),
    verified_date = '2026-12-22',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcw600b')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owners can perform documented bit and collet changes, fixed-base and depth adjustments, weekly dry-air vent cleaning, dry-cloth cleaning, and waxing of the motor and base. The Type 1 catalog and exploded diagram support part identification, while internal repair, maintenance, and adjustment are routed to DEWALT factory or authorized service.',
    display_value = 'Owner-serviceable for bit, collet, base, adjustment, cleaning, and waxing tasks; internal repair is routed to authorized service.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://assets.dewalt.com/GLOBALBOM/QU/DCW600B/1/Instruction_Manual/EN/NA115327_DCW600_JUL22.pdf'),
    verified_date = '2026-12-22',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcw600b')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'The exact product page states a three-year limited warranty, one year of free service, and a 90-day satisfaction guarantee. Current DEWALT terms extend the three-year warranty to the original end-user purchaser, may require proof of purchase, and restrict coverage to purchases from DEWALT or an authorized seller unless law prohibits that restriction. Normal wear, tool abuse, accessories, and damage after repairs made or attempted by others may be excluded.',
    display_value = '3-year limited warranty for the original end-user, plus 1-year free service and 90-day guarantee; authorized-seller, proof-of-purchase, normal-wear, and tool-abuse terms apply.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.dewalt.com/support/warranty'),
    verified_date = '2026-12-22',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcw600b')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-22'
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcw600b')
  AND name IN ('expected_service_life', 'street_price', 'annual_maintenance_cost');

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.toolservicenet.com/en/Dewalt/WOODWORKING/ROUTERS/p/DCW600B-CA_1',
    repair_manual_available = 0,
    repair_manual_url = 'https://assets.dewalt.com/GLOBALBOM/QU/DCW600B/1/Instruction_Manual/EN/NA115327_DCW600_JUL22.pdf',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.toolservicenet.com/en/Dewalt/WOODWORKING/ROUTERS/p/DCW600B-CA_1'),
    verified_date = '2026-12-22'
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcw600b');

INSERT INTO warranties (
  product_id,
  warranty_length,
  warranty_coverage,
  warranty_exclusions,
  source_id,
  verified_date
) VALUES (
  (SELECT id FROM products WHERE slug = 'dewalt-dcw600b'),
  '3-year limited warranty; 1 year free service; 90-day satisfaction guarantee',
  'For products stating this package, DEWALT covers the original end-user purchaser for defects in materials or workmanship for three years and provides one year of free service, subject to the current terms and proof of purchase.',
  'Normal wear, tool abuse, accessories, damage after repairs made or attempted by others, and purchases from unauthorized sellers may be excluded; proof of purchase may be required.',
  (SELECT id FROM sources WHERE url = 'https://www.dewalt.com/support/warranty'),
  '2026-12-22'
)
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-22'
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcw600b')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B07KSRTDML?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '96');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-22');

COMMIT;
