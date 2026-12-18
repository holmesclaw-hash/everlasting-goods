PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.sawstop.com/product/jobsite-saw-pro-jss-120a60', 'SawStop JSS-120A60 official product page', 'manufacturer', '2026-12-18'),
  ('https://www.sawstop.com/wp-content/uploads/2026/04/Jobsite-Saw-Pro-Owners-Manual.pdf', 'SawStop Jobsite Saw Pro owner''s manual, Rev F January 2025', 'manufacturer', '2026-12-18'),
  ('https://www.sawstop.com/wp-content/uploads/2026/04/Parts-Lists-JSS-Pro-WEB-1.pdf', 'SawStop Jobsite Saw Pro parts lists', 'manufacturer', '2026-12-18'),
  ('https://www.sawstop.com/product-category/parts/jss/jss-120a60/', 'SawStop JSS-120A60 official parts store', 'manufacturer', '2026-12-18'),
  ('https://www.sawstop.com/wp-content/uploads/2025/10/Belt-Replacing-JSS-Belt-Motor.pdf', 'SawStop Jobsite Saw belt replacement procedure', 'manufacturer', '2026-12-18'),
  ('https://www.sawstop.com/wp-content/uploads/2025/10/Switchbox-JSS-Switchbox-Replacement.pdf', 'SawStop JSS-120A60 switch-box replacement procedure', 'manufacturer', '2026-12-18'),
  ('https://www.sawstop.com/support/warranty-information/', 'SawStop current warranty information', 'manufacturer', '2026-12-18'),
  ('https://www.reddit.com/r/sawstop/comments/1skd1ue/jobsite_pro_fence/ofz15fk/', 'Five-year SawStop JSS Pro owner report', 'owner-report', '2026-12-18'),
  ('https://api.pullpush.io/reddit/search/comment/?link_id=1skd1ue&size=100', 'Current retrieval of five-year SawStop JSS Pro owner report', 'owner-report', '2026-12-18'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC recall listing CSV', 'first-party', '2026-12-18'),
  ('https://www.amazon.com/dp/B07WV5X277', 'Amazon ASIN B07WV5X277 route; exact JSS identity previously verified', 'other', '2026-12-18')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-jss-120a60');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.sawstop.com/product/jobsite-saw-pro-jss-120a60' AS url,
         'current exact package identity, full-set cart boundary, dimensions, weights, capacities, included items, and warranty summary' AS purpose
  UNION ALL SELECT 'https://www.sawstop.com/wp-content/uploads/2026/04/Jobsite-Saw-Pro-Owners-Manual.pdf',
         'Rev F January 2025 owner operation, maintenance, user-replaceable parts, guard and cabinet cleaning, power-cord boundary, adjustment, and troubleshooting'
  UNION ALL SELECT 'https://www.sawstop.com/wp-content/uploads/2026/04/Parts-Lists-JSS-Pro-WEB-1.pdf',
         '20-page exploded parts document with 364 numeric-format occurrences representing 362 distinct JSS, JSS-RDC, and MC-JSS codes'
  UNION ALL SELECT 'https://www.sawstop.com/product-category/parts/jss/jss-120a60/',
         'current exact-model route exposing 11 parts-category links without universal live-stock proof'
  UNION ALL SELECT 'https://www.sawstop.com/wp-content/uploads/2025/10/Belt-Replacing-JSS-Belt-Motor.pdf',
         'official Jobsite Saw belt replacement procedure, tools, safety requirements, and disassembly boundary'
  UNION ALL SELECT 'https://www.sawstop.com/wp-content/uploads/2025/10/Switchbox-JSS-Switchbox-Replacement.pdf',
         'official exact JSS-120A60 switch-box replacement procedure, tools, safety requirements, and disassembly boundary'
  UNION ALL SELECT 'https://www.sawstop.com/support/warranty-information/',
         'current two-year registered-new and one-year refurbished Jobsite Saw warranty terms and exclusions'
  UNION ALL SELECT 'https://www.reddit.com/r/sawstop/comments/1skd1ue/jobsite_pro_fence/ofz15fk/',
         'anecdotal five-year JSS Pro-family owner report about fence play under excessive side pressure'
  UNION ALL SELECT 'https://api.pullpush.io/reddit/search/comment/?link_id=1skd1ue&size=100',
         'current exact retrieval of the five-year JSS Pro-family owner report'
  UNION ALL SELECT 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv',
         'bounded exact-term search of the current downloadable CPSC recall listing'
  UNION ALL SELECT 'https://www.amazon.com/dp/B07WV5X277',
         'current route resolution without product-title exposure; exact-model identity remains based on the prior October 2 2026 verification'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'sawstop-jss-120a60';

UPDATE products
SET variant_notes = 'JSS-120A60 is the United States 120V/60Hz Jobsite Saw Pro sold and shipped only as a full set with its mobile cart and high/low fence. The 230V JSS-230A50I, legacy JSS-MCA, and smaller CTS-120A60 Compact Table Saw remain separate models and configurations.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'SawStop currently identifies JSS-120A60 as the full-set 120V, 15A, 10-inch Jobsite Saw Pro package with a 113-pound saw-and-cart weight, collapsible mobile cart, high/low fence, 25-1/2-inch right rip capacity, and the listed safety and setup components. The 20-page parts document contains 364 numeric-format code occurrences representing 362 distinct JSS, JSS-RDC, and MC-JSS codes, while the current exact-model store exposes 11 parts categories. These sources do not prove universal live stock, successful checkout, complete coverage, production-revision compatibility, or future supply. The Rev F January 2025 owner manual documents user-replaceable parts, guard and cabinet cleaning, power-cord inspection and authorized replacement, alignment, adjustment, and troubleshooting. Separate official procedures document belt and exact-model switch-box replacement with safety warnings and substantial disassembly, supporting competent shop service rather than unrestricted novice internal repair. Current warranty terms provide two years for a registered new Jobsite Saw and one year for a refurbished Jobsite Saw Pro, subject to purchaser, distributor, maintenance, modification, and use-location boundaries. Owner evidence remains anecdotal and family-level: one five-year JSS Pro-family owner report describes fence play only under excessive side pressure. It does not establish exact U.S. SKU identity, controlled workload, complete repair history, representative service life, failure rate, annual maintenance cost, or repair economics. A bounded search of the current 10,178-row CPSC listing returned no exact JSS-120A60, JSS120A60, B07WV5X277, Jobsite Saw Pro, or SawStop text match; this is not safety clearance. The Amazon B07WV5X277 route still resolves, but current text retrieval did not expose a product title, so the affiliate destination retains its October 2, 2026 verification date instead of claiming a fresh identity verification. Expected service life, representative failure rate, annual maintenance cost, complete repair economics, current street price, and a Buy-It-for-Life recommendation remain unverified.',
    expected_service_life_basis = 'Not yet verified. Accepted duration evidence is one anecdotal five-year JSS Pro-family owner report about fence behavior; it does not establish exact U.S. JSS-120A60 package identity, controlled workload, repair history, representative service life, or failure rate.',
    last_reviewed_date = '2026-12-18'
WHERE slug = 'sawstop-jss-120a60';

UPDATE product_fields
SET raw_value = 'SawStop identifies JSS-120A60 as the United States full-set Jobsite Saw Pro package with a 120 VAC, 60 Hz universal motor, 15-amp rating, 10-inch blade, 25-1/2-inch maximum rip to the right, 3-1/8-inch maximum cut at 0 degrees, 113-pound saw-and-cart weight, high/low T-style fence, collapsible mobile cart, and no cartless option. Open-cart dimensions are 48 inches wide by 29 inches deep by 36 inches high; closed-cart dimensions are 26-1/2 inches wide by 29 inches deep by 45 inches high.',
    display_value = '120V, 15A 10-inch, 113-pound saw-and-mobile-cart package with 25-1/2-inch right rip capacity; full-set package only.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/product/jobsite-saw-pro-jss-120a60'),
    verified_date = '2026-12-18',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-jss-120a60')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The current 20-page parts-document extraction contains 364 numeric-format code occurrences representing 362 distinct JSS, JSS-RDC, and MC-JSS codes. The exact-model store exposes 11 current categories covering keys, blade guards, arbor hardware, motor components, mobile-cart parts, fence and rail parts, rulers, belts, brake cartridges, inserts, and other replacement parts. This supports partial documented parts availability but does not prove universal live stock, successful checkout, complete coverage, production-revision compatibility, or future supply.',
    display_value = 'Partial: 362 distinct numeric-format codes in the parts document and 11 current parts categories; the sources do not prove universal live stock or future supply.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/product-category/parts/jss/jss-120a60/'),
    verified_date = '2026-12-18',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-jss-120a60')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'SawStop publishes a Rev F January 2025 owner manual covering operation, maintenance, user-replaceable parts, cleaning, adjustment, troubleshooting, cartridge work, and illustrated component identification. SawStop separately publishes detailed procedures for belt replacement and exact JSS-120A60 switch-box replacement. Together these documents materially support maintenance and bounded component replacement but are not a comprehensive component-level repair manual.',
    display_value = 'January 2025 owner operation and maintenance manual plus belt and exact-model switch-box procedures; not a comprehensive repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/wp-content/uploads/2026/04/Jobsite-Saw-Pro-Owners-Manual.pdf'),
    verified_date = '2026-12-18',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-jss-120a60')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owner maintenance includes blade, cartridge, insert, riving-knife, blade-guard, and spreader replacement; guard and cabinet cleaning; fence, insert, blade, and extension-table adjustment; and power-cord inspection. A damaged power cord must be replaced by SawStop or an authorized service agent. Official belt and switch-box procedures require power disconnection, tools, a helper, saw removal from the cart, inversion, base-cover removal, and internal disassembly. This supports competent shop service rather than unrestricted novice internal repair.',
    display_value = 'Shop-serviceable: guard and cabinet cleaning, adjustments, and power cord inspection plus documented belt and switch-box work requiring substantial disassembly; cord replacement remains authorized-service work.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/wp-content/uploads/2025/10/Switchbox-JSS-Switchbox-Replacement.pdf'),
    verified_date = '2026-12-18',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-jss-120a60')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'The current SawStop warranty page provides the original retail purchaser of a new Jobsite Saw from an authorized SawStop distributor a two-year defect warranty from purchase with product registration and provides one year for a refurbished Jobsite Saw Pro. Misuse, abuse, negligence, accidents, normal wear, unauthorized repair or alteration, lack of maintenance, unauthorized modification, and operation outside the distributor country are excluded.',
    display_value = 'Two-year warranty with registration for an eligible new Jobsite Saw; one-year warranty for a refurbished Jobsite Saw Pro.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/support/warranty-information/'),
    verified_date = '2026-12-18',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-jss-120a60')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-18',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-jss-120a60')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-18',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-jss-120a60')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.sawstop.com/product-category/parts/jss/jss-120a60/',
    repair_manual_available = 1,
    repair_manual_url = 'https://www.sawstop.com/wp-content/uploads/2025/10/Switchbox-JSS-Switchbox-Replacement.pdf',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/wp-content/uploads/2025/10/Switchbox-JSS-Switchbox-Replacement.pdf'),
    verified_date = '2026-12-18'
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-jss-120a60');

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
  'Two years for a registered new Jobsite Saw; one year for a refurbished Jobsite Saw Pro.',
  'Original retail purchaser buying from an authorized SawStop distributor, subject to current registration and proof-of-purchase requirements.',
  'Misuse, abuse, negligence, accidents, normal wear, unauthorized repair or alteration, lack of maintenance, unauthorized modification, and operation outside the distributor country are excluded.',
  s.id,
  '2026-12-18'
FROM products p
JOIN sources s ON s.url = 'https://www.sawstop.com/support/warranty-information/'
WHERE p.slug = 'sawstop-jss-120a60'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '93');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-18');

COMMIT;
