PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.makitatools.com/products/details/XFD15ZB', 'Makita USA XFD15ZB official product page', 'manufacturer', '2026-12-02'),
  ('https://cdn.makitatools.com/apps/cms/doc/prod/XFD/cac6dead-d147-406d-ba4b-19ef50ba65e4_XFD15_IM_885850-949.pdf', 'Makita XFD15 cordless driver-drill instruction manual', 'manufacturer', '2026-12-02'),
  ('https://cdn.makitatools.com/apps/cms/doc/prod/XFD/2ff76fd6-57f3-49ab-b2a7-56d05d27421e_XFD15_PB_Breakdown_XFD15RB,ZB_06-21.pdf', 'Makita XFD15RB and XFD15ZB illustrated parts breakdown dated June 2021', 'manufacturer', '2026-12-02'),
  ('https://cdn.makitatools.com/apps/cms/doc/prod/XFD/a66b334e-8d5f-41ad-a2a6-f19bbcb11ce7_XFD15_NTFE.pdf', 'Makita XFD15 new-tool overview', 'manufacturer', '2026-12-02'),
  ('https://cdn.makitatools.com/apps/PriceManagement/upload/Oct%202026%20Parts%20Price%20List_2026_10_16_0637AM.xlsx', 'Makita USA parts pricing effective October 15 2026', 'manufacturer', '2026-12-02'),
  ('https://www.makitatools.com/service/directrepair', 'Makita Direct Repair service route', 'manufacturer', '2026-12-02'),
  ('https://www.makitatools.com/service/directrepairfaq', 'Makita Direct Repair FAQ and out-of-warranty estimate terms', 'manufacturer', '2026-12-02'),
  ('https://www.makitatools.com/service/warranty', 'Makita USA current warranty policy', 'manufacturer', '2026-12-02'),
  ('https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=XFD15ZB', 'SaferProducts exact-title XFD15ZB recall API query', 'other', '2026-12-02'),
  ('https://www.amazon.com/dp/B09BXZTGR1', 'Amazon exact Makita XFD15ZB tool-only destination', 'other', '2026-12-02')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xfd15zb');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.makitatools.com/products/details/XFD15ZB' AS url,
         'current exact XFD15ZB tool-only identity, dimensions, torque, speed settings, work lights, package boundary, metal jampot construction claim, and product-specific warranty statement' AS purpose
  UNION ALL SELECT 'https://cdn.makitatools.com/apps/cms/doc/prod/XFD/cac6dead-d147-406d-ba4b-19ef50ba65e4_XFD15_IM_885850-949.pdf',
         'current XFD15 operation, inspection, maintenance, battery care, service-center boundary, and model-family specifications'
  UNION ALL SELECT 'https://cdn.makitatools.com/apps/cms/doc/prod/XFD/2ff76fd6-57f3-49ab-b2a7-56d05d27421e_XFD15_PB_Breakdown_XFD15RB,ZB_06-21.pdf',
         'illustrated XFD15RB and XFD15ZB component breakdown dated June 2021'
  UNION ALL SELECT 'https://cdn.makitatools.com/apps/cms/doc/prod/XFD/a66b334e-8d5f-41ad-a2a6-f19bbcb11ce7_XFD15_NTFE.pdf',
         'manufacturer new-tool overview distinguishing the XFD15RB kit from the XFD15ZB bare-tool package'
  UNION ALL SELECT 'https://cdn.makitatools.com/apps/PriceManagement/upload/Oct%202026%20Parts%20Price%20List_2026_10_16_0637AM.xlsx',
         'current manufacturer workbook snapshot with 11 XFD15-labeled rows across 10 distinct descriptions, including major electronic and mechanical assemblies'
  UNION ALL SELECT 'https://www.makitatools.com/service/service-centers',
         'factory and authorized service-center route retained from the prior current support review'
  UNION ALL SELECT 'https://www.makitatools.com/service/directrepair',
         'current direct-repair route with free inbound FedEx shipping, factory technicians, warranty handling, and estimate option for non-warranty repairs'
  UNION ALL SELECT 'https://www.makitatools.com/service/directrepairfaq',
         'current direct-repair details covering warranty evaluation, estimates, Max Repair rates for most models, and separately purchased service-part boundaries'
  UNION ALL SELECT 'https://www.makitatools.com/service/warranty',
         'current three-year lithium-ion tool warranty, repair-or-replace remedy, and published exclusions'
  UNION ALL SELECT 'https://www.reddit.com/r/Makita/comments/1h4ud5v/advice_on_drill/',
         'previously retrieved bounded XFD15 tool-family positive owner comment without exact package, purchase date, ownership duration, workload, or repair history'
  UNION ALL SELECT 'https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=XFD15ZB',
         'exact-title recall API query returned an empty result on 2026-12-02; not a universal safety clearance'
  UNION ALL SELECT 'https://www.amazon.com/dp/B09BXZTGR1',
         'exact commercial destination whose current page title and ASIN markers identify the XFD15ZB tool-only driver-drill'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'makita-xfd15zb';

