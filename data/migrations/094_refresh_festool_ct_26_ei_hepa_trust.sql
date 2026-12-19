PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.festoolusa.com/products/dust-extractors/workshop-dust-extractors/577871---ct-26-ei-hepa-us', 'Festool CT 26 EI HEPA order 577871 product page', 'manufacturer', '2026-12-19'),
  ('https://www.festoolusa.com/product-downloads/file?path=94abd537-e2d9-11ef-8a5c-005056b3ad01.pdf', 'Festool CT 26/36/48 EI operating instructions, 2024-07-30', 'manufacturer', '2026-12-19'),
  ('https://www.festoolusa.com/service/repair-service/spare-parts', 'Festool USA spare-parts catalog and repair policy', 'manufacturer', '2026-12-19'),
  ('https://www.festoolusa.com/service/warranty-all-inclusive/service-terms-and-conditions', 'Festool USA Limited Warranty all-inclusive terms', 'manufacturer', '2026-12-19'),
  ('https://www.festoolusa.com/-/media/tts/fcp/festool-usa/downloads/press-releases/festool_2025_springlaunch_press-release.pdf', 'Festool February 2025 spring launch press release', 'manufacturer', '2026-12-19'),
  ('https://www.reddit.com/r/Carpentry/comments/1knreo4/do_i_need_to_get_a_festool_vacuum/', 'CT-26-family eight-year daily-use owner discussion', 'owner-report', '2026-12-19'),
  ('https://api.pullpush.io/reddit/search/comment/?link_id=1knreo4&size=100', 'Retrieval of CT-26-family eight-year daily-use owner comment', 'owner-report', '2026-12-19'),
  ('https://www.reddit.com/r/Festool_Public/comments/1nlpbvq/ct26_ei_wont_power_on/', 'Exact CT26 EI short-duration power-button failure report', 'owner-report', '2026-12-19'),
  ('https://api.pullpush.io/reddit/search/submission/?ids=1nlpbvq', 'Retrieval of exact CT26 EI short-duration failure report', 'owner-report', '2026-12-19'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC downloadable recall listing', 'first-party', '2026-12-19'),
  ('https://www.amazon.com/dp/B0DYK9VDC1', 'Amazon exact Festool CT 26 EI HEPA order 577871 destination', 'other', '2026-12-19')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'festool-ct-26-ei-hepa');

INSERT INTO product_sources
SELECT p.id, s.id, 'exact United States order number, current package, technical specifications, and product-page size and weight'
FROM products p, sources s
WHERE p.slug = 'festool-ct-26-ei-hepa'
  AND s.url = 'https://www.festoolusa.com/products/dust-extractors/workshop-dust-extractors/577871---ct-26-ei-hepa-us';
INSERT INTO product_sources
SELECT p.id, s.id, 'July 30 2024 operating instructions, conflicting manual size and weight, owner maintenance, and authorized-service boundaries'
FROM products p, sources s
WHERE p.slug = 'festool-ct-26-ei-hepa'
  AND s.url = 'https://www.festoolusa.com/product-downloads/file?path=94abd537-e2d9-11ef-8a5c-005056b3ad01.pdf';
INSERT INTO product_sources
SELECT p.id, s.id, 'current online spare-parts route, T-Nr lookup, final-sale terms, and authorized-repair policy'
FROM products p, sources s
WHERE p.slug = 'festool-ct-26-ei-hepa'
  AND s.url = 'https://www.festoolusa.com/service/repair-service/spare-parts';
INSERT INTO product_sources
SELECT p.id, s.id, 'current United States three-year defect coverage, proof-of-purchase requirement, and exclusions'
FROM products p, sources s
WHERE p.slug = 'festool-ct-26-ei-hepa'
  AND s.url = 'https://www.festoolusa.com/service/warranty-all-inclusive/service-terms-and-conditions';
INSERT INTO product_sources
SELECT p.id, s.id, 'March 26 2025 United States availability date for order 577871'
FROM products p, sources s
WHERE p.slug = 'festool-ct-26-ei-hepa'
  AND s.url = 'https://www.festoolusa.com/-/media/tts/fcp/festool-usa/downloads/press-releases/festool_2025_springlaunch_press-release.pdf';
