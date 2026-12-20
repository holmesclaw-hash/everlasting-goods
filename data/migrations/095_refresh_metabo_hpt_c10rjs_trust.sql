PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://metabo-hpt.com/products/product/c10rjs-10-jobsite-table-saw-w-fold-roll-stand-metabo-hpt', 'Metabo HPT C10RJS official product page', 'manufacturer', '2026-12-20'),
  ('https://www.metabo-hpt.com/docs/default-source/product-owners-manuals/c10rj(s)-instruction-manual-071320.pdf?sfvrsn=4a65d267_1', 'Metabo HPT C10RJ(S) instruction manual', 'manufacturer', '2026-12-20'),
  ('https://www.metabo-hpt.com/docs/default-source/product-parts-lists/c10rjs_e3_bd.pdf?sfvrsn=5c64e2db_1', 'Metabo HPT C10RJS E3 parts list', 'manufacturer', '2026-12-20'),
  ('https://www.metabo-hpt.com/support/parts', 'Metabo HPT official parts path', 'manufacturer', '2026-12-20'),
  ('https://www.metabo-hpt.com/support/tool-repair-service', 'Metabo HPT factory repair service', 'manufacturer', '2026-12-20'),
  ('https://www.metabo-hpt.com/support/warranty-information/metabo-hpt-tool-warranty', 'Metabo HPT current tool warranty terms', 'manufacturer', '2026-12-20'),
  ('https://www.acmetools.com/metabo-hpt-10in-jobsite-table-saw-with-fold-roll-stand-c10rjsm/717709027831.html', 'Acme Tools C10RJSM package corroboration', 'other', '2026-12-20'),
  ('https://www.reddit.com/r/METABOHPT/comments/18s8rq5/thoughts_on_the_c10rjs_table_saw/', 'C10RJS owner discussion with workplace and roughly ten-month reports', 'owner-report', '2026-12-20'),
  ('https://api.pullpush.io/reddit/search/comment/?link_id=18s8rq5&size=100', 'Retrieval of C10RJS owner discussion comments', 'owner-report', '2026-12-20'),
  ('https://www.reddit.com/r/Tools/comments/1prvy6b/how_do_i_even_fix_this_there_isnt_even_a_parts/', 'C10RJS broken alignment-bolt owner report', 'owner-report', '2026-12-20'),
  ('https://api.pullpush.io/reddit/search/submission/?ids=1prvy6b', 'Retrieval of C10RJS broken alignment-bolt report', 'owner-report', '2026-12-20'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC downloadable recall listing', 'first-party', '2026-12-20'),
  ('https://www.amazon.com/dp/B086YHDYPW', 'Amazon Metabo HPT C10RJS destination', 'other', '2026-12-20'),
  ('https://r.jina.ai/http://www.amazon.com/dp/B086YHDYPW', 'Current Amazon.com B086YHDYPW text readback', 'other', '2026-12-20'),
  ('https://r.jina.ai/http://www.amazon.ca/dp/B086YHDYPW', 'Amazon Canada B086YHDYPW C10RJS identity readback', 'other', '2026-12-20')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'metabo-hpt-c10rjs');