UPDATE products
SET variant_notes = 'XFD15ZB is the exact U.S. 18V LXT Sub-Compact brushless 1/2-inch driver-drill tool-only package. Makita states that the battery and charger are not included. The current product page also describes a metal jampot design, but that construction claim is not lifespan evidence. Do not transfer these findings to the XFD15SY1B one-battery kit, XFD15RB two-battery kit, XPH15ZB hammer driver-drill, XFD16 products, combo kits, batteries, chargers, regional DDF packages, or another model or revision.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'Makita currently identifies the exact XFD15ZB tool-only driver-drill and publishes an XFD15 instruction manual, a June 2021 illustrated breakdown, and a new-tool overview that separates the XFD15RB kit from the XFD15ZB bare tool. The October 2026 manufacturer price workbook contains 11 XFD15-labeled rows across 10 distinct descriptions: two O-ring part numbers plus the gear assembly, change-lever assembly, housing set, speed-change lever, rear cover, rotor, controller, stator, and terminal. Price-list presence does not prove live stock, successful checkout, compatibility with every production revision, or future supply. Makita Direct Repair currently offers free inbound FedEx shipping to a factory service center, warranty handling, and estimates for non-warranty repairs; the FAQ says Max Repair rates are available for most models, but no XFD15ZB-specific repair ceiling was verified. In a December 2024 Reddit thread, one commenter says an XFD15 paired with a 1.5Ah battery is amazing and highly recommended, but does not identify whether the tool came from the XFD15ZB package or a kit and provides no purchase date, ownership duration, workload, or repair history. A bounded current owner-evidence search produced no retrievable qualifying long-duration exact-model history, so no newer owner source was accepted. The exact-title SaferProducts recall query returned an empty result on December 2, 2026; that narrow check is not safety clearance. Expected service life, representative failure rate, annual maintenance cost, repair economics, street price, and a Buy-It-for-Life recommendation remain not yet verified.',
    expected_service_life_basis = 'Not yet verified. The accepted XFD15 tool-family owner evidence is one positive comment without exact package, purchase date, ownership duration, workload, or repair history, and the current bounded search produced no retrievable qualifying long-duration exact-model history.',
    last_reviewed_date = '2026-12-02'
WHERE slug = 'makita-xfd15zb';