INSERT INTO product_sources
SELECT p.id, s.id, 'canonical CT-26-family eight-year daily-use owner discussion'
FROM products p, sources s
WHERE p.slug = 'festool-ct-26-ei-hepa'
  AND s.url = 'https://www.reddit.com/r/Carpentry/comments/1knreo4/do_i_need_to_get_a_festool_vacuum/';
INSERT INTO product_sources
SELECT p.id, s.id, 'retrievable CT-26-family eight-year daily-use owner comment'
FROM products p, sources s
WHERE p.slug = 'festool-ct-26-ei-hepa'
  AND s.url = 'https://api.pullpush.io/reddit/search/comment/?link_id=1knreo4&size=100';
INSERT INTO product_sources
SELECT p.id, s.id, 'canonical exact CT26 EI short-duration power-button failure report without completed repair outcome'
FROM products p, sources s
WHERE p.slug = 'festool-ct-26-ei-hepa'
  AND s.url = 'https://www.reddit.com/r/Festool_Public/comments/1nlpbvq/ct26_ei_wont_power_on/';
INSERT INTO product_sources
SELECT p.id, s.id, 'retrievable exact CT26 EI short-duration power-button failure report'
FROM products p, sources s
WHERE p.slug = 'festool-ct-26-ei-hepa'
  AND s.url = 'https://api.pullpush.io/reddit/search/submission/?ids=1nlpbvq';
INSERT INTO product_sources
SELECT p.id, s.id, 'bounded exact-identifier and brand recall-list scan, not safety clearance'
FROM products p, sources s
WHERE p.slug = 'festool-ct-26-ei-hepa'
  AND s.url = 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv';
INSERT INTO product_sources
SELECT p.id, s.id, 'current exact-model commercial destination identity without price, rating, seller, or availability publication'
FROM products p, sources s
WHERE p.slug = 'festool-ct-26-ei-hepa'
  AND s.url = 'https://www.amazon.com/dp/B0DYK9VDC1';

UPDATE products
SET variant_notes = 'Festool order number 577871 is the United States CT 26 EI HEPA package with Bluetooth functions. It must not be conflated with the earlier CT 26 E, CT 26 E AC AutoClean, non-U.S. packages, or larger CT 36/48 variants.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'Festool announced order 577871 for United States availability beginning March 26, 2025. One owner reported daily use of a CT-26-family extractor for more than eight years, but did not identify the EI generation or order 577871. A separate exact CT26 EI owner reported a power-button failure after only about six run-time hours and a few months of ownership, with no retrieved completed repair outcome. A case-insensitive scan of the current 10,178-row CPSC listing returned no exact 577871, B0DYK9VDC1, CT 26 EI, or CT26 EI text match; the only Festool brand match was the unrelated 2013 TS 55 REQ plunge-cut saw recall, so this bounded result is not safety clearance. Current Amazon text identifies B0DYK9VDC1 as the exact Festool 577871 CT 26 EI HEPA destination as of December 19, 2026, but the record publishes no Amazon price, rating, seller, or availability. Exact-generation expected service life, representative failure rate, annual maintenance cost, complete repair economics, current street price, and a Buy-It-for-Life recommendation remain unverified.',
    last_reviewed_date = '2026-12-19'
WHERE slug = 'festool-ct-26-ei-hepa';

