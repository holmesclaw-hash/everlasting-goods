PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.dewalt.com/en-us/product/dcd793b/20v-max-brushless-cordless-12-drilldriver-tool-only', 'DEWALT DCD793B official product page', 'manufacturer', '2026-11-29'),
  ('https://assets.dewalt.com/GLOBALBOM/QU/DCD793B/1/Instruction_Manual/EN/DCD793-DCD798_NA.pdf', 'DEWALT DCD793 and DCD798 Type 1 North America instruction manual', 'manufacturer', '2026-11-29'),
  ('https://assets.dewalt.com/GLOBALBOM/QU/DCD793B/1/Instruction_Manual/EN/NA269713_man_DCD793_DCD798_Drill_Driver_Hammerdrill_NA.pdf', 'DEWALT DCD793 and DCD798 Type 1 North America instruction manual alternate current download', 'manufacturer', '2026-11-29'),
  ('https://www.toolservicenet.com/en//Dewalt/CORDLESS-DRILLS/DRILLS%2C-20V/20V-BRUSHLESS-COMPACT-DRILL-DRIVER/p/DCD793B_1', 'DEWALT ServiceNet DCD793B Type 1 parts catalog', 'manufacturer', '2026-11-29'),
  ('https://assets.dewalt.com/GLOBALBOM/QU/DCD793B/1/Exploded_Diagram/EN/E21151.svg', 'DEWALT DCD793B Type 1 exploded diagram', 'manufacturer', '2026-11-29'),
  ('https://www.dewalt.com/en-us/support/warranty', 'DEWALT current warranty terms', 'manufacturer', '2026-11-29'),
  ('https://www.techgearlab.com/reviews/tools/drill/dewalt-20v-max-brushless-1-2-in-cordless-compact-drill-driver-dcd793b', 'TechGearLab exact DCD793B hands-on drill review', 'other', '2026-11-29'),
  ('https://www.dewalt.com/en-us/support/safety-notices-and-recalls', 'DEWALT safety notices and recalls', 'manufacturer', '2026-11-29'),
  ('https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=DCD793', 'SaferProducts exact-title DCD793 recall API query', 'other', '2026-11-29'),
  ('https://www.amazon.com/dp/B0BY13XZXT', 'Amazon exact DCD793B tool-only destination', 'other', '2026-11-29')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd793b');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.dewalt.com/en-us/product/dcd793b/20v-max-brushless-cordless-12-drilldriver-tool-only' AS url,
         'current exact DCD793B tool-only identity, dimensions, power rating, no-load speed, chuck, worklight, package contents, and current manual links' AS purpose
  UNION ALL SELECT 'https://assets.dewalt.com/GLOBALBOM/QU/DCD793B/1/Instruction_Manual/EN/DCD793-DCD798_NA.pdf',
         'Type 1 operation, weekly cleaning, maintenance, and factory-or-authorized-service boundary'
  UNION ALL SELECT 'https://assets.dewalt.com/GLOBALBOM/QU/DCD793B/1/Instruction_Manual/EN/NA269713_man_DCD793_DCD798_Drill_Driver_Hammerdrill_NA.pdf',
         'alternate current Type 1 manual download linked by the exact product page'
  UNION ALL SELECT 'https://www.toolservicenet.com/en//Dewalt/CORDLESS-DRILLS/DRILLS%2C-20V/20V-BRUSHLESS-COMPACT-DRILL-DRIVER/p/DCD793B_1',
         'current Type 1 catalog snapshot with 13 purchasable entries, 11 positive numeric stock levels, and two zero-level rows still marked in stock'
  UNION ALL SELECT 'https://assets.dewalt.com/GLOBALBOM/QU/DCD793B/1/Exploded_Diagram/EN/E21151.svg',
         'current Type 1 exploded assembly documentation'
  UNION ALL SELECT 'https://support.dewalt.com/hc/en-us/articles/7985430800781-Where-can-I-buy-spare-parts-for-my-tool',
         'manufacturer spare-parts ordering and ServiceNet path retained from prior verified support evidence'
  UNION ALL SELECT 'https://support.dewalt.com/hc/en-us/articles/360012666378-Where-can-I-find-manuals-part-lists-and-diagrams',
         'manufacturer manuals, parts-list, and diagram support path retained from prior verified support evidence'
  UNION ALL SELECT 'https://support.dewalt.com/hc/en-us/articles/360056765252-Where-can-my-product-be-repaired-under-warranty',
         'manufacturer warranty-repair service-center path retained from prior verified support evidence'
  UNION ALL SELECT 'https://www.dewalt.com/en-us/support/warranty',
         'current three-year limited warranty, one-year free service, 90-day money-back guarantee, purchaser, authorized-seller, proof, normal-wear, and abuse boundaries'
  UNION ALL SELECT 'https://www.techgearlab.com/reviews/tools/drill/dewalt-20v-max-brushless-1-2-in-cordless-compact-drill-driver-dcd793b',
         'August 2025 exact-model hands-on drilling and driving tests that do not establish ownership duration or repair history'
  UNION ALL SELECT 'https://www.dewalt.com/en-us/support/safety-notices-and-recalls',
         'bounded current manufacturer safety-notice review'
  UNION ALL SELECT 'https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=DCD793',
         'exact-title recall API query returned an empty result on 2026-11-29; not a universal safety clearance'
  UNION ALL SELECT 'https://www.amazon.com/dp/B0BY13XZXT',
         'exact commercial destination whose current page title and ASIN markers identify the DCD793B tool-only drill/driver'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'dewalt-dcd793b';

