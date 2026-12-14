PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.milwaukeetool.com/products/details/m18-fuel-1-2-hammer-drill-driver-cordless-power-tool/2904-20', 'Milwaukee 2904-20 official product page', 'manufacturer', '2026-12-14'),
  ('https://documents.milwaukeetool.com/58-14-9998d1.pdf', 'Milwaukee 2903-20 and 2904-20 operator manual', 'manufacturer', '2026-12-14'),
  ('https://documents.milwaukeetool.com/54-24-2990R.pdf', 'Milwaukee 2904-20 service parts list revised May 2025', 'manufacturer', '2026-12-14'),
  ('https://www.milwaukeetool.com/support/registration-and-warranty', 'Milwaukee current registration, warranty, and repair policy', 'manufacturer', '2026-12-14'),
  ('https://service.milwaukeetool.com/support', 'Milwaukee eService support route', 'manufacturer', '2026-12-14'),
  ('https://www.reddit.com/r/MilwaukeeTool/comments/1su3pj4/milwaukee_5_year_warranty_is_not_a_joke/', 'Milwaukee 2904-20 owner replacement after a 2025 failure', 'owner-report', '2026-12-14'),
  ('https://www.reddit.com/r/MilwaukeeTool/comments/1sa31uk/warranty_disappointment_saga/', 'Milwaukee 2904-20 unresolved chuck or gearbox wobble service report', 'owner-report', '2026-12-14'),
  ('https://www.reddit.com/r/MilwaukeeTool/comments/16g1f1f/defective_chuck_on_the_2904_need_help/', 'Milwaukee 2904 replacement chuck resolved binding report', 'owner-report', '2026-12-14'),
  ('https://www.reddit.com/r/MilwaukeeTool/comments/1kac41w/a_positive_post_about_the_warranty_process/', 'Milwaukee 2904-20 six-month stuck-hammer repair report', 'owner-report', '2026-12-14'),
  ('https://www.reddit.com/r/MilwaukeeTool/comments/1pi26ft/any_long_term_users_of_the_gen_4_m18_fuel_drills/', 'Milwaukee 2904 three-year daily-use owner report', 'owner-report', '2026-12-14'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC recall listing CSV', 'first-party', '2026-12-14'),
  ('https://www.amazon.com/dp/B0BB854SJ8', 'Amazon exact Milwaukee 2904-20 destination', 'other', '2026-12-14')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-2904-20');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.milwaukeetool.com/products/details/m18-fuel-1-2-hammer-drill-driver-cordless-power-tool/2904-20' AS url,
         'current exact tool-only package identity, included items, performance specifications, and linked documentation' AS purpose
  UNION ALL SELECT 'https://documents.milwaukeetool.com/58-14-9998d1.pdf',
         'exact-model operating specifications, AutoStop procedure, owner maintenance, inspection interval, and authorized-service boundary'
  UNION ALL SELECT 'https://documents.milwaukeetool.com/54-24-2990R.pdf',
         'May 2025 exact-model service list with 30 main figure lines, 21 listed part numbers, nine unnumbered figures, and chuck replacement procedures'
  UNION ALL SELECT 'https://www.milwaukeetool.com/support/registration-and-warranty',
         'current five-year power-tool warranty, normal-wear exclusions, free qualifying repairs, and Lightning Max Repair boundary'
  UNION ALL SELECT 'https://service.milwaukeetool.com/support',
         'current eService support route without a public exact-model repair ceiling'
  UNION ALL SELECT 'https://www.reddit.com/r/MilwaukeeTool/comments/1su3pj4/milwaukee_5_year_warranty_is_not_a_joke/',
         'anecdotal exact-model report: bought in 2022, failure beginning in 2025, and warranty replacement in April 2026'
  UNION ALL SELECT 'https://www.reddit.com/r/MilwaukeeTool/comments/1sa31uk/warranty_disappointment_saga/',
         'anecdotal exact-model report: new November 2025 tool developed chuck or gearbox wobble after one hole with unresolved April 2026 service outcome'
  UNION ALL SELECT 'https://www.reddit.com/r/MilwaukeeTool/comments/16g1f1f/defective_chuck_on_the_2904_need_help/',
         'anecdotal exact-model report that replacement of the chuck resolved binding without a complete duration or cost record'
  UNION ALL SELECT 'https://www.reddit.com/r/MilwaukeeTool/comments/1kac41w/a_positive_post_about_the_warranty_process/',
         'anecdotal exact-model six-month stuck-hammer report followed by a positive factory-repair outcome'
  UNION ALL SELECT 'https://www.reddit.com/r/MilwaukeeTool/comments/1pi26ft/any_long_term_users_of_the_gen_4_m18_fuel_drills/',
         'anecdotal exact-model three-year daily-use report with continued operation, chuck slippage, and a sticking mode collar'
  UNION ALL SELECT 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv',
         'bounded exact-term search of the current downloadable CPSC recall listing'
  UNION ALL SELECT 'https://www.amazon.com/dp/B0BB854SJ8',
         'current exact ASIN and canonical Milwaukee 2904-20 commercial destination; no price, rating, seller, or availability claim'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'milwaukee-2904-20';

UPDATE products
SET variant_notes = 'Catalog 2904-20 is the U.S. M18 FUEL 1/2-inch Hammer Drill/Driver tool-only package. Milwaukee lists 1,400 in-lbs of peak torque, up to 2,100 RPM, a 6.9-inch body, AutoStop bind-up control, an all-metal 1/2-inch ratcheting chuck, and a mechanical clutch. The box lists one 2904-20 tool, one side handle, and one belt clip; no battery or charger is listed.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'Milwaukee currently identifies catalog 2904-20 as the M18 FUEL 1/2-inch Hammer Drill/Driver tool-only package with 1,400 in-lbs of peak torque, up to 2,100 RPM, a 6.9-inch body, AutoStop bind-up control, an all-metal 1/2-inch ratcheting chuck, and a mechanical clutch. The package lists the tool, side handle, and belt clip without a battery or charger. The operator manual confirms the exact 2904-20 identity, speed and impact ranges, torque, AutoStop procedure, owner cleaning, battery-contact care, operating inspection, and a six-month-to-one-year service inspection interval; it says not to disassemble the tool and routes all repairs to Milwaukee service. The revised May 2025 exact-model service list contains 30 main figure lines: 21 carry listed part numbers and nine do not. Across the main list and accessory table, it prints 22 unique part numbers for fasteners and service assemblies including the chuck, housing, rotor, electronic, side handle, lens or label, and gearbox, while providing chuck removal and installation procedures. This document does not prove live inventory, successful checkout, compatibility with every production revision, or future supply. Milwaukee currently describes free repair or replacement for qualifying warranty claims and Lightning Max Repair for nonqualifying or out-of-warranty tools, but neither the public warranty page nor the anonymous eService landing page publishes a 2904-20-specific ceiling. Current power-tool terms cover the original purchaser for five years against defects in material and workmanship, subject to examination and exclusions for unauthorized repair attempts, misuse, alterations, abuse, normal wear, lack of maintenance, and accidents; chucks are specifically listed as normal-wear parts. Exact-model owner evidence remains mixed and anecdotal: one respondent reported three years of daily use with continued operation but chuck slippage and a mode collar that sometimes needs lubricant; another said a tool bought in 2022 began failing in 2025 and was replaced under warranty in April 2026 after repeated contacts; a separate owner reported a November 2025 purchase that developed chuck or gearbox wobble after one hole and remained unresolved after repeated service attempts in April 2026; another reported a stuck hammer function after about six months and a positive factory-repair outcome; and a 2023 owner said a replacement chuck resolved binding without giving a complete ownership-duration or repair-cost record. These reports do not establish representative service life, failure rate, annual maintenance cost, complete repair economics, or a Buy-It-for-Life recommendation. The 10,157-row CPSC downloadable recall listing, current through November 25, 2026, returned no exact 2904-20 or B0BB854SJ8 text match; a broad 2904 search produced unrelated records, so this bounded search is not safety clearance. Amazon currently returns ASIN B0BB854SJ8 with the canonical Milwaukee 2904-20 Hammer Drill/Driver path and a Milwaukee M18 FUEL 1/2-inch Hammer Drill/Driver title, but this record publishes no Amazon price, rating, seller, or availability claim. Expected service life, representative failure rate, annual maintenance cost, complete repair economics, current street price, and a Buy-It-for-Life recommendation remain not yet verified.',
    expected_service_life_basis = 'Not yet verified. Accepted exact-model evidence includes a three-year daily-use report with chuck and mode-collar issues, a tool bought in 2022 that reportedly began failing in 2025 before replacement in April 2026, an unresolved near-new-tool wobble report, and a six-month stuck-hammer repair report; none provides controlled workload, complete repair history, or representative sampling.',
    last_reviewed_date = '2026-12-14'
WHERE slug = 'milwaukee-2904-20';

UPDATE product_fields
SET raw_value = 'Catalog 2904-20 is Milwaukee''s U.S. M18 FUEL 1/2-inch Hammer Drill/Driver tool-only package. Milwaukee lists 1,400 in-lbs of peak torque, up to 2,100 RPM, a 6.9-inch body, AutoStop bind-up control, an all-metal 1/2-inch ratcheting chuck, and a mechanical clutch. The package lists one tool, one side handle, and one belt clip; no battery or charger is listed.',
    display_value = '2904-20 M18 FUEL 1/2-inch Hammer Drill/Driver: 1,400 in-lbs, up to 2,100 RPM, 6.9-inch body, AutoStop, tool-only.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.milwaukeetool.com/products/details/m18-fuel-1-2-hammer-drill-driver-cordless-power-tool/2904-20'),
    verified_date = '2026-12-14',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-2904-20')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The revised May 2025 exact-model service list contains 30 main figure lines. Twenty-one carry listed part numbers and nine use dashes instead of standalone part numbers. Across the main list and accessory subtable, the document prints 22 unique part numbers and provides chuck-screw and keyless-chuck replacement procedures. It does not prove live inventory, successful checkout, compatibility with every production revision, or future supply.',
    display_value = 'Partial: the May 2025 list has 30 main figure lines, 21 with listed part numbers and nine without; it includes chuck procedures, but live orderability is not verified.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://documents.milwaukeetool.com/54-24-2990R.pdf'),
    verified_date = '2026-12-14',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-2904-20')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'Milwaukee publishes a combined 2903-20 and 2904-20 operator manual covering operation, the exact 2904-20 speed, impact, torque, and AutoStop controls, owner cleaning, battery-contact care, inspection, and service intervals. It says never to disassemble the tool and directs all repairs to Milwaukee service. The separate service-parts list supplies technician procedures but is not presented as an owner-repair manual.',
    display_value = 'Official operator manual covers AutoStop, use, cleaning, and inspection; it is not an owner-repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://documents.milwaukeetool.com/58-14-9998d1.pdf'),
    verified_date = '2026-12-14',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-2904-20')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owner care covers clearing vents, exterior cleaning with mild soap and a damp cloth, operating inspection, and cleaning battery contacts. Milwaukee recommends service inspection after six months to one year depending on use and routes internal repairs to a Milwaukee service facility. The current warranty page offers Lightning Max Repair for nonqualifying or out-of-warranty tools, but no public 2904-20-specific ceiling is published.',
    display_value = 'Owner care covers cleaning, battery contacts, and inspection; after six months to one year, internal repairs route to a Milwaukee service facility. Lightning Max Repair has no public model-specific ceiling.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://documents.milwaukeetool.com/58-14-9998d1.pdf'),
    verified_date = '2026-12-14',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-2904-20')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'Milwaukee''s current power-tool policy covers the original purchaser for five years from purchase against defects in material and workmanship, subject to examination and published conditions. Unauthorized repair attempts, misuse, alterations, abuse, normal wear, lack of maintenance, and accidents are excluded; chucks are specifically listed among normal-wear parts.',
    display_value = '5-year limited power-tool warranty for the original purchaser; chucks are specifically listed as normal-wear parts.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.milwaukeetool.com/support/registration-and-warranty'),
    verified_date = '2026-12-14',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-2904-20')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-14',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-2904-20')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-14',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-2904-20')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://documents.milwaukeetool.com/54-24-2990R.pdf',
    repair_manual_available = 0,
    repair_manual_url = 'https://documents.milwaukeetool.com/58-14-9998d1.pdf',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://documents.milwaukeetool.com/54-24-2990R.pdf'),
    verified_date = '2026-12-14'
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-2904-20');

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
  '5-year limited power-tool warranty.',
  'For the original purchaser, Milwaukee may repair or replace power-tool parts it determines defective in material or workmanship during the five-year period, subject to current terms and exceptions.',
  'Unauthorized repair attempts, misuse, alterations, abuse, normal wear, lack of maintenance, and accidents are excluded; chucks are specifically listed as normal-wear parts.',
  s.id,
  '2026-12-14'
FROM products p
JOIN sources s ON s.url = 'https://www.milwaukeetool.com/support/registration-and-warranty'
WHERE p.slug = 'milwaukee-2904-20'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-14'
WHERE product_id = (SELECT id FROM products WHERE slug = 'milwaukee-2904-20')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B0BB854SJ8?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '89');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-14');

COMMIT;