UPDATE product_fields
SET raw_value = 'Festool order number 577871 is the United States 120 VAC CT 26 EI HEPA package with a 26-liter container, 24-liter filter-bag capacity, 138 CFM maximum volume flow, 96 inches of static water lift, HEPA main filter, SELFCLEAN bag, smooth antistatic hose, Bluetooth remote-start functions, and Festool-app connectivity. Current official documents conflict on assembled size and weight: the product page states 30.64 pounds and 25 by 14 by 22 inches, while the July 30 2024 operating instructions state 32.2 pounds and 23-1/8 by 14-5/8 by 21-1/4 inches.',
    display_value = 'Order 577871 CT 26 EI HEPA: 120 VAC, 26-liter container, 138 CFM, Bluetooth and app functions. Current product page says 30.64 lb and 25 x 14 x 22 in; the manual says 32.2 lb and 23-1/8 x 14-5/8 x 21-1/4 in, an unresolved official conflict.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.festoolusa.com/products/dust-extractors/workshop-dust-extractors/577871---ct-26-ei-hepa-us'),
    verified_date = '2026-12-19',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'festool-ct-26-ei-hepa')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'Festool USA currently provides an online spare-parts catalog keyed by the tool T-Nr, states that catalog purchases are final and non-refundable, and strongly advises authorized-service repair. The current page does not display the previously recorded ten-year post-discontinuation availability promise. An exact order 577871 catalog result, current component inventory, successful checkout, revision compatibility, complete coverage, and future supply were not independently verified.',
    display_value = 'Partial: Festool offers an online spare-parts catalog keyed by T-Nr, but exact 577871 component orderability, checkout, complete coverage, revision compatibility, and future supply are not independently verified.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.festoolusa.com/service/repair-service/spare-parts'),
    verified_date = '2026-12-19',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'festool-ct-26-ei-hepa')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'The July 30 2024 CT 26/36/48 EI operating instructions cover setup, operation, filter-bag and disposal-bag replacement, main-filter replacement, fill-level-sensor cleaning, dirt-container emptying, troubleshooting, transport, and storage. They direct electrical-component replacement, housing-open work, customer service, and repairs to authorized service workshops and are not an internal repair manual.',
    display_value = 'July 30, 2024 operating and maintenance instructions are available; they are not an internal repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.festoolusa.com/product-downloads/file?path=94abd537-e2d9-11ef-8a5c-005056b3ad01.pdf'),
    verified_date = '2026-12-19',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'festool-ct-26-ei-hepa')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owners can replace filter and disposal bags and the main filter, empty the dirt container, and clean fill-level sensors. The operating instructions send electrical-component replacement and housing-open work to authorized service workshops. Festool USA additionally says unauthorized repair attempts void guarantee and warranty claims, spare-parts purchases are final, and owners should use authorized Festool service.',
    display_value = 'Owner maintenance covers filter bags, main filter, container, and fill-level sensors; internal work goes to authorized service, and Festool says unauthorized repair attempts void warranty claims.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.festoolusa.com/service/repair-service/spare-parts'),
    verified_date = '2026-12-19',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'festool-ct-26-ei-hepa')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'Festool USA current terms provide three years from original retail purchase for new Festool power tools bought from authorized United States dealers and require proof of purchase. The current terms do not state a 30-day registration requirement. Exclusions include unauthorized repairs outside documented routine maintenance, non-Festool or modified parts, misuse, abnormal wear, normal adjustments and maintenance, non-rated power, non-Festool accessories, and high-volume industrial use.',
    display_value = '3-year defect warranty for new authorized U.S. dealer purchases with proof of purchase; current terms state no 30-day registration requirement and publish substantial exclusions.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.festoolusa.com/service/warranty-all-inclusive/service-terms-and-conditions'),
    verified_date = '2026-12-19',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'festool-ct-26-ei-hepa')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-19'
WHERE product_id = (SELECT id FROM products WHERE slug = 'festool-ct-26-ei-hepa')
  AND name IN ('expected_service_life', 'street_price', 'annual_maintenance_cost');

INSERT INTO warranties (
  product_id, warranty_length, warranty_coverage, warranty_exclusions, source_id, verified_date
) VALUES (
  (SELECT id FROM products WHERE slug = 'festool-ct-26-ei-hepa'),
  '3 years from original retail purchase.',
  'New Festool power tools bought from authorized United States dealers are covered for defects in materials and workmanship, subject to the current terms and proof of purchase.',
  'The current terms exclude unauthorized repairs outside documented routine maintenance, non-Festool or modified parts, misuse, abnormal wear, normal maintenance, non-rated power, non-Festool accessories, and high-volume industrial use; they do not state a 30-day registration requirement.',
  (SELECT id FROM sources WHERE url = 'https://www.festoolusa.com/service/warranty-all-inclusive/service-terms-and-conditions'),
  '2026-12-19'
)
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.festoolusa.com/service/repair-service/spare-parts',
    repair_manual_available = 0,
    repair_manual_url = 'https://www.festoolusa.com/product-downloads/file?path=94abd537-e2d9-11ef-8a5c-005056b3ad01.pdf',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.festoolusa.com/service/repair-service/spare-parts'),
    verified_date = '2026-12-19'
WHERE product_id = (SELECT id FROM products WHERE slug = 'festool-ct-26-ei-hepa');

UPDATE affiliate_links
SET verified_date = '2026-12-19'
WHERE product_id = (SELECT id FROM products WHERE slug = 'festool-ct-26-ei-hepa')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B0DYK9VDC1?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '94');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-19');

COMMIT;