UPDATE products
SET variant_notes = 'DCD793B is the exact U.S. 20V MAX brushless cordless 1/2-inch drill/driver tool-only package. DEWALT includes the DCD793 drill/driver and belt hook; battery and charger are sold separately. The current support evidence is for DCD793B Type 1. Do not transfer these findings to the DCD793D1 battery-and-charger kit, the DCD798 hammer drill, the DCD794 ATOMIC drill/driver, XR models, combo kits, batteries, chargers, regional packages, or another type or revision.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'DEWALT currently identifies the exact DCD793B tool-only drill/driver and links two Type 1 manual downloads. The November 29, 2026 ServiceNet snapshot exposed 13 related entries and marked all 13 purchasable and in stock. Eleven reported positive numeric stock levels, including the clamshell, motor-and-switch assembly, forward/reverse actuator, hook, fasteners, spring, rating plate, and warning label. The selector and transmission assemblies reported zero while remaining marked in stock, so the catalog is internally inconsistent and remains a volatile snapshot rather than proof of continued support. An August 4, 2025 TechGearLab review documents hands-on drilling and driving tests of the exact DCD793B, but it is not ownership-duration or repair-history evidence. The bounded current owner search did not produce retrievable qualifying long-duration exact-model ownership history. The exact-title SaferProducts recall query returned an empty result on November 29, 2026; that narrow check is not safety clearance. Expected service life, representative failure rate, annual maintenance cost, repair economics, street price, and a Buy-It-for-Life recommendation remain unverified.',
    expected_service_life_basis = 'Not yet verified. The accepted exact-model evidence is a 2025 hands-on performance review rather than ownership-duration or repair-history evidence, and no retrievable qualifying long-duration exact-model owner report was accepted.',
    last_reviewed_date = '2026-11-29'
WHERE slug = 'dewalt-dcd793b';

