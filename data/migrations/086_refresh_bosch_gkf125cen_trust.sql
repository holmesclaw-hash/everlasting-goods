PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.boschtools.com/us/en/products/gkf125cen-0601628010', 'Bosch GKF125CEN official product page', 'manufacturer', '2026-12-11'),
  ('https://ocsmedia.boschtools.com/binary/manualsmedia/o200941v2_2610052572_0918_GKF125CE.pdf', 'Bosch GKF125CE operating and safety manual', 'manufacturer', '2026-12-11'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/gkf125cen-3601F28110', 'Bosch manufacturer-linked GKF125CEN spare-parts route returning HTTP 404', 'manufacturer', '2026-12-11'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/motor-gkf125ce-3601F28110', 'Bosch GKF125CE motor spare-parts catalog for service number 3601F28110', 'manufacturer', '2026-12-11'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/24475', 'Bosch GKF125CE explosion-diagram and spare-parts API', 'manufacturer', '2026-12-11'),
  ('https://www.boschtools.com/us/en/service/product-warranty', 'Bosch current corded-tool warranty', 'manufacturer', '2026-12-11'),
  ('https://www.boschtools.com/us/en/service/service-and-support-programs', 'Bosch current service and support programs', 'manufacturer', '2026-12-11'),
  ('https://www.boschtools.com/us/media/service/after_sales_service/service_and_support_programs/mvp_update080724.pdf', 'Bosch MaxVantagePRO rate sheet effective August 7 2024', 'manufacturer', '2026-12-11'),
  ('https://toolup.com/products/bosch-gkf125cen-colt-1-25-hp-max-variable-speed-palm-router-1', 'GKF125CEN five-to-six-year owner report', 'owner-report', '2026-12-11'),
  ('https://www.lowes.com/pd/Bosch-Colt-1-25-HP-Max-Variable-Speed-Palm-Router/5000026027', 'GKF125CEN mixed owner reports', 'owner-report', '2026-12-11'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC recall listing CSV', 'first-party', '2026-12-11'),
  ('https://www.amazon.com/dp/B01AX4A95S', 'Amazon exact Bosch GKF125CEN destination', 'other', '2026-12-11')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gkf125cen');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.boschtools.com/us/en/products/gkf125cen-0601628010' AS url,
         'current exact-package identity, order number, specifications, included PR101 base, and manufacturer-linked service number 3601F28110' AS purpose
  UNION ALL SELECT 'https://ocsmedia.boschtools.com/binary/manualsmedia/o200941v2_2610052572_0918_GKF125CE.pdf',
         'GKF125CE-family operation, collet care, carbon-brush inspection, bearing, cleaning, and authorized-service boundaries; exact GKF125CEN included-accessory table'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/gkf125cen-3601F28110',
         'manufacturer-linked exact-package route returned HTTP 404 on December 11 2026 and is not treated as current component evidence'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/motor-gkf125ce-3601F28110',
         'current service-number 3601F28110 catalog route for the GKF125CE motor and PR101 fixed-base assembly'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/24475',
         'dated exact service-number snapshot with 42 line items, 37 unique identifiers, cart controls, and reported stock levels'
  UNION ALL SELECT 'https://www.boschtools.com/us/en/service/product-warranty',
         'current one-year corded portable power-tool warranty, original-purchaser boundary, exclusions, and prepaid-return claim requirement'
  UNION ALL SELECT 'https://www.boschtools.com/us/en/service/service-and-support-programs',
         'current MaxVantagePRO program description and repair-or-replace boundary'
  UNION ALL SELECT 'https://www.boschtools.com/us/media/service/after_sales_service/service_and_support_programs/mvp_update080724.pdf',
         'current support page-linked rate sheet dated August 7 2024 listing GKF125CE at a $97 MaxVantagePRO ceiling; not a current individualized quote'
  UNION ALL SELECT 'https://toolup.com/products/bosch-gkf125cen-colt-1-25-hp-max-variable-speed-palm-router-1',
         'anecdotal exact-listing owner report describing the router as great after five to six years'
  UNION ALL SELECT 'https://www.lowes.com/pd/Bosch-Colt-1-25-HP-Max-Variable-Speed-Palm-Router/5000026027',
         'manufacturer-syndicated exact-listing owner reports including stopped powering on under two years and two switch replacements in about a year and a half'
  UNION ALL SELECT 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv',
         'bounded exact-term search of the current downloadable CPSC recall listing'
  UNION ALL SELECT 'https://www.amazon.com/dp/B01AX4A95S',
         'current exact GKF125CEN commercial destination; no price, rating, or availability claim'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'bosch-gkf125cen';

UPDATE products
SET variant_notes = 'GKF125CEN is the standalone U.S. fixed-base package with the GKF125CE motor, PR101 aluminum base, 1/4-inch self-releasing collet, and collet wrench. Evidence from the GKF125CEK fixed-base kit and GKF125CEPK combination kit is not transferred to this record.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'Bosch currently identifies GKF125CEN, order number 0601628010, as a corded fixed-base palm-router package with the GKF125CE motor, PR101 aluminum base, 1/4-inch self-releasing collet, and wrench. The 7-amp, 1.25-maximum-horsepower motor runs from 16,000 to 35,000 RPM and includes soft start, Constant Response circuitry, and separate power and speed controls. The product page still links service number 3601F28110 to an obsolete route that returned HTTP 404, but a current Bosch service-number search resolves to a GKF125CE motor catalog. Its December 11, 2026 API snapshot exposed 42 line items representing 37 unique identifiers. Every row was cart-enabled, 41 reported a positive stock level, and the power-supply cord reported zero stock; listed assemblies included the base, electronic assembly, armature, field, housing, bearings, switch, speed governor, brush holders, collet-area hardware, and fasteners. This is a volatile dated catalog snapshot, not proof of successful checkout, compatibility with every production revision, or future supply. The manual documents collet cleaning, carbon-brush inspection every two to six months, cleaning, and bearing replacement when noisy, while routing tool service and power-cord work to Bosch Factory or Authorized Service. Bosch''s current MaxVantagePRO page links an August 7, 2024 rate sheet that lists GKF125CE at a $97 ceiling; this is not a current individualized quote and does not establish shipping, tax, turnaround, replacement availability, or the economics of every failure. Current corded-tool warranty terms provide one year from purchase to the original purchaser for defects in material or workmanship, subject to misuse, careless handling, unauthorized-repair, accessory, prepaid-return, and other published boundaries; California residents receive the later of purchase or delivery as the start date when applicable. Exact-listing owner evidence is mixed and anecdotal: one owner described the router as great after five to six years, another reported that it stopped powering on under two years, and another reported two switch replacements in about a year and a half. These reports do not establish representative service life or failure rate. The 10,157-row CPSC downloadable listing, current through November 25, 2026, returned no exact GKF125CEN, GKF125CE, 3601F28110, 0601628010, or B01AX4A95S text match; that bounded result is not safety clearance. Amazon returned an exact GKF125CEN destination at B01AX4A95S, but no Amazon price, rating, or availability is published. Expected service life, representative failure rate, annual maintenance cost, current street price, complete repair economics, and a Buy-It-for-Life recommendation remain not yet verified.',
    expected_service_life_basis = 'Not yet verified. Exact-listing owner evidence includes one positive five-to-six-year report, one stopped-powering-on report under two years, and one report of two switch replacements in about a year and a half rather than controlled workload, complete repair history, or representative sampling.',
    last_reviewed_date = '2026-12-11'
WHERE slug = 'bosch-gkf125cen';

UPDATE product_fields
SET raw_value = 'GKF125CEN, order number 0601628010, is the standalone U.S. fixed-base package containing the GKF125CE motor, PR101 aluminum base, 1/4-inch self-releasing collet, and collet wrench. Bosch lists a 7-amp, 1.25-maximum-horsepower motor, 16,000 to 35,000 RPM variable speed, soft start, Constant Response circuitry, separate power and speed controls, and a 4.4-pound package weight.',
    display_value = 'GKF125CEN fixed-base package: 7-amp, 1.25 HP maximum motor, 16,000-35,000 RPM variable speed, PR101 aluminum base, and 1/4-inch collet.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtools.com/us/en/products/gkf125cen-0601628010'),
    verified_date = '2026-12-11',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gkf125cen')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'Bosch''s current service-number 3601F28110 catalog API exposes 42 line items representing 37 unique identifiers. All 42 rows are cart-enabled; 41 report positive stock levels and the power-supply cord reports zero stock. Listed parts include the PR101 base, base plate, electronic assembly, armature, field, motor housing, bearings, bearing flange, switch, speed governor, brush holders, edge guide, cord, and hardware. The product page''s older exact-package route returned HTTP 404. This is a volatile dated snapshot and does not prove successful checkout, every production-revision compatibility, or future supply.',
    display_value = 'Partial: current 3601F28110 data has 42 rows and 37 unique identifiers; all 42 are cart-enabled, 41 show positive stock, and the power cord shows zero. This dated snapshot is not future-supply proof.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/24475'),
    verified_date = '2026-12-11',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gkf125cen')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'Bosch publishes a GKF125CE-family operating, safety, and maintenance manual that identifies the PR101 fixed base and names GKF125CEN in the included-accessory table. It documents collet care, carbon-brush inspection, cleaning, bearings, operation, and accessory setup. It is not an owner-repair manual and recommends Bosch Factory or Authorized Service for tool service.',
    display_value = 'Official operating and maintenance manual documents collet care and brush inspection; it is not an owner-repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://ocsmedia.boschtools.com/binary/manualsmedia/o200941v2_2610052572_0918_GKF125CE.pdf'),
    verified_date = '2026-12-11',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gkf125cen')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owners can clean the collet and taper, keep ventilation openings and switch levers clean, inspect carbon brushes every two to six months, and replace worn collets. Bosch routes tool service, power-cord work, and noisy-bearing replacement to Factory or Authorized Service. The current MaxVantagePRO page links a rate sheet effective August 7, 2024 that lists GKF125CE at a $97 ceiling, but it is not a current individualized quote and replacement is subject to availability.',
    display_value = 'Owner collet care and brush inspection are documented; internal work routes to authorized service, while MaxVantagePRO links a dated GKF125CE repair ceiling.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://ocsmedia.boschtools.com/binary/manualsmedia/o200941v2_2610052572_0918_GKF125CE.pdf'),
    verified_date = '2026-12-11',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gkf125cen')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'Bosch warrants corded portable power tools to the original purchaser for one year from purchase against defects in material or workmanship, with repair or replacement of qualifying parts without charge. Misuse, careless handling, repair by anyone other than Bosch or an Authorized Service Station, and accessory items including router bits are excluded. The complete tool must be returned transportation prepaid. For qualifying California purchases on or after July 1, 2023, the start date is the later of purchase or delivery.',
    display_value = '1-year limited warranty for the original purchaser; misuse, careless handling, unauthorized repair, and accessories are excluded, and current Bosch claim terms apply.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtools.com/us/en/service/product-warranty'),
    verified_date = '2026-12-11',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gkf125cen')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-11',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gkf125cen')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-11',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gkf125cen')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/motor-gkf125ce-3601F28110',
    repair_manual_available = 0,
    repair_manual_url = 'https://ocsmedia.boschtools.com/binary/manualsmedia/o200941v2_2610052572_0918_GKF125CE.pdf',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/24475'),
    verified_date = '2026-12-11'
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gkf125cen');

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
  '1-year limited warranty for corded portable power tools.',
  'Repair or replacement without charge for defects in material or workmanship for the original purchaser during the one-year period.',
  'Misuse, careless handling, repair by anyone other than Bosch or an authorized service station, accessory items, and current Bosch terms apply.',
  s.id,
  '2026-12-11'
FROM products p
JOIN sources s ON s.url = 'https://www.boschtools.com/us/en/service/product-warranty'
WHERE p.slug = 'bosch-gkf125cen'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-11'
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gkf125cen')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B01AX4A95S?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '86');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-11');

COMMIT;
