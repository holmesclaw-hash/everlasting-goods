PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.boschtools.com/us/en/products/pr20evs-060160A71A', 'Bosch PR20EVS official product page', 'manufacturer', '2026-12-12'),
  ('https://ocsmedia.boschtools.com/binary/manualsmedia/o18973v2_2610021461_0612_PR1020E.pdf', 'Bosch PR10E and PR20EVS operating and safety manual', 'manufacturer', '2026-12-12'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/pr20evs-3601F0A710', 'Bosch manufacturer-linked PR20EVS spare-parts route returning HTTP 404', 'manufacturer', '2026-12-12'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/router-pr-20-evs-3601F0A710', 'Bosch PR20EVS spare-parts catalog for service number 3601F0A710', 'manufacturer', '2026-12-12'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/24406', 'Bosch PR20EVS explosion-diagram and spare-parts API', 'manufacturer', '2026-12-12'),
  ('https://www.boschtools.com/us/en/service/product-warranty', 'Bosch current corded-tool warranty', 'manufacturer', '2026-12-12'),
  ('https://www.boschtools.com/us/en/service/service-and-support-programs', 'Bosch current service and support programs', 'manufacturer', '2026-12-12'),
  ('https://www.boschtools.com/us/media/service/after_sales_service/service_and_support_programs/mvp_update080724.pdf', 'Bosch MaxVantagePRO rate sheet effective August 7 2024', 'manufacturer', '2026-12-12'),
  ('https://www.aconcordcarpenter.com/bosch-colt-router.html', 'Five-year Bosch PR20EVS owner report', 'owner-report', '2026-12-12'),
  ('https://www.lumberjocks.com/threads/bosch-colt-pr20evs-vs-gkf125cek.315259/', 'Several-year Bosch PR20EVS owner report and depth-adjustment limitations', 'owner-report', '2026-12-12'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC recall listing CSV', 'first-party', '2026-12-12'),
  ('https://www.amazon.com/dp/B01M0J08MF', 'Amazon exact Bosch PR20EVS destination', 'other', '2026-12-12')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-pr20evs');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.boschtools.com/us/en/products/pr20evs-060160A71A' AS url,
         'current standalone fixed-base package identity, order number, specifications, included PR001 base, and manufacturer-linked service number 3601F0A710' AS purpose
  UNION ALL SELECT 'https://ocsmedia.boschtools.com/binary/manualsmedia/o18973v2_2610021461_0612_PR1020E.pdf',
         'PR20EVS operation, collet care, carbon-brush inspection, clamp adjustment, bearing, cleaning, and authorized-service boundaries'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/pr20evs-3601F0A710',
         'manufacturer-linked route returned HTTP 404 on December 12 2026 and is not treated as current component evidence'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/router-pr-20-evs-3601F0A710',
         'current service-number 3601F0A710 catalog route for PR20EVS'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/24406',
         'dated exact service-number snapshot with 131 line items, 99 unique part numbers, cart controls, and reported stock levels'
  UNION ALL SELECT 'https://www.boschtools.com/us/en/service/product-warranty',
         'current one-year corded portable power-tool warranty, original-purchaser boundary, exclusions, and prepaid-return claim requirement'
  UNION ALL SELECT 'https://www.boschtools.com/us/en/service/service-and-support-programs',
         'current MaxVantagePRO program description and repair-or-replace boundary'
  UNION ALL SELECT 'https://www.boschtools.com/us/media/service/after_sales_service/service_and_support_programs/mvp_update080724.pdf',
         'current support page-linked rate sheet dated August 7 2024 listing PR20EVS at an $84 MaxVantagePRO ceiling; not a current individualized quote'
  UNION ALL SELECT 'https://www.aconcordcarpenter.com/bosch-colt-router.html',
         'anecdotal exact-model owner report describing five years and hundreds of cuts'
  UNION ALL SELECT 'https://www.lumberjocks.com/threads/bosch-colt-pr20evs-vs-gkf125cek.315259/',
         'anecdotal exact-model owner report describing several years of light use plus recurring depth-adjustment and locking frustration'
  UNION ALL SELECT 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv',
         'bounded exact-term search of the current downloadable CPSC recall listing'
  UNION ALL SELECT 'https://www.amazon.com/dp/B01M0J08MF',
         'current exact PR20EVS commercial destination; no price, rating, seller, or availability claim'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'bosch-pr20evs';

UPDATE products
SET variant_notes = 'PR20EVS is the standalone U.S. fixed-base package with the PR20EVS motor, PR001 aluminum base, 1/4-inch self-releasing collet, shaft wrench, and collet wrench. Evidence from PR20EVSPK and PR20EVSNK package variants is not transferred to this record.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'Bosch currently identifies PR20EVS, order number 060160A71A, as a corded fixed-base palm-router package with the PR20EVS motor, PR001 aluminum base, 1/4-inch self-releasing collet, shaft wrench, and collet wrench. The 5.6-amp, 1.0-maximum-horsepower motor runs from 16,000 to 35,000 RPM and includes soft start, electronic variable speed, and Constant Response circuitry. The product page still links service number 3601F0A710 to an obsolete route that returned HTTP 404, but a current Bosch service-number search resolves to a PR20EVS catalog. Its December 12, 2026 API snapshot exposed 131 line items representing 99 unique part numbers. Every row was cart-enabled, 119 reported a positive stock level, and 12 reported zero stock. This is a volatile dated catalog snapshot, not proof of successful checkout, compatibility with every production revision, or future supply. The manual documents collet cleaning, carbon-brush inspection every two to six months, limited clamp-tension adjustment, cleaning, and replacement of noisy bearings, while warning against disassembly during cleaning and routing power-cord and tool service to Bosch Factory or Authorized Service. Bosch''s current MaxVantagePRO page links an August 7, 2024 rate sheet that lists PR20EVS at an $84 ceiling; this is not a current individualized quote and does not establish shipping, tax, turnaround, replacement availability, or the economics of every failure. Current corded-tool warranty terms provide one year from purchase to the original purchaser for defects in material or workmanship, subject to misuse, careless handling, unauthorized-repair, accessory, prepaid-return, and other published boundaries; California residents receive the later of purchase or delivery as the start date when applicable. Exact-model owner evidence is mixed and anecdotal: one owner reported about five years and hundreds of cuts, while another reported several years of light use and recurring depth-adjustment and locking frustration that sometimes damaged work. The 10,157-row CPSC downloadable listing, current through November 25, 2026, returned no exact PR20EVS, 3601F0A710, 060160A71A, or B01M0J08MF text match; that bounded search is not safety clearance. Amazon search returned the exact PR20EVS title at B01M0J08MF, but no Amazon price, rating, seller, or availability claim is published. Expected service life, representative failure rate, annual maintenance cost, complete repair economics, current street price, and a Buy-It-for-Life recommendation remain not yet verified.',
    expected_service_life_basis = 'Not yet verified. Exact-model owner evidence includes one positive report covering about five years and hundreds of cuts and one several-year light-use report with recurring depth-adjustment and locking frustration rather than controlled workload, complete repair history, or representative sampling.',
    last_reviewed_date = '2026-12-12'
WHERE slug = 'bosch-pr20evs';

UPDATE product_fields
SET raw_value = 'PR20EVS, order number 060160A71A, is the standalone U.S. fixed-base package containing the PR20EVS motor, PR001 aluminum base, 1/4-inch self-releasing collet, shaft wrench, and collet wrench. Bosch lists a 5.6-amp, 1.0-maximum-horsepower motor, 16,000 to 35,000 RPM electronic variable speed, soft start, Constant Response circuitry, and a 3.3-pound tool weight.',
    display_value = 'PR20EVS fixed-base package: 5.6-amp, 1.0 HP maximum motor, 16,000-35,000 RPM variable speed, PR001 aluminum base, and 1/4-inch collet.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtools.com/us/en/products/pr20evs-060160A71A'),
    verified_date = '2026-12-12',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-pr20evs')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'Bosch''s current service-number 3601F0A710 catalog API exposes 131 line items representing 99 unique part numbers. All 131 rows are cart-enabled; 119 report positive stock levels and 12 report zero stock. The product page''s older exact-model route returned HTTP 404. This is a volatile dated snapshot and does not prove successful checkout, compatibility with every production revision, or future supply.',
    display_value = 'Partial: current 3601F0A710 data has 131 rows and 99 unique part numbers; all 131 are cart-enabled, 119 show positive stock, and 12 show zero. This dated snapshot is not future-supply proof.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/24406'),
    verified_date = '2026-12-12',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-pr20evs')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'Bosch publishes a PR10E and PR20EVS operating, safety, and maintenance manual. It documents collet care, carbon-brush inspection every two to six months, limited clamp-tension adjustment, cleaning, and noisy-bearing replacement. It is not an owner-repair manual and routes power-cord and tool service to Bosch Factory or Authorized Service.',
    display_value = 'Official operating and maintenance manual documents collet care and brush inspection; it is not an owner-repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://ocsmedia.boschtools.com/binary/manualsmedia/o18973v2_2610021461_0612_PR1020E.pdf'),
    verified_date = '2026-12-12',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-pr20evs')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owners can clean the collet and taper, inspect carbon brushes every two to six months, make limited clamp-tension adjustment, and keep ventilation openings and switch levers clean. Bosch warns against disassembly during cleaning and routes power-cord and tool service to Factory or Authorized Service. The current MaxVantagePRO page links a rate sheet effective August 7, 2024 that lists PR20EVS at an $84 ceiling, but it is not a current individualized quote and replacement is subject to availability.',
    display_value = 'Owner collet care and brush inspection are documented; internal work routes to authorized service, while MaxVantagePRO links a dated PR20EVS repair ceiling.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://ocsmedia.boschtools.com/binary/manualsmedia/o18973v2_2610021461_0612_PR1020E.pdf'),
    verified_date = '2026-12-12',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-pr20evs')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'Bosch warrants corded portable power tools to the original purchaser for one year from purchase against defects in material or workmanship, with repair or replacement of qualifying parts without charge. Misuse, careless handling, repair by anyone other than Bosch or an Authorized Service Station, and accessory items including router bits are excluded. The complete tool must be returned transportation prepaid. For qualifying California purchases on or after July 1, 2023, the start date is the later of purchase or delivery.',
    display_value = '1-year limited warranty for the original purchaser; misuse, careless handling, unauthorized repair, and accessories are excluded, and current Bosch claim terms apply.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtools.com/us/en/service/product-warranty'),
    verified_date = '2026-12-12',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-pr20evs')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-12',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-pr20evs')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-12',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-pr20evs')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/router-pr-20-evs-3601F0A710',
    repair_manual_available = 0,
    repair_manual_url = 'https://ocsmedia.boschtools.com/binary/manualsmedia/o18973v2_2610021461_0612_PR1020E.pdf',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/24406'),
    verified_date = '2026-12-12'
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-pr20evs');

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
  '2026-12-12'
FROM products p
JOIN sources s ON s.url = 'https://www.boschtools.com/us/en/service/product-warranty'
WHERE p.slug = 'bosch-pr20evs'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-12'
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-pr20evs')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B01M0J08MF?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '87');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-12');

COMMIT;
