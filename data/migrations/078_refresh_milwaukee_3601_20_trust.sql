PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.milwaukeetool.com/products/details/m18-compact-brushless-1-2-drill-driver/3601-20', 'Milwaukee 3601-20 M18 compact brushless 1/2-inch drill/driver product page', 'manufacturer', '2026-12-03'),
  ('https://www.milwaukeetool.com/news/press-releases/milwaukee-delivers-disruptive-performance-and-size-in-new-brushless-solutions', 'Milwaukee June 2023 compact brushless tool release announcement', 'manufacturer', '2026-12-03'),
  ('https://documents.milwaukeetool.com/54-06-2995R.pdf', 'Milwaukee 3601-20 N66A service parts list revised July 2025', 'manufacturer', '2026-12-03'),
  ('https://documents.milwaukeetool.com/58-14-9845d2.pdf', 'Milwaukee 3601-20 and 3602-20 operator manual', 'manufacturer', '2026-12-03'),
  ('https://www.milwaukeetool.com/support/registration-and-warranty', 'Milwaukee current warranty and repair policy', 'manufacturer', '2026-12-03'),
  ('https://service.milwaukeetool.com/support/api/product/bySkuAlias/3601-20', 'Milwaukee eService exact 3601-20 product-support response', 'manufacturer', '2026-12-03'),
  ('https://www.reddit.com/r/MilwaukeeTool/comments/1u55mxz/how_do_i_replace_chuck_screw_that_sheared_off_on/', 'Milwaukee 3601-20 owner report about a sheared chuck screw', 'owner-report', '2026-12-03'),
  ('https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=3601-20', 'SaferProducts exact-title 3601-20 recall API query', 'other', '2026-12-03'),
  ('https://www.amazon.com/dp/B0CRPLWH24', 'Amazon exact Milwaukee 3601-20 bare-tool destination', 'other', '2026-12-03')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-3601-20');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.milwaukeetool.com/products/details/m18-compact-brushless-1-2-drill-driver/3601-20' AS url,
         'current exact U.S. 3601-20 bare-tool identity, dimensions, weight, torque, speed settings, metal chuck and gearcase claims, package boundary, and official documents' AS purpose
  UNION ALL SELECT 'https://www.milwaukeetool.com/news/press-releases/milwaukee-delivers-disruptive-performance-and-size-in-new-brushless-solutions',
         'manufacturer release announcement dated June 26 2023 plus exact 3601-20 and separate 3601-22CT kit specifications'
  UNION ALL SELECT 'https://documents.milwaukeetool.com/54-06-2995R.pdf',
         'July 2025 starting-serial N66A service assemblies, component identifiers, chuck procedures, wiring diagram, and fastener torque specifications'
  UNION ALL SELECT 'https://documents.milwaukeetool.com/58-14-9845d2.pdf',
         'exact-model operation, inspection, cleaning, maintenance interval, warranty, and Milwaukee-service-facility boundaries'
  UNION ALL SELECT 'https://www.milwaukeetool.com/support/registration-and-warranty',
         'current five-year power-tool warranty, normal-wear exclusions, no-cost covered repair, Lightning Max Repair path, and current turnaround statements'
  UNION ALL SELECT 'https://service.milwaukeetool.com/support/api/product/bySkuAlias/3601-20',
         'current exact-model eService response identifying 3601-20 as service eligible, non-obsolete, covered by U.S. and Canadian eService, and assigned the Lightning Max Repair pricing strategy without an anonymously exposed dollar ceiling'
  UNION ALL SELECT 'https://www.reddit.com/r/MilwaukeeTool/comments/1u55mxz/how_do_i_replace_chuck_screw_that_sheared_off_on/',
         'bounded exact-model sheared-chuck-screw and warranty-access owner report without purchase date, ownership duration, workload, or completed repair outcome'
  UNION ALL SELECT 'https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=3601-20',
         'exact-title recall API query returned an empty result on 2026-12-03; not a universal safety clearance'
  UNION ALL SELECT 'https://www.amazon.com/dp/B0CRPLWH24',
         'exact commercial destination whose current title, canonical ASIN, and page markers identify the Milwaukee compact brushless 1/2-inch drill/driver and exact 3601-20 model'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'milwaukee-3601-20';

UPDATE products
SET variant_notes = 'Exact U.S. Milwaukee 3601-20 M18 compact brushless 1/2-inch drill/driver bare-tool package. Milwaukee lists the 3601-20 tool and belt clip; battery and charger are not included. Do not transfer these findings to the 3601-21CT or 3601-22CT battery-and-charger kits, the 3602-20 hammer drill, other combo kits, batteries, chargers, regional packages, or another serial or revision configuration. The current service-parts evidence is the July 2025 list for starting serial N66A.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'Milwaukee currently identifies the exact 3601-20 bare-tool drill/driver and publishes an operator manual plus a July 2025 starting-serial N66A service-parts list. The parts document names the chuck, rotor, gearbox, electronic, housing, belt-clip, and fastener assemblies and provides limited chuck, wiring, assembly, and torque procedures, but a service-parts list is not live orderability evidence and current individual-component checkout was not verified. Milwaukee eService currently identifies the exact 3601-20 as service eligible, non-obsolete, available through U.S. and Canadian eService, and assigned a Lightning Max Repair pricing strategy; the anonymous response did not expose an exact 3601-20 dollar ceiling. Milwaukee''s release announcement is dated June 26, 2023. A June 13, 2026 Reddit post reports that a 3601-20 chuck screw sheared and describes an inconvenient physical-shop warranty path, but gives no purchase date, ownership duration, workload, completed repair outcome, or representative failure context. A bounded current owner-evidence search produced no retrievable qualifying long-duration exact-model history, so no newer owner source was accepted. The exact-title SaferProducts recall query returned an empty result on December 3, 2026; that narrow check is not safety clearance. Expected service life, representative failure rate, annual maintenance cost, repair economics, street price, and a Buy-It-for-Life recommendation remain not yet verified.',
    expected_service_life_basis = 'Not yet verified. The accepted exact-model owner evidence describes a sheared chuck screw without a purchase date, ownership duration, workload, completed repair, or representative service-life context, and the current bounded search produced no retrievable qualifying long-duration exact-model history.',
    last_reviewed_date = '2026-12-03'