UPDATE product_fields
SET raw_value = 'DEWALT identifies DCD793B as the U.S. 20V MAX brushless cordless 1/2-inch drill/driver tool-only package. The current product page lists a 6.38-inch tool-head length, 404 UWO, up to 1,650 no-load RPM, a 1/2-inch ratcheting chuck, and an LED work light. The package includes the DCD793 drill/driver and belt hook; battery and charger are sold separately.',
    display_value = 'DCD793B 20V MAX brushless 1/2-inch drill/driver, tool-only: 6.38-inch head, 404 UWO, up to 1,650 RPM, ratcheting chuck, LED work light, and belt hook; battery and charger sold separately.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.dewalt.com/en-us/product/dcd793b/20v-max-brushless-cordless-12-drilldriver-tool-only'),
    verified_date = '2026-11-29',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd793b')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The exact DCD793B Type 1 ServiceNet catalog exposed 13 related entries on November 29, 2026. All 13 were marked purchasable and in stock. Eleven reported positive numeric stock levels, including the clamshell, motor-and-switch assembly, forward/reverse actuator, hook, spring, fasteners, rating plate, and warning label. The selector and transmission assemblies reported zero while retaining an in-stock status. Catalog controls and stock metadata do not prove successful checkout, complete component coverage, revision fit, or future support.',
    display_value = 'Partial: the Type 1 catalog marked 13 entries purchasable and in stock, with 11 positive numeric stock levels including the clamshell and motor-and-switch assembly; the selector and transmission still showed zero while marked in stock, and this dated snapshot does not guarantee future support.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.toolservicenet.com/en//Dewalt/CORDLESS-DRILLS/DRILLS%2C-20V/20V-BRUSHLESS-COMPACT-DRILL-DRIVER/p/DCD793B_1'),
    verified_date = '2026-11-29',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd793b')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'DEWALT currently links two Type 1 DCD793 and DCD798 instruction-manual downloads covering operation, adjustment, weekly cleaning, maintenance, and safety. Neither is a comprehensive internal owner-repair manual, and the guidance directs repairs, maintenance, and adjustment to a DEWALT factory or authorized service center.',
    display_value = 'No comprehensive internal repair manual verified. The Type 1 owner manual covers operation, adjustment, maintenance, cleaning, and safety, then routes repairs to DEWALT factory or authorized service.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://assets.dewalt.com/GLOBALBOM/QU/DCD793B/1/Instruction_Manual/EN/DCD793-DCD798_NA.pdf'),
    verified_date = '2026-11-29',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd793b')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'The Type 1 manual documents owner care through blowing dirt and dust from air vents with clean, dry air at least once a week and cleaning nonmetallic surfaces with water and mild soap. It directs repairs, maintenance, and adjustment to a DEWALT factory or authorized service center even though ServiceNet currently lists major assemblies.',
    display_value = 'Shop-serviceable through a DEWALT service center: owners clean vents with clean, dry air at least once a week and use water and mild soap on nonmetallic surfaces; internal repairs go to factory or authorized service.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://assets.dewalt.com/GLOBALBOM/QU/DCD793B/1/Instruction_Manual/EN/DCD793-DCD798_NA.pdf'),
    verified_date = '2026-11-29',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd793b')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'The exact DCD793B product page publishes a 3-year limited warranty, 1-year free service, and 90-day satisfaction guarantee. DEWALT current terms extend the limited warranty to the original end-user purchaser for covered defects in materials or workmanship and exclude normal wear and tool abuse; authorized-seller eligibility, proof, and full current terms apply.',
    display_value = 'Three-year limited warranty, one-year free service, and 90-day money-back guarantee for the original end-user purchaser; normal wear, abuse, authorized-seller eligibility, proof, and current DEWALT terms apply.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.dewalt.com/en-us/support/warranty'),
    verified_date = '2026-11-29',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd793b')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-11-29',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd793b')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-11-29',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd793b')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.toolservicenet.com/en//Dewalt/CORDLESS-DRILLS/DRILLS%2C-20V/20V-BRUSHLESS-COMPACT-DRILL-DRIVER/p/DCD793B_1',
    repair_manual_available = 0,
    repair_manual_url = 'https://assets.dewalt.com/GLOBALBOM/QU/DCD793B/1/Instruction_Manual/EN/DCD793-DCD798_NA.pdf',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.toolservicenet.com/en//Dewalt/CORDLESS-DRILLS/DRILLS%2C-20V/20V-BRUSHLESS-COMPACT-DRILL-DRIVER/p/DCD793B_1'),
    verified_date = '2026-11-29'
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd793b');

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
  '3-year limited warranty; 1-year free service; 90-day money-back guarantee',
  'For products stating this package, DEWALT covers the original end-user purchaser for defects due to faulty materials or workmanship for three years and provides one year of free service.',
  'Normal wear and tool abuse are excluded; authorized-seller eligibility, proof, product, regional, and current claim terms must be confirmed with DEWALT.',
  s.id,
  '2026-11-29'
FROM products p
JOIN sources s ON s.url = 'https://www.dewalt.com/en-us/support/warranty'
WHERE p.slug = 'dewalt-dcd793b'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-11-29'
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcd793b')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B0BY13XZXT?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '76');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-11-29');

COMMIT;