UPDATE product_fields
SET raw_value = 'Makita identifies XFD15ZB as the U.S. 18V LXT Sub-Compact brushless cordless 1/2-inch driver-drill tool-only package. The current page and manual document a 5-7/8-inch overall length, 350 in.lbs. maximum torque, two-speed 0-500 and 0-1,700 RPM transmission, and dual L.E.D. work lights. The package is tool-only; battery and charger are not included.',
    display_value = 'XFD15ZB 18V LXT Sub-Compact brushless 1/2-inch driver-drill, tool-only: 5-7/8-inch length, 350 in.lbs. maximum torque, 0-500/0-1,700 RPM, and dual L.E.D. work lights; battery and charger not included.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.makitatools.com/products/details/XFD15ZB'),
    verified_date = '2026-12-02',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xfd15zb')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The Makita parts-price workbook effective October 15, 2026 contains 11 XFD15-labeled rows across 10 distinct descriptions. Two separate part numbers are listed for O-RING 16.5; the other rows name the gear assembly, change-lever assembly, housing set, speed-change lever, rear cover, rotor, controller, stator, and terminal. The June 2021 XFD15RB and XFD15ZB illustrated breakdown documents additional component numbers. Price-list presence does not prove live inventory, successful checkout, revision fit, or future supply.',
    display_value = 'Partial: the October 2026 manufacturer price list contains 11 model-labeled rows across 10 distinct descriptions, including the gear assembly, housing set, rotor, controller, stator, and terminal; price-list presence does not prove live stock, revision fit, or future supply.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/PriceManagement/upload/Oct%202026%20Parts%20Price%20List_2026_10_16_0637AM.xlsx'),
    verified_date = '2026-12-02',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xfd15zb')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'Makita publishes an XFD15 instruction manual covering operation, inspection, maintenance, battery care, accessory setup, and basic troubleshooting, plus a separate June 2021 illustrated XFD15RB and XFD15ZB component breakdown. Neither document provides comprehensive internal diagnostics or owner repair procedures, and the manual directs repairs, other maintenance, and adjustment to Makita authorized or factory service centers using Makita replacement parts.',
    display_value = 'No comprehensive internal repair manual verified. The XFD15 instruction manual covers operation, inspection, maintenance, battery care, accessory setup, and basic troubleshooting; the illustrated breakdown identifies components without internal diagnostic or repair procedures.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/cms/doc/prod/XFD/cac6dead-d147-406d-ba4b-19ef50ba65e4_XFD15_IM_885850-949.pdf'),
    verified_date = '2026-12-02',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xfd15zb')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'The owner manual tells users to wipe dirt from the work-light lens with a dry cloth and directs repairs, other maintenance, and adjustment to Makita authorized or factory service centers. Makita Direct Repair currently provides free inbound FedEx shipping to a factory service center and no-cost covered warranty work; non-warranty customers may request an estimate, and the FAQ says Max Repair rates are available for most models without publishing an XFD15ZB-specific ceiling.',
    display_value = 'Shop-serviceable through Makita authorized or factory service: owner care includes a dry cloth for the work-light lens; Direct Repair offers free inbound shipping, no-cost covered warranty work, and an estimate or Max Repair rate for most non-warranty models, but no XFD15ZB-specific repair ceiling was verified.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.makitatools.com/service/directrepair'),
    verified_date = '2026-12-02',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xfd15zb')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'Makita currently warrants lithium-ion tools against defects in workmanship and materials for three years from original purchase and states that, after inspection, it will repair or replace covered products without charge. Published exclusions include attempted third-party repairs, normal wear, abuse, misuse, improper maintenance or operation, non-genuine batteries, and alterations.',
    display_value = 'Three-year limited warranty for the Makita lithium-ion tool against defects in workmanship and materials, with repair or replacement after inspection; attempted third-party repairs, normal wear, abuse, misuse, improper maintenance or operation, non-genuine batteries, alterations, and current terms apply.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.makitatools.com/service/warranty'),
    verified_date = '2026-12-02',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xfd15zb')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-02',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xfd15zb')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-02',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xfd15zb')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://cdn.makitatools.com/apps/PriceManagement/upload/Oct%202026%20Parts%20Price%20List_2026_10_16_0637AM.xlsx',
    repair_manual_available = 0,
    repair_manual_url = 'https://cdn.makitatools.com/apps/cms/doc/prod/XFD/cac6dead-d147-406d-ba4b-19ef50ba65e4_XFD15_IM_885850-949.pdf',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/PriceManagement/upload/Oct%202026%20Parts%20Price%20List_2026_10_16_0637AM.xlsx'),
    verified_date = '2026-12-02'
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xfd15zb');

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
  '3-year limited warranty for Makita lithium-ion tools',
  'Makita states that covered lithium-ion tools are warranted against defects in workmanship and materials for three years from original purchase and may be repaired or replaced without charge after inspection.',
  'Published exclusions include attempted third-party repairs, normal wear, abuse, misuse, improper maintenance or operation, use of non-genuine batteries, and alterations; current product, regional, and claim terms apply.',
  s.id,
  '2026-12-02'
FROM products p
JOIN sources s ON s.url = 'https://www.makitatools.com/service/warranty'
WHERE p.slug = 'makita-xfd15zb'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-02'
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xfd15zb')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B09BXZTGR1?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '77');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-02');

COMMIT;
