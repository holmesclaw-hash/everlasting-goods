PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.sawstop.com/product/contractor-saw-cns175-tgp236', 'SawStop CNS175-TGP236 official product page', 'manufacturer', '2026-12-17'),
  ('https://www.sawstop.com/wp-content/uploads/2026/04/Contractor-Saw-Owners-Manual_US_EN-3-1.pdf', 'SawStop CNS175 Contractor Saw owner''s manual', 'manufacturer', '2026-12-17'),
  ('https://www.sawstop.com/wp-content/uploads/2026/04/Parts_Lists_CNS.pdf', 'SawStop CNS175 Contractor Saw parts lists', 'manufacturer', '2026-12-17'),
  ('https://www.sawstop.com/product-category/parts/cns', 'SawStop CNS Contractor Saw official parts store', 'manufacturer', '2026-12-17'),
  ('https://www.sawstop.com/support/warranty-information/', 'SawStop current Contractor Saw warranty information', 'manufacturer', '2026-12-17'),
  ('https://www.toolnut.com/products/sawstop-cns175-tgp236-110v-single-phase-1-75-hp-15-amp-10-contractor-saw-with-36-professional-series-t-glide-fence-system', 'Tool Nut SawStop CNS175-TGP236 commercial corroboration', 'other', '2026-12-17'),
  ('https://www.reddit.com/r/woodworking/comments/6xw1xd/in_the_last_year_i_lost_a_job_and_decided_to/dmlaz5j/', 'CNS175 multi-year mobile-base owner report', 'owner-report', '2026-12-17'),
  ('https://api.pullpush.io/reddit/search/comment/?ids=dmlaz5j', 'Current retrieval of CNS175 multi-year mobile-base owner report', 'owner-report', '2026-12-17'),
  ('https://www.reddit.com/r/BeginnerWoodWorking/comments/1f769r5/did_the_thing/ll5hkml/', 'CNS175 dust-collection owner report', 'owner-report', '2026-12-17'),
  ('https://api.pullpush.io/reddit/search/comment/?ids=ll5hkml', 'Current retrieval of CNS175 dust-collection owner report', 'owner-report', '2026-12-17'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC recall listing CSV', 'first-party', '2026-12-17'),
  ('https://www.amazon.com/dp/B006G36VHG', 'Amazon exact SawStop CNS175-TGP236 destination', 'other', '2026-12-17')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-cns175-tgp236');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.sawstop.com/product/contractor-saw-cns175-tgp236' AS url,
         'current exact configuration, fence choice, dimensions, included items, conflicting price copy, and registration-dependent warranty summary' AS purpose
  UNION ALL SELECT 'https://www.sawstop.com/wp-content/uploads/2026/04/Contractor-Saw-Owners-Manual_US_EN-3-1.pdf',
         'CNS175 operation, adjustment, troubleshooting, cartridge inspection, gearing lubrication, table care, motor-belt maintenance, and older warranty wording'
  UNION ALL SELECT 'https://www.sawstop.com/wp-content/uploads/2026/04/Parts_Lists_CNS.pdf',
         '20-page CNS175 exploded parts document with 251 CNS-format occurrences representing 249 distinct CNS-format part numbers'
  UNION ALL SELECT 'https://www.sawstop.com/product-category/parts/cns',
         'current manufacturer route exposing 13 CNS parts-category links without universal live-stock proof'
  UNION ALL SELECT 'https://www.sawstop.com/support/warranty-information/',
         'current two-year registered-new and six-month refurbished Contractor Saw warranty terms, eligibility, remedy, and exclusions'
  UNION ALL SELECT 'https://www.toolnut.com/products/sawstop-cns175-tgp236-110v-single-phase-1-75-hp-15-amp-10-contractor-saw-with-36-professional-series-t-glide-fence-system',
         'independent exact-SKU commercial corroboration without using retailer price or availability'
  UNION ALL SELECT 'https://www.reddit.com/r/woodworking/comments/6xw1xd/in_the_last_year_i_lost_a_job_and_decided_to/dmlaz5j/',
         'anecdotal CNS175-family owner report of mobile-base use for years without issue'
  UNION ALL SELECT 'https://api.pullpush.io/reddit/search/comment/?ids=dmlaz5j',
         'current exact retrieval of the CNS175-family multi-year mobile-base report'
  UNION ALL SELECT 'https://www.reddit.com/r/BeginnerWoodWorking/comments/1f769r5/did_the_thing/ll5hkml/',
         'anecdotal CNS175-family owner report describing stock dust collection as plentiful'
  UNION ALL SELECT 'https://api.pullpush.io/reddit/search/comment/?ids=ll5hkml',
         'current exact retrieval of the CNS175-family dust-collection report'
  UNION ALL SELECT 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv',
         'bounded exact-term search of the current downloadable CPSC recall listing'
  UNION ALL SELECT 'https://www.amazon.com/dp/B006G36VHG',
         'current exact CNS175-TGP236 destination without Amazon price, rating, seller, or availability claims'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'sawstop-cns175-tgp236';

UPDATE products
SET variant_notes = 'CNS175-TGP236 is the 1.75-hp, 10-inch CNS175 Contractor Saw configuration with the 36-inch Professional T-Glide fence and rail system and two steel extension wings. It remains separate from the 30-inch Premium Fence, 52-inch T-Glide, 36-inch and 52-inch T-Glide Advance, Professional Cabinet Saw, and Industrial Cabinet Saw configurations.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'SawStop currently identifies CNS175-TGP236 as the 1.75-hp Contractor Saw with the 36-inch Professional T-Glide fence, two steel extension wings, and the listed safety and setup components. The current 20-page CNS parts document contains 251 CNS-format part-number occurrences representing 249 distinct CNS-format codes, and the current manufacturer parts route exposes 13 CNS category links including contactor boxes, motor components, brake cartridges, fence and table parts, blade guards, replacement parts, and belts. These documents and category routes do not prove live stock, successful checkout, complete coverage, production-revision compatibility, or future supply. The owner manual documents brake-cartridge inspection after approximately 50 hours, gearing cleaning and lubrication, table rust prevention, and motor-belt inspection and replacement, but it is not a comprehensive internal repair manual. Current online warranty terms require product registration for the two-year new-saw warranty and provide six months for a refurbished Contractor Saw; the April 2026 manual omits the registration condition and says one year for a refurbished saw, so the record uses the current warranty page and exposes the conflict. Owner evidence remains anecdotal and family-level: one CNS175 owner reported moving the saw on a mobile base for years without issue, while another CNS175 owner described stock dust collection as plentiful. Neither report establishes the exact TGP236 package, controlled workload, representative service life, failure rate, annual maintenance cost, repair economics, or a buy-or-repair recommendation, so those conclusions remain unverified.',
    expected_service_life_basis = 'Not yet verified. Accepted owner evidence consists of one CNS175-family report of mobile-base use for years without issue and one separate CNS175-family dust-collection complaint, neither of which establishes exact CNS175-TGP236 package identity, workload, repair history, representative lifespan, or failure rate.',
    last_reviewed_date = '2026-12-17'
WHERE slug = 'sawstop-cns175-tgp236';

UPDATE product_fields
SET raw_value = 'SawStop identifies CNS175-TGP236 as the 1.75-hp, 10-inch Contractor Saw configuration with the 36-inch Professional T-Glide fence, two steel extension wings, miter gauge, micro blade guard, riving knife, blade wrenches, push stick, 10-inch blade, standard lockdown insert, standard brake cartridge, manuals, hardware, hex keys, and blade-spacing gauge. The current page lists dimensions of 69 1/8 inches wide, 45 inches deep, and 34 3/4 inches high.',
    display_value = '1.75-hp 10-inch CNS175 Contractor Saw with the 36-inch Professional T-Glide fence system.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/product/contractor-saw-cns175-tgp236'),
    verified_date = '2026-12-17',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-cns175-tgp236')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The current 20-page CNS parts-list extraction contains 251 CNS-format part-number occurrences representing 249 distinct CNS-format codes. The current official CNS parts route exposes 13 category links including arbor hardware, keys, rulers, contactor boxes, motor components, manuals, inserts, dust-collection parts, brake cartridges, fence/rail/table parts, blade guards, other replacement parts, and belts. This supports partial documented parts availability but does not prove live stock, successful checkout, complete coverage, production-revision compatibility, or future supply.',
    display_value = 'Partial: the parts document contains 249 distinct CNS-format codes and the current store exposes 13 CNS parts categories; neither source proves universal live stock or future supply.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/product-category/parts/cns'),
    verified_date = '2026-12-17',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-cns175-tgp236')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'SawStop publishes a CNS175 owner manual covering operation, setup, adjustment, troubleshooting, brake-cartridge replacement, maintenance, motor-voltage conversion, and motor-belt replacement. It is an owner operation and maintenance manual, not a comprehensive internal repair manual.',
    display_value = 'Official CNS175 owner operation and maintenance manual is available; it is not a comprehensive repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/wp-content/uploads/2026/04/Contractor-Saw-Owners-Manual_US_EN-3-1.pdf'),
    verified_date = '2026-12-17',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-cns175-tgp236')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'The manual tells owners to inspect the sealed brake cartridge after approximately every 50 hours and replace it if the seal is compromised, keep the elevation and tilt gearing clean and lubricated, prevent or remove table rust, and inspect and replace a worn or damaged motor belt. It states there are no user-serviceable parts inside the brake cartridge and does not establish unrestricted internal owner repair.',
    display_value = 'Owner service covers cartridge inspection at roughly 50 hours, gearing lubrication, table care, and motor-belt replacement; broader internal repair is not established.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/wp-content/uploads/2026/04/Contractor-Saw-Owners-Manual_US_EN-3-1.pdf'),
    verified_date = '2026-12-17',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-cns175-tgp236')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'The current warranty page provides the original retail purchaser of a new Contractor Saw from an authorized SawStop distributor a two-year defect warranty from purchase with product registration and provides six months for a refurbished Contractor Saw. The April 2026 owner manual says two years for a new saw without stating a registration requirement and one year for a refurbished saw. Because the current warranty page and manual conflict, the record publishes the current page terms and preserves the conflict. Misuse, abuse, negligence, accidents, normal wear, unauthorized repair or alteration, lack of maintenance, unauthorized modification, and operation outside the distributor country are excluded.',
    display_value = 'Two-year limited warranty for a registered new Contractor Saw and six-month warranty for a refurbished saw; the current page conflicts with the April 2026 manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/support/warranty-information/'),
    verified_date = '2026-12-17',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-cns175-tgp236')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-17',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-cns175-tgp236')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-17',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-cns175-tgp236')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.sawstop.com/product-category/parts/cns',
    repair_manual_available = 0,
    repair_manual_url = 'https://www.sawstop.com/wp-content/uploads/2026/04/Contractor-Saw-Owners-Manual_US_EN-3-1.pdf',
    serviceability = 'user-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/product-category/parts/cns'),
    verified_date = '2026-12-17'
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-cns175-tgp236');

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
  'Two years for a registered new Contractor Saw; six months for a refurbished Contractor Saw.',
  'Original retail purchaser buying from an authorized SawStop distributor, subject to current registration and proof-of-purchase requirements.',
  'Misuse, abuse, negligence, accidents, normal wear, unauthorized repair or alteration, lack of maintenance, unauthorized modification, and operation outside the distributor country are excluded.',
  s.id,
  '2026-12-17'
FROM products p
JOIN sources s ON s.url = 'https://www.sawstop.com/support/warranty-information/'
WHERE p.slug = 'sawstop-cns175-tgp236'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-17'
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-cns175-tgp236')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B006G36VHG?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '92');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-17');

COMMIT;
