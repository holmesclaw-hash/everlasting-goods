PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.dewalt.com/en-us/product/dcs7485b/60v-max-table-saw-tool-only', 'DEWALT DCS7485B official product page', 'manufacturer', '2026-12-16'),
  ('https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/1/Instruction_Manual/EN/N492099_DCS7485.pdf', 'DEWALT DCS7485 Type 1 instruction manual', 'manufacturer', '2026-12-16'),
  ('https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/3/Instruction_Manual/EN/N785278_DCS7485_NA.pdf', 'DEWALT DCS7485 Type 3 instruction manual', 'manufacturer', '2026-12-16'),
  ('https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/10/Instruction_Manual/EN/NA136581_DCS7485_NA.pdf', 'DEWALT DCS7485 Type 10 instruction manual', 'manufacturer', '2026-12-16'),
  ('https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_1', 'DEWALT ServiceNet DCS7485B Type 1 catalog', 'manufacturer', '2026-12-16'),
  ('https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_3', 'DEWALT ServiceNet DCS7485B Type 3 catalog', 'manufacturer', '2026-12-16'),
  ('https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_10', 'DEWALT ServiceNet DCS7485B Type 10 catalog', 'manufacturer', '2026-12-16'),
  ('https://www.dewalt.com/en-us/support/warranty', 'DEWALT current warranty terms', 'manufacturer', '2026-12-16'),
  ('https://www.dewalt.com/service-center', 'DEWALT service-center route', 'manufacturer', '2026-12-16'),
  ('https://www.youtube.com/watch?v=GJbcTIEbipU', 'DCS7485 two-year owner review', 'owner-report', '2026-12-16'),
  ('https://www.reddit.com/r/Dewalt/comments/1q0ko26/flexvolt_table_saw_repair/', 'DCS7485 switch-failure owner report', 'owner-report', '2026-12-16'),
  ('https://api.pullpush.io/reddit/search/submission/?ids=1q0ko26', 'Current retrieval of DCS7485 switch-failure post', 'owner-report', '2026-12-16'),
  ('https://api.pullpush.io/reddit/search/comment/?link_id=1_q0ko26&size=100', 'Current retrieval of DCS7485 switch-failure comments', 'owner-report', '2026-12-16'),
  ('https://www.reddit.com/r/Dewalt/comments/1bzaspn/60v_miter_and_table_saw_run_time/', 'DCS7485 owner runtime report', 'owner-report', '2026-12-16'),
  ('https://api.pullpush.io/reddit/search/submission/?ids=1bzaspn', 'Current retrieval of DCS7485 owner runtime post', 'owner-report', '2026-12-16'),
  ('https://api.pullpush.io/reddit/search/comment/?link_id=1_bzaspn&size=100', 'Current retrieval of DCS7485 owner runtime comments', 'owner-report', '2026-12-16'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC recall listing CSV', 'first-party', '2026-12-16'),
  ('https://www.amazon.com/dp/B01H9BLZ6A', 'Amazon exact DEWALT DCS7485B destination', 'other', '2026-12-16')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcs7485b');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.dewalt.com/en-us/product/dcs7485b/60v-max-table-saw-tool-only' AS url,
         'current exact tool-only package identity, included accessories, no-battery boundary, overview, structured specifications, and internally conflicting feature copy' AS purpose
  UNION ALL SELECT 'https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/1/Instruction_Manual/EN/N492099_DCS7485.pdf',
         'Type 1 specifications, operation, cleaning, lubrication, and authorized-service boundaries'
  UNION ALL SELECT 'https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/3/Instruction_Manual/EN/N785278_DCS7485_NA.pdf',
         'Type 3 specifications, operation, cleaning, lubrication, and authorized-service boundaries'
  UNION ALL SELECT 'https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/10/Instruction_Manual/EN/NA136581_DCS7485_NA.pdf',
         'Type 10 specifications, operation, cleaning, lubrication, and authorized-service boundaries'
  UNION ALL SELECT 'https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_1',
         'dated Type 1 catalog snapshot with 184 part rows, 182 unique part numbers, stock flags, and price fields'
  UNION ALL SELECT 'https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_3',
         'dated Type 3 catalog snapshot with 179 part rows, 178 unique part numbers, stock flags, and price fields'
  UNION ALL SELECT 'https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_10',
         'dated Type 10 catalog snapshot with 179 part rows, 177 unique part numbers, stock flags, and price fields'
  UNION ALL SELECT 'https://www.dewalt.com/en-us/support/warranty',
         'current three-year limited warranty, one-year free service contract, 90-day money-back guarantee, eligibility, and exclusions'
  UNION ALL SELECT 'https://www.dewalt.com/service-center',
         'current manufacturer service-center route'
  UNION ALL SELECT 'https://www.youtube.com/watch?v=GJbcTIEbipU',
         'anecdotal exact-model two-year owner review with a blade-height issue described as an easy fix'
  UNION ALL SELECT 'https://www.reddit.com/r/Dewalt/comments/1q0ko26/flexvolt_table_saw_repair/',
         'anecdotal exact-model report of a saw that would run only while the green button was held'
  UNION ALL SELECT 'https://api.pullpush.io/reddit/search/submission/?ids=1q0ko26',
         'current retrieval of the exact-model switch-failure post'
  UNION ALL SELECT 'https://api.pullpush.io/reddit/search/comment/?link_id=1_q0ko26&size=100',
         'current retrieval of comments linking the owner to type-matched ServiceNet without a completed repair outcome'
  UNION ALL SELECT 'https://www.reddit.com/r/Dewalt/comments/1bzaspn/60v_miter_and_table_saw_run_time/',
         'anecdotal exact-model workload, battery-runtime, and dust-capture report'
  UNION ALL SELECT 'https://api.pullpush.io/reddit/search/submission/?ids=1bzaspn',
         'current retrieval of the exact-model runtime post'
  UNION ALL SELECT 'https://api.pullpush.io/reddit/search/comment/?link_id=1_bzaspn&size=100',
         'current retrieval of the exact-model runtime discussion'
  UNION ALL SELECT 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv',
         'bounded exact-term search of the current downloadable CPSC recall listing'
  UNION ALL SELECT 'https://www.amazon.com/dp/B01H9BLZ6A',
         'current exact DCS7485B tool-only destination without price, rating, seller, or availability claims'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'dewalt-dcs7485b';

UPDATE products
SET variant_notes = 'DCS7485B is the U.S. tool-only package for the cordless brushless DCS7485 60V MAX table saw. DEWALT lists the saw, carbide blade, push stick, blade guard, rip fence, non-through-cut riving knife, two blade wrenches, and miter gauge, with no battery or charger. Service documentation and parts catalogs are type-specific for Types 1, 3, and 10, so owners must match the type number before choosing components.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'DEWALT currently identifies DCS7485B as the tool-only package for the cordless brushless DCS7485 60V MAX table saw. The Type 1, Type 3, and Type 10 manuals consistently specify an 8-1/4-inch blade, 5,800 no-load RPM, a 2-9/16-inch maximum cut at 0 degrees, a 1-3/4-inch maximum cut at 45 degrees, and fence positions supporting cuts through 24 inches. The product page is internally inconsistent because its feature block states 5,150 RPM, a 6-1/2-inch blade, a magnesium shoe, and a 0-50-degree bevel capacity; the record therefore relies on the type-specific manuals for those technical specifications. The December 16, 2026 ServiceNet snapshots expose 542 part rows representing 359 unique part numbers across Types 1, 3, and 10. All 542 part rows report inStock, 529 carry numeric prices, and 13 have blank price fields. These volatile catalog flags do not prove successful checkout, compatibility across revisions, complete saw coverage, or future supply. The manuals document owner cleaning, dust-door and air-vent care, blade replacement, and periodic cleaning and lubrication of the height-adjustment screw while routing repairs, adjustment, and brush work beyond those procedures to factory or authorized service. Current warranty terms provide a three-year limited defect warranty, one-year free service contract, and 90-day money-back guarantee subject to original-purchaser, normal-wear, abuse, unauthorized-seller, and other published boundaries. Owner evidence is mixed and anecdotal: one exact-model publisher reported two years of generally excellent use and a blade that would not lower fully, described as an easy fix; another owner reported a saw that would not stay on unless the green button was held and no completed repair outcome; a separate owner reported a bounded one-battery workload rather than long-term service life. Representative service life, failure rate, annual maintenance cost, complete repair economics, current street price, and a Buy-It-for-Life recommendation remain unverified.',
    expected_service_life_basis = 'Not yet verified. Accepted exact-model evidence consists of one two-year owner review with a blade-height issue described as an easy fix, one switch-related failure report without ownership duration or completed repair outcome, and one bounded workload report rather than representative long-duration evidence.',
    last_reviewed_date = '2026-12-16'
WHERE slug = 'dewalt-dcs7485b';

UPDATE product_fields
SET raw_value = 'DEWALT identifies DCS7485B as the U.S. tool-only package for the cordless brushless DCS7485 60V MAX table saw and lists the saw, carbide blade, push stick, blade guard, rip fence, non-through-cut riving knife, two blade wrenches, and miter gauge without a battery or charger. The Type 1, Type 3, and Type 10 manuals specify an 8-1/4-inch blade, 5,800 no-load RPM, 2-9/16-inch maximum cut depth at 0 degrees, 1-3/4-inch maximum cut depth at 45 degrees, and fence positions supporting cuts through 24 inches. The current product-page feature block instead states 5,150 RPM, a 6-1/2-inch blade, a magnesium shoe, and a 0-50-degree bevel capacity; those feature claims conflict with the type-specific manual specifications, so the record uses the manuals for technical dimensions and speed.',
    display_value = '60V MAX brushless 8-1/4-inch table saw, 5,800 RPM, up to 24-inch rip position, sold as the DCS7485B tool-only package.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.dewalt.com/en-us/product/dcs7485b/60v-max-table-saw-tool-only'),
    verified_date = '2026-12-16',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcs7485b')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The December 16, 2026 ServiceNet Type 1 catalog contains 184 part rows representing 182 unique part numbers; all 184 rows report inStock, 177 carry numeric prices, and seven have blank price fields. Type 3 contains 179 rows representing 178 unique part numbers; all 179 report inStock, 173 carry numeric prices, and six have blank price fields. Type 10 contains 179 rows representing 177 unique part numbers; all 179 report inStock and numeric prices. Across the three revision catalogs, the snapshot contains 542 rows, 359 unique part numbers, 529 rows with numeric prices, and 13 blank-price rows. This is a dated catalog snapshot, not proof of successful checkout, compatibility across revisions, complete saw coverage, or future supply.',
    display_value = 'Partial: three revision catalogs expose 542 part rows and 359 unique part numbers; 529 rows have numeric prices and 13 have blank price fields. This dated snapshot is not checkout or future-supply proof.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_10'),
    verified_date = '2026-12-16',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcs7485b')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'DEWALT publishes three type-specific DCS7485 operating, safety, and maintenance manuals for Types 1, 3, and 10. They document setup, blade and guard procedures, cleaning, dust-door and air-vent care, and periodic cleaning and lubrication of the height-adjustment screw, but direct repairs, maintenance, adjustment, and brush work beyond those procedures to DEWALT factory or authorized service centers.',
    display_value = 'Three type-specific operating and maintenance manuals are available; they are not owner-repair manuals.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/10/Instruction_Manual/EN/NA136581_DCS7485_NA.pdf'),
    verified_date = '2026-12-16',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcs7485b')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owners can perform the documented cleaning, dust-door and air-vent care, blade replacement, and periodic cleaning and lubrication of the height-adjustment screw. The manuals describe motor bearings as permanently factory-lubricated and route repairs, maintenance, adjustment, and brush inspection or replacement beyond the listed procedures to DEWALT factory or authorized service centers.',
    display_value = 'Owner cleaning and height-adjustment screw lubrication are documented; internal repair and brush work route to authorized service.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/10/Instruction_Manual/EN/NA136581_DCS7485_NA.pdf'),
    verified_date = '2026-12-16',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcs7485b')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'For products stating this warranty package, DEWALT provides the original end-user purchaser a three-year limited warranty against defects in materials or workmanship, a one-year free service contract that covers maintenance and worn parts caused by normal use, and a 90-day money-back guarantee. The defect warranty excludes normal wear and tool abuse, and unauthorized-seller limitations and current claim requirements apply subject to law.',
    display_value = '3-year limited warranty, 1-year free service contract, and 90-day money-back guarantee; current DEWALT terms apply.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.dewalt.com/en-us/support/warranty'),
    verified_date = '2026-12-16',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcs7485b')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-16',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcs7485b')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-16',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcs7485b')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_10',
    repair_manual_available = 0,
    repair_manual_url = 'https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/10/Instruction_Manual/EN/NA136581_DCS7485_NA.pdf',
    serviceability = 'user-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_10'),
    verified_date = '2026-12-16'
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcs7485b');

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
  '3-year limited warranty; 1-year free service contract; 90-day money-back guarantee.',
  'Qualifying defects in materials or workmanship are covered for the original end-user purchaser; the first-year service contract covers maintenance and worn parts caused by normal use.',
  'Normal wear under the defect warranty, abuse, unauthorized-seller limitations, and current claim requirements apply.',
  s.id,
  '2026-12-16'
FROM products p
JOIN sources s ON s.url = 'https://www.dewalt.com/en-us/support/warranty'
WHERE p.slug = 'dewalt-dcs7485b'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-16'
WHERE product_id = (SELECT id FROM products WHERE slug = 'dewalt-dcs7485b')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B01H9BLZ6A?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '91');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-16');

COMMIT;