WHERE slug = 'milwaukee-3601-20';

UPDATE product_fields
SET raw_value = 'Milwaukee identifies 3601-20 as the U.S. M18 compact brushless 1/2-inch drill/driver bare-tool package. The current page documents a 5.7-inch tool length, 2.3-pound tool-only weight, 550 in-lbs. of torque, two-speed 0-550 and 0-1,700 RPM operation, an all-metal gearcase, and a 1/2-inch metal chuck. The package includes the tool and belt clip; battery and charger are not included.',
    display_value = 'Exact U.S. Milwaukee 3601-20 M18 compact brushless 1/2-inch drill/driver bare tool with belt clip: 5.7-inch length, 2.3-pound tool-only weight, 550 in-lbs. torque, and 0-550/0-1,700 RPM; battery and charger not included.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.milwaukeetool.com/products/details/m18-compact-brushless-1-2-drill-driver/3601-20'),
    verified_date = '2026-12-03',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-3601-20')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The July 2025 service-parts list applies to 3601-20 starting serial N66A and identifies a chuck service kit, rotor service assembly, gearbox service assembly, electronic service assembly, housing service assembly, belt-clip kit, speed-change lever, fasteners, and related components. It also provides chuck removal and installation, wiring, assembly, and fastener-torque procedures. The document names service assemblies but does not prove live orderability, successful checkout, compatibility with every production revision, or future supply; current individual orderability was not independently verified.',
    display_value = 'Partial: the July 2025 N66A service-parts list identifies chuck, rotor, gearbox, electronic, housing, belt-clip, and fastener service assemblies, but the document is not live orderability evidence; current individual orderability and future supply were not verified.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://documents.milwaukeetool.com/54-06-2995R.pdf'),
    verified_date = '2026-12-03',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-3601-20')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'Milwaukee publishes an operator manual covering operation, inspection, owner cleaning, maintenance intervals, and safety, plus a separate July 2025 service-parts list with limited chuck removal and installation, wiring routing, assembly, and torque procedures. Neither is a comprehensive owner repair manual, and the operator manual says never to disassemble the tool and routes all repairs to a Milwaukee service facility.',
    display_value = 'No comprehensive owner repair manual verified. The operator manual covers operation, inspection, cleaning, maintenance, and safety; the service-parts list adds limited chuck, wiring, assembly, and torque procedures while internal repairs remain routed to Milwaukee service.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://documents.milwaukeetool.com/54-06-2995R.pdf'),
    verified_date = '2026-12-03',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-3601-20')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'The operator manual documents vent cleaning, mild-soap exterior cleaning, battery-contact cleaning, inspection for noise, misalignment, binding, or broken parts, and a six-month-to-one-year Milwaukee inspection interval depending on use. Milwaukee eService currently identifies 3601-20 as service eligible, non-obsolete, available through U.S. and Canadian eService, and assigned the Lightning Max Repair pricing strategy. The anonymous exact-model response did not expose a dollar ceiling, so repair economics remain unverified.',
    display_value = 'Shop-serviceable through Milwaukee: owner care covers cleaning and inspection, while eService marks the exact 3601-20 service eligible and assigned to Lightning Max Repair; no exact 3601-20 dollar ceiling was anonymously verified.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://service.milwaukeetool.com/support/api/product/bySkuAlias/3601-20'),
    verified_date = '2026-12-03',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-3601-20')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'Milwaukee currently warrants covered electric power tools to the original purchaser from an authorized distributor against defects in material and workmanship for five years unless otherwise noted, with repair or replacement after examination. Current exclusions include unauthorized repair attempts, misuse, alterations, abuse, normal wear, lack of maintenance, and accidents; chucks are specifically listed as normal-wear parts when normal use exhausts them.',
    display_value = 'Five-year limited power-tool warranty for the original purchaser from an authorized distributor, with repair or replacement after examination; unauthorized repairs, misuse, alterations, abuse, lack of maintenance, accidents, and normal-wear parts including exhausted chucks are excluded.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.milwaukeetool.com/support/registration-and-warranty'),
    verified_date = '2026-12-03',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-3601-20')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-03',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-3601-20')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-03',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-3601-20')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://documents.milwaukeetool.com/54-06-2995R.pdf',
    repair_manual_available = 0,
    repair_manual_url = 'https://documents.milwaukeetool.com/58-14-9845d2.pdf',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://service.milwaukeetool.com/support/api/product/bySkuAlias/3601-20'),
    verified_date = '2026-12-03'
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-3601-20');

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
  '5-year limited power-tool warranty',
  'For the original purchaser from an authorized Milwaukee distributor, Milwaukee may repair or replace a covered electric power-tool part it determines defective in material or workmanship during the five-year period, subject to current terms and examination.',
  'Unauthorized repairs, misuse, alterations, abuse, normal wear, lack of maintenance, and accidents are excluded; chucks are specifically listed among normal-wear parts when normal use exhausts them.',
  s.id,
  '2026-12-03'
FROM products p
JOIN sources s ON s.url = 'https://www.milwaukeetool.com/support/registration-and-warranty'
WHERE p.slug = 'milwaukee-3601-20'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-03'
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-3601-20')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B0CRPLWH24?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '78');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-03');

COMMIT;