INSERT INTO product_sources
SELECT p.id, s.id, 'current package identity, motor, capacities, included stand, assembled weight, storage dimensions, and two-year warranty statement'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://metabo-hpt.com/products/product/c10rjs-10-jobsite-table-saw-w-fold-roll-stand-metabo-hpt';
INSERT INTO product_sources
SELECT p.id, s.id, 'routine maintenance, adjustments, lifetime bearing lubrication, troubleshooting, and authorized-service boundary'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://www.metabo-hpt.com/docs/default-source/product-owners-manuals/c10rj(s)-instruction-manual-071320.pdf?sfvrsn=4a65d267_1';
INSERT INTO product_sources
SELECT p.id, s.id, 'exact 14-page C10RJS E3 exploded breakdown with 294 parsed rows and 287 distinct six-digit codes'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://www.metabo-hpt.com/docs/default-source/product-parts-lists/c10rjs_e3_bd.pdf?sfvrsn=5c64e2db_1';
INSERT INTO product_sources
SELECT p.id, s.id, 'current official-parts referral and service-center path'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://www.metabo-hpt.com/support/parts';
INSERT INTO product_sources
SELECT p.id, s.id, 'factory-trained repair using genuine parts'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://www.metabo-hpt.com/support/tool-repair-service';
INSERT INTO product_sources
SELECT p.id, s.id, 'current two-year table-saw warranty, proof-of-purchase, registration, authorized-online-retailer, and exclusion terms'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://www.metabo-hpt.com/support/warranty-information/metabo-hpt-tool-warranty';
INSERT INTO product_sources
SELECT p.id, s.id, 'current C10RJSM retail-package identity and UPC path corroboration'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://www.acmetools.com/metabo-hpt-10in-jobsite-table-saw-with-fold-roll-stand-c10rjsm/717709027831.html';
INSERT INTO product_sources
SELECT p.id, s.id, 'canonical mixed exact-model owner discussion'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://www.reddit.com/r/METABOHPT/comments/18s8rq5/thoughts_on_the_c10rjs_table_saw/';
INSERT INTO product_sources
SELECT p.id, s.id, 'retrievable workplace three-saw and roughly ten-month owner comments'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://api.pullpush.io/reddit/search/comment/?link_id=18s8rq5&size=100';
INSERT INTO product_sources
SELECT p.id, s.id, 'canonical exact-model broken alignment-bolt report without duration or completed repair outcome'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://www.reddit.com/r/Tools/comments/1prvy6b/how_do_i_even_fix_this_there_isnt_even_a_parts/';
INSERT INTO product_sources
SELECT p.id, s.id, 'retrievable exact-model broken alignment-bolt report'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://api.pullpush.io/reddit/search/submission/?ids=1prvy6b';
INSERT INTO product_sources
SELECT p.id, s.id, 'bounded exact-identifier and brand recall-list scan, not safety clearance'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv';
INSERT INTO product_sources
SELECT p.id, s.id, 'retained exact Amazon.com commercial destination with October 3 2026 identity-verification date'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://www.amazon.com/dp/B086YHDYPW';
INSERT INTO product_sources
SELECT p.id, s.id, 'current Amazon.com readback exposed no product title'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://r.jina.ai/http://www.amazon.com/dp/B086YHDYPW';
INSERT INTO product_sources
SELECT p.id, s.id, 'same-ASIN Canadian-market C10RJS identity corroboration without advancing the United States verification date'
FROM products p, sources s
WHERE p.slug = 'metabo-hpt-c10rjs'
  AND s.url = 'https://r.jina.ai/http://www.amazon.ca/dp/B086YHDYPW';

UPDATE products
SET variant_notes = 'Metabo HPT identifies the complete saw-and-fold-and-roll-stand package as C10RJS, displays C10RJ(S) on the current product page and instruction manual, and publishes an exact C10RJS E3 parts breakdown. Acme Tools identifies the current retail package as C10RJSM under UPC path 717709027831. Earlier Hitachi-branded C10RJ and other regional HiKOKI variants remain separate identities unless revision equivalence is documented.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'One workplace user reported owning three C10RJS saws, criticized the stand-to-saw bolts, and otherwise called the saw great without stating ownership duration. A second owner linked acquisition to May 2025 and reported in March 2026 that fence bolts had loosened but the saw otherwise had been great, providing roughly ten months of anecdotal use. Another exact-model owner reported snapping an alignment bolt during blade alignment without stating ownership duration or a completed repair outcome. A case-insensitive scan of the current 10,178-row CPSC listing returned no exact C10RJS, C10RJSM, B086YHDYPW, Metabo HPT, or Hitachi table saw text match; this bounded result is not safety clearance. Current Amazon.com text retrieval exposed no product title, while Amazon Canada currently identifies B086YHDYPW as the C10RJS package, so the United States exact destination retains its October 3, 2026 identity-verification date without Amazon price, rating, seller, or availability claims. Representative service life, failure rate, annual maintenance cost, complete repair economics, current street price, and a Buy-It-for-Life recommendation remain unverified.',
    last_reviewed_date = '2026-12-20'
WHERE slug = 'metabo-hpt-c10rjs';

