PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.boschtools.com/us/en/products/1617evspk-0601617577', 'Bosch 1617EVSPK official product page', 'manufacturer', '2026-12-15'),
  ('https://www.boschtools.com/us/en/ocsmedia/2610051825_1617_0518.pdf', 'Bosch 1617, 1617EVS, 1617EVSPK, and 1618EVS operating and safety manual', 'manufacturer', '2026-12-15'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/search', 'Bosch spare-parts catalog search', 'manufacturer', '2026-12-15'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/1617evspk-06016176A1', 'Bosch manufacturer-linked 1617EVSPK spare-parts route returning HTTP 404', 'manufacturer', '2026-12-15'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/router-1617-evs-06016176A1', 'Bosch 1617 EVS motor spare-parts catalog for 06016176A1', 'manufacturer', '2026-12-15'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/35024', 'Bosch 1617 EVS motor explosion-diagram and spare-parts API', 'manufacturer', '2026-12-15'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/router-ra1161-2610927569', 'Bosch RA1161 fixed-base spare-parts catalog', 'manufacturer', '2026-12-15'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/20486', 'Bosch RA1161 fixed-base explosion-diagram and spare-parts API', 'manufacturer', '2026-12-15'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/router-ra1166-2610919881', 'Bosch RA1166 plunge-base spare-parts catalog', 'manufacturer', '2026-12-15'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/20482', 'Bosch RA1166 plunge-base explosion-diagram and spare-parts API', 'manufacturer', '2026-12-15'),
  ('https://www.boschtools.com/us/en/service/product-warranty', 'Bosch current corded-tool warranty', 'manufacturer', '2026-12-15'),
  ('https://www.boschtools.com/us/en/service/service-and-support-programs', 'Bosch current service and support programs', 'manufacturer', '2026-12-15'),
  ('https://www.boschtools.com/us/media/service/after_sales_service/service_and_support_programs/mvp_update080724.pdf', 'Bosch MaxVantagePRO rate sheet effective August 7 2024', 'manufacturer', '2026-12-15'),
  ('https://www.reddit.com/r/woodworking/comments/1iudoea/good_purchase_bosch_router_1617evspk_combo/', 'Bosch 1617EVSPK owner discussion with long-ownership reports', 'owner-report', '2026-12-15'),
  ('https://www.reddit.com/r/woodworking/comments/2tuf2a/bosch_1617evspk_plunge_router_plunging_is_not/', 'Bosch 1617EVSPK owner report describing stiff plunge action on first use', 'owner-report', '2026-12-15'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC recall listing CSV', 'first-party', '2026-12-15'),
  ('https://www.amazon.com/dp/B00005RHPD', 'Amazon exact Bosch 1617EVSPK destination', 'other', '2026-12-15')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-1617evspk');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.boschtools.com/us/en/products/1617evspk-0601617577' AS url,
         'current exact-package identity, order number, specifications, included motor, RA1161 fixed base, RA1166 plunge base, collets, wrenches, case, shields, and mounting hardware' AS purpose
  UNION ALL SELECT 'https://www.boschtools.com/us/en/ocsmedia/2610051825_1617_0518.pdf',
         'operation, base compatibility, collet care, brush and bearing intervals, cleaning, lubrication, and authorized-service boundaries'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/search',
         'current manufacturer parts search used to resolve the included motor, fixed base, and plunge base catalogs'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/1617evspk-06016176A1',
         'manufacturer-linked exact-package route returned HTTP 404 on December 15 2026 and is not treated as component evidence'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/router-1617-evs-06016176A1',
         'current 06016176A1 catalog route resolving to the included 1617 EVS router motor'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/35024',
         'dated included-motor snapshot with 36 rows, 31 unique part numbers, cart controls, and reported stock levels'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/router-ra1161-2610927569',
         'current catalog route for the included RA1161 fixed base'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/20486',
         'dated included-fixed-base snapshot with 25 rows, 21 unique part numbers, cart controls, and reported stock levels'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/router-ra1166-2610919881',
         'current catalog route for the included RA1166 plunge base'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/20482',
         'dated included-plunge-base snapshot with 45 rows, 38 unique part numbers, cart controls, and reported stock levels'
  UNION ALL SELECT 'https://www.boschtools.com/us/en/service/product-warranty',
         'current one-year corded portable power-tool warranty, original-purchaser boundary, exclusions, and prepaid-return requirement'
  UNION ALL SELECT 'https://www.boschtools.com/us/en/service/service-and-support-programs',
         'current MaxVantagePRO program description and repair-or-replace boundary'
  UNION ALL SELECT 'https://www.boschtools.com/us/media/service/after_sales_service/service_and_support_programs/mvp_update080724.pdf',
         'current support-page-linked rate sheet dated August 7 2024 listing 1617EVS, RA1161, and RA1166 ceilings but no 1617EVSPK package ceiling'
  UNION ALL SELECT 'https://www.reddit.com/r/woodworking/comments/1iudoea/good_purchase_bosch_router_1617evspk_combo/',
         'anecdotal exact-combo reports describing one unit at 15 years, another over 20 years, and three units across 25 years'
  UNION ALL SELECT 'https://www.reddit.com/r/woodworking/comments/2tuf2a/bosch_1617evspk_plunge_router_plunging_is_not/',
         'anecdotal exact-model report describing stiff plunge action on first use'
  UNION ALL SELECT 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv',
         'bounded exact-term search of the current downloadable CPSC recall listing'
  UNION ALL SELECT 'https://www.amazon.com/dp/B00005RHPD',
         'current exact 1617EVSPK commercial destination; no price, rating, seller, or availability claim'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'bosch-1617evspk';

UPDATE products
SET variant_notes = 'Bosch identifies 1617EVSPK under current part number 06016176A1 as the U.S. 2.25 HP variable-speed combination kit with the 1617 EVS motor, RA1161 fixed base, RA1166 plunge base, 1/4-inch and 1/2-inch self-releasing collets, two wrenches, carrying case, chip shields, height-adjustment wrench, and table-mounting screws. Evidence from motor-only, alternate-base, and other package variants is not transferred beyond the included components.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'Bosch currently identifies the 1617EVSPK, part number 06016176A1, as a 2.25 HP, 12-amp corded variable-speed router kit running from 8,000 to 25,000 RPM with the 1617 EVS motor, RA1161 fixed base, RA1166 plunge base, two collets, wrenches, carrying case, chip shields, height-adjustment wrench, and mounting screws. The product page''s linked exact-package parts route returned HTTP 404, but the current Bosch catalog search resolves the included motor and both bases separately. Their December 15, 2026 API snapshots expose 106 rows representing 85 unique part numbers; every row is cart-enabled, 91 report positive stock, and 15 report zero stock. This is a volatile dated snapshot, not proof of successful checkout, compatibility with every production revision, complete kit coverage, or future supply. The manual documents collet cleaning, carbon-brush inspection every two to six months, bearing replacement after about 300 to 400 operating hours or every second brush change, gear lubrication at brush changes, and compressed-air cleaning while routing internal work to Bosch Factory or Authorized Service. Bosch''s current support page links an August 7, 2024 rate sheet listing a $123 MaxVantagePRO ceiling for 1617EVS, $45 for RA1161, and $90 for RA1166, but no package-specific 1617EVSPK ceiling; the dated figures are not current individualized quotes and do not establish shipping, tax, turnaround, replacement availability, or complete repair economics. Current corded-tool warranty terms provide one year from purchase to the original purchaser for defects in material or workmanship, subject to misuse, careless handling, unauthorized repair, accessory, prepaid-return, and other published boundaries. Exact-combo owner evidence is mixed and anecdotal: one owner reported 15 years with the combo, another reported over 20 years, a third reported three units across 25 years without establishing any one unit''s duration, and another exact-model owner reported stiff plunge action on first use. These reports do not establish representative service life, failure rate, annual maintenance cost, or repair economics. Expected service life, current street price, and a Buy-It-for-Life recommendation remain unverified.',
    expected_service_life_basis = 'Not yet verified. Exact-combo anecdotes include one 15-year report, one over-20-year report, three units used across 25 years without individual-unit duration, and a separate first-use stiff-plunge report rather than controlled workload, complete repair histories, or representative sampling.',
    last_reviewed_date = '2026-12-15'
WHERE slug = 'bosch-1617evspk';

UPDATE product_fields
SET raw_value = 'Bosch identifies 1617EVSPK, current part number 06016176A1, as a 2.25 HP, 12-amp corded variable-speed combination router kit operating from 8,000 to 25,000 RPM. The package includes the 1617 EVS motor, RA1161 fixed base, RA1166 plunge base, 1/4-inch and 1/2-inch self-releasing collets, shaft and collet wrenches, carrying case, fixed- and plunge-base chip shields, a T-handle height-adjustment wrench, and table-mounting screws.',
    display_value = '2.25 HP, 12-amp corded variable-speed router kit, 8,000-25,000 RPM, with RA1161 fixed and RA1166 plunge bases.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtools.com/us/en/products/1617evspk-0601617577'),
    verified_date = '2026-12-15',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-1617evspk')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The product page''s linked 1617EVSPK route for 06016176A1 returned HTTP 404 on December 15, 2026. Bosch''s current parts search resolves the included 1617 EVS motor to a catalog with 36 rows and 31 unique part numbers, the included RA1161 fixed base to 25 rows and 21 unique part numbers, and the included RA1166 plunge base to 45 rows and 38 unique part numbers. Across the three snapshots there are 106 rows and 85 unique part numbers; all 106 rows are cart-enabled, 91 report positive stock, and 15 report zero stock. This is a dated catalog snapshot, not proof of successful checkout, compatibility with every production revision, complete kit coverage, or future supply.',
    display_value = 'Partial: three included-component catalogs expose 106 rows and 85 unique part numbers; all 106 are cart-enabled, 91 show positive stock, and 15 show zero stock. This dated snapshot is not complete or future-supply proof.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/35024'),
    verified_date = '2026-12-15',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-1617evspk')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'Bosch publishes an operating, safety, and maintenance manual covering the 1617EVSPK and its included RA1161 and RA1166 bases. It documents bit and collet procedures, collet cleaning, carbon-brush inspection, bearing and lubrication intervals, base adjustments, and compressed-air cleaning. It is not an owner-repair manual and routes internal service to Bosch Factory or Authorized Service.',
    display_value = 'Official operating and maintenance manual documents collet care and brush inspection; it is not an owner-repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtools.com/us/en/ocsmedia/2610051825_1617_0518.pdf'),
    verified_date = '2026-12-15',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-1617evspk')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owners can clean the collet and taper, inspect carbon brushes every two to six months, keep ventilation openings and switch levers clean, and use compressed air without disassembling the tool. The manual calls for bearing replacement after about 300 to 400 operating hours or every second brush change, recommends gear lubrication at brush changes, and routes internal work to Bosch Factory or Authorized Service. Bosch''s current support page links a rate sheet effective August 7, 2024 that lists MaxVantagePRO ceilings of $123 for 1617EVS, $45 for RA1161, and $90 for RA1166, but no package-specific 1617EVSPK ceiling; these are dated program figures rather than current individualized quotes.',
    display_value = 'Owner collet care and brush inspection every two to six months are documented; bearing work at 300-400 hours routes to authorized service, and Bosch links dated component repair ceilings rather than a kit ceiling.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtools.com/us/en/ocsmedia/2610051825_1617_0518.pdf'),
    verified_date = '2026-12-15',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-1617evspk')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'Bosch warrants corded portable power tools to the original purchaser for one year from purchase against defects in material or workmanship, with repair or replacement of qualifying parts without charge. Misuse, careless handling, repair by anyone other than Bosch or an Authorized Service Station, and accessory items including router bits are excluded. The complete tool must be returned transportation prepaid. For qualifying California purchases on or after July 1, 2023, the start date is the later of purchase or delivery.',
    display_value = '1-year limited warranty for the original purchaser; misuse, careless handling, unauthorized repair, and accessories are excluded, and current Bosch claim terms apply.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtools.com/us/en/service/product-warranty'),
    verified_date = '2026-12-15',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-1617evspk')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-15',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-1617evspk')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-15',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-1617evspk')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/search',
    repair_manual_available = 0,
    repair_manual_url = 'https://www.boschtools.com/us/en/ocsmedia/2610051825_1617_0518.pdf',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/35024'),
    verified_date = '2026-12-15'
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-1617evspk');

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
  'Misuse, careless handling, unauthorized repair, accessory items including router bits, prepaid return, and current Bosch terms apply.',
  s.id,
  '2026-12-15'
FROM products p
JOIN sources s ON s.url = 'https://www.boschtools.com/us/en/service/product-warranty'
WHERE p.slug = 'bosch-1617evspk'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-15'
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-1617evspk')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B00005RHPD?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '90');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-15');

COMMIT;