UPDATE product_fields
SET raw_value = 'Metabo HPT identifies C10RJS/C10RJ(S) as a 120V corded 10-inch jobsite table saw with a 15-amp, 4,500-RPM motor, soft start, electric brake, overload protection, 35-inch right and 22-inch left rip capacities, a 28-3/4 by 22-inch aluminum table, 3-1/8-inch cut depth at 90 degrees, 2-1/4-inch cut depth at 45 degrees, included fold-and-roll stand, 100-pound assembled weight, and 19 by 20 by 28-inch upright storage dimensions. Acme Tools corroborates retail package code C10RJSM under UPC path 717709027831.',
    display_value = '120V, 15A, 10-inch C10RJS/C10RJ(S): 4,500 RPM, 35-inch right rip, 100 lb assembled, with included fold-and-roll stand.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://metabo-hpt.com/products/product/c10rjs-10-jobsite-table-saw-w-fold-roll-stand-metabo-hpt'),
    verified_date = '2026-12-20',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'metabo-hpt-c10rjs')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The current 14-page exact C10RJS E3 breakdown contains 294 parsed component-row occurrences representing 287 distinct six-digit codes. It identifies the switch, overload protection, power cord, rotor, stator, bearings, carbon brushes, motor component, rip-fence assemblies, blade guards, table inserts, and stand components. Metabo HPT currently directs owners to eReplacementParts for official parts and separately to service-center search, but exact C10RJS inventory, successful checkout, complete coverage, revision compatibility, and future supply were not independently verified.',
    display_value = 'Partial: the exact 14-page breakdown has 294 parsed rows and 287 distinct component codes, and Metabo HPT provides an official parts path, but exact orderability, checkout, complete coverage, revision compatibility, and future supply remain unverified.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.metabo-hpt.com/docs/default-source/product-parts-lists/c10rjs_e3_bd.pdf?sfvrsn=5c64e2db_1'),
    verified_date = '2026-12-20',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'metabo-hpt-c10rjs')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'The current C10RJ(S) instruction manual covers setup, operation, blade and fence alignment, troubleshooting, routine cleaning, clamp and fastener checks, table-insert inspection, guard checks, and lifetime bearing lubrication under normal conditions. It directs all service beyond routine maintenance to an authorized Metabo HPT repair center and is not an internal repair manual.',
    display_value = 'Current instruction manual covers maintenance and adjustments but is not an internal repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.metabo-hpt.com/docs/default-source/product-owners-manuals/c10rj(s)-instruction-manual-071320.pdf?sfvrsn=4a65d267_1'),
    verified_date = '2026-12-20',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'metabo-hpt-c10rjs')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owners can perform documented cleaning, clamp and fastener checks, table-insert and blade-guard inspection, blade and fence adjustments, and routine accessory changes. The manual says the bearings require no additional lubrication under normal use and sends all work beyond routine maintenance to an authorized repair center. Metabo HPT factory service states that factory-trained technicians use genuine parts.',
    display_value = 'Owner cleaning, fastener and guard checks, adjustments, and lifetime bearing lubrication are documented; work beyond routine maintenance goes to authorized repair.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.metabo-hpt.com/docs/default-source/product-owners-manuals/c10rj(s)-instruction-manual-071320.pdf?sfvrsn=4a65d267_1'),
    verified_date = '2026-12-20',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'metabo-hpt-c10rjs')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'Current Metabo HPT terms place table saws under a two-year limited warranty for the original purchaser and require adequate proof of the original purchase date. Returning the owner registration card within ten days is not a coverage condition. Online purchases must be from an authorized online retailer and require proof of purchase date and seller. Normal wear, alignment adjustments, maintenance items, abuse, improper maintenance or setup, unauthorized repairs, nonconforming parts, accidents, and use after partial failure are excluded.',
    display_value = '2-year limited warranty for the original purchaser with proof of purchase; registration within 10 days is not required, and online purchases must be from an authorized online retailer.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.metabo-hpt.com/support/warranty-information/metabo-hpt-tool-warranty'),
    verified_date = '2026-12-20',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'metabo-hpt-c10rjs')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-20'
WHERE product_id = (SELECT id FROM products WHERE slug = 'metabo-hpt-c10rjs')
  AND name IN ('expected_service_life', 'street_price', 'annual_maintenance_cost');

INSERT INTO warranties (
  product_id, warranty_length, warranty_coverage, warranty_exclusions, source_id, verified_date
) VALUES (
  (SELECT id FROM products WHERE slug = 'metabo-hpt-c10rjs'),
  '2 years from the original purchase date.',
  'Table saws are covered for the original purchaser against defects in materials and workmanship, subject to proof of purchase and the current terms.',
  'Online purchases must be from an authorized online retailer; normal wear, alignment adjustments, maintenance items, abuse, improper maintenance or setup, unauthorized repairs, nonconforming parts, accidents, and use after partial failure are excluded. Registration within 10 days is not required for coverage.',
  (SELECT id FROM sources WHERE url = 'https://www.metabo-hpt.com/support/warranty-information/metabo-hpt-tool-warranty'),
  '2026-12-20'
)
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.metabo-hpt.com/support/parts',
    repair_manual_available = 0,
    repair_manual_url = 'https://www.metabo-hpt.com/docs/default-source/product-owners-manuals/c10rj(s)-instruction-manual-071320.pdf?sfvrsn=4a65d267_1',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.metabo-hpt.com/docs/default-source/product-parts-lists/c10rjs_e3_bd.pdf?sfvrsn=5c64e2db_1'),
    verified_date = '2026-12-20'
WHERE product_id = (SELECT id FROM products WHERE slug = 'metabo-hpt-c10rjs');

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '95');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-20');

COMMIT;
