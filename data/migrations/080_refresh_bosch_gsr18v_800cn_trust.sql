PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.boschtools.com/us/en/products/gsr18v-800cn-06019K6010', 'Bosch GSR18V-800CN official product page', 'manufacturer', '2026-12-05'),
  ('https://ocsmedia.boschtools.com/binary/manualsmedia/o256028v2_2610070413_GSR18V800C_202308.pdf', 'Bosch GSR18V-800C operating and safety manual dated August 2023', 'manufacturer', '2026-12-05'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/gsr18v-800cb24-3601JK6010', 'Bosch GSR18V-800C exact-tool-number 3601JK6010 spare-parts catalog', 'manufacturer', '2026-12-05'),
  ('https://www.boschtools.com/us/en/service/product-warranty', 'Bosch current 18V product warranty', 'manufacturer', '2026-12-05'),
  ('https://www.boschtools.com/us/en/service/service-and-support-programs', 'Bosch current MaxVantagePRO service program', 'manufacturer', '2026-12-05'),
  ('https://www.boschtools.com/us/media/service/after_sales_service/service_and_support_programs/mvp_053124.pdf', 'Bosch MaxVantagePRO rate sheet effective May 31 2024', 'manufacturer', '2026-12-05'),
  ('https://us.bosch-press.com/pressportal/us/en/press-release-24768.html', 'Bosch January 2024 GSR18V-800C product announcement', 'manufacturer', '2026-12-05'),
  ('https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=GSR18V-800CN', 'SaferProducts exact-title GSR18V-800CN recall API query', 'other', '2026-12-05'),
  ('https://www.amazon.com/dp/B0CRMB2TPF', 'Amazon exact Bosch GSR18V-800CN destination', 'other', '2026-12-05')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gsr18v-800cn');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.boschtools.com/us/en/products/gsr18v-800cn-06019K6010' AS url,
         'current exact-package identity, included items, dimensions, weight, speeds, torque, chuck, safety controls, and document links' AS purpose
  UNION ALL SELECT 'https://ocsmedia.boschtools.com/binary/manualsmedia/o256028v2_2610070413_GSR18V800C_202308.pdf',
         'exact model-family operating, safety, maintenance, cleaning, battery-temperature, and qualified-service boundaries'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/gsr18v-800cb24-3601JK6010',
         'current exact-tool-number 3601JK6010 exploded catalog and dated orderability snapshot for structural, drive, electrical, housing, and control parts'
  UNION ALL SELECT 'https://www.boschtools.com/us/en/service/product-warranty',
         'current five-year 18V tool warranty, original-end-user requirement, normal-wear boundary, claim process, and repair exclusions'
  UNION ALL SELECT 'https://www.boschtools.com/us/en/service/service-and-support-programs',
         'current Bosch MaxVantagePRO factory-service process, inspection, cleaning, lubrication, testing, replacement boundary, and one-year repair warranty'
  UNION ALL SELECT 'https://www.boschtools.com/us/media/service/after_sales_service/service_and_support_programs/mvp_053124.pdf',
         'linked MaxVantagePRO rate sheet effective May 31 2024 listing GSR18V-800C with a 90-dollar MVP repair ceiling; verify before service because the sheet is dated'
  UNION ALL SELECT 'https://us.bosch-press.com/pressportal/us/en/press-release-24768.html',
         'manufacturer launch timing stating that GSR18V-800C availability began in February 2024, limiting possible exact-model ownership duration'
  UNION ALL SELECT 'https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=GSR18V-800CN',
         'exact-title recall API query returned an empty result on December 5 2026; not a universal safety clearance'
  UNION ALL SELECT 'https://www.amazon.com/dp/B0CRMB2TPF',
         'exact commercial destination for the Bosch GSR18V-800CN; no price, rating, or availability claim'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'bosch-gsr18v-800cn';

UPDATE products
SET variant_notes = 'Exact current US GSR18V-800CN bare-tool package, Bosch order number 06019K6010 and tool number 3601JK6010. It includes the GSR18V-800C drill/driver and belt clip; battery, charger, case, and GCY42 connectivity module are not included. Keep the non-hammer GSR18V-800C separate from the GSB18V-800C hammer-drill sibling and from GSR18V-800FC FlexiClick packages.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'Bosch currently identifies the exact GSR18V-800CN bare-tool package as the 2.5-pound non-hammer GSR18V-800C drill/driver with 565 in.-lb. maximum torque, 0-630 and 0-2,100 RPM ranges, 20+1 clutch settings, KickBack Control, a switchable precision clutch, and an all-metal 1/2-inch keyless chuck. The current exact-tool-number 3601JK6010 catalog displayed 25 unique part numbers across 26 line items on December 5, 2026, with carting enabled for each listed line. It identified the chuck, housings, stator, rotor, gearbox, electronics modules, printed-board assembly, switch, and small components; 23 displayed green stock status and three displayed red, including the switch, so this is a dated partial-availability snapshot rather than a future-supply guarantee. The operating manual documents cleaning, battery and temperature care, accessory inspection, and a six-month motor examination recommendation, but explicitly says there are no user-serviceable internal parts and directs tool service to Bosch Factory or Authorized Service. Bosch currently offers MaxVantagePRO factory service with inspection, cleaning, lubrication, performance and safety testing, a repair-or-replace boundary, and a one-year repair or replacement warranty. Its linked rate sheet is effective May 31, 2024 and lists the GSR18V-800C at a 90-dollar MVP price; that dated amount should be confirmed before service. The current five-year 18V tool warranty applies to the original end-user purchaser for qualifying purchases dated June 1, 2023 or later, excludes normal wear including chucks, and excludes damage from non-genuine parts or repairs outside Bosch or a Bosch Authorized Service Center. Bosch announced the model for sale in February 2024, and a bounded current search found no qualifying long-duration exact-model owner history; expected service life, representative failure rate, annual maintenance cost, street price, and a Buy-It-for-Life recommendation therefore remain not yet verified. The exact-title SaferProducts recall query returned an empty result on December 5, 2026; that narrow query is not safety clearance.',
    expected_service_life_basis = 'Not yet verified. Bosch announced that the exact GSR18V-800C would go on sale in February 2024, and no qualifying long-duration exact-model owner history was located in the bounded December 2026 review.',
    last_reviewed_date = '2026-12-05'
WHERE slug = 'bosch-gsr18v-800cn';

UPDATE product_fields
SET raw_value = 'Bosch identifies GSR18V-800CN as order number 06019K6010, an exact US bare-tool package containing the non-hammer GSR18V-800C drill/driver and belt clip without a battery, charger, case, or GCY42 module. The current page lists a 2.5-pound tool, 6.4-inch length, 0-630 and 0-2,100 RPM ranges, 565 in.-lb. maximum torque, a 1/2-inch all-metal keyless chuck, 20+1 clutch settings, KickBack Control, and a switchable precision clutch.',
    display_value = 'Exact GSR18V-800CN bare tool (order 06019K6010): 2.5 pounds, 565 in.-lb. maximum torque, 0-630 and 0-2,100 RPM, 20+1 clutch settings, KickBack Control, and an all-metal 1/2-inch keyless chuck; battery, charger, case, and GCY42 module are excluded.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtools.com/us/en/products/gsr18v-800cn-06019K6010'),
    verified_date = '2026-12-05',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gsr18v-800cn')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The current exact-tool-number 3601JK6010 exploded catalog returned 26 line items representing 25 unique part numbers on December 5, 2026. Listed parts included the keyless chuck, housings, stator, rotor, gearbox, electronics modules, printed-board assembly, switch, battery and charger entries, and smaller hardware. Every displayed line was cart-enabled, while 23 showed green stock status and three showed red; the switch was among the red entries. This is a volatile dated catalog snapshot, not proof of successful checkout, future stock, or compatibility outside tool number 3601JK6010.',
    display_value = 'Partial: the exact tool number 3601JK6010 catalog displayed 25 unique part numbers including the chuck, stator, gearbox, rotor, electronics, housings, and switch; this dated snapshot showed most entries green but the switch and two other entries unavailable, so current checkout and future supply are not guaranteed.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/gsr18v-800cb24-3601JK6010'),
    verified_date = '2026-12-05',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gsr18v-800cn')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'Bosch publishes an exact GSR18V-800C and GSB18V-800C operating and safety manual. It documents periodic maintenance, cleaning, ventilation-opening care, battery end-of-life indicators, temperature and overload protection, bit inspection, accessory storage, and a recommendation that the motor be examined every six months. The maintenance section explicitly states that there are no user-serviceable internal parts, warns against unauthorized internal maintenance, and directs service to a Bosch Factory Service Center or Authorized Bosch Service Station.',
    display_value = 'Official operating, safety, and maintenance manual covers cleaning, battery and temperature care, accessory inspection, and periodic motor examination, but states there are no user-serviceable parts inside and directs internal service to Bosch or an authorized station.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://ocsmedia.boschtools.com/binary/manualsmedia/o256028v2_2610070413_GSR18V800C_202308.pdf'),
    verified_date = '2026-12-05',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gsr18v-800cn')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Internal work is assigned to a Bosch Factory Service Center, Bosch Authorized Service Center, or other qualified repair person using identical replacement parts. Bosch currently describes MaxVantagePRO work by factory-trained technicians with component inspection, cleaning, required lubrication, performance and safety testing, and repair or replacement based on availability, followed by a one-year service warranty. The currently linked rate sheet is effective May 31, 2024 and lists GSR18V-800C with a 90-dollar MVP price; this dated ceiling should be confirmed before authorizing service.',
    display_value = 'Shop-serviceable through Bosch Factory or Authorized Service. Current MaxVantagePRO terms include inspection, cleaning, lubrication, testing, repair-or-replace treatment, and a one-year service warranty; the linked rate sheet effective May 31, 2024 lists a $90 GSR18V-800C MVP price that should be confirmed before service.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtools.com/us/en/service/service-and-support-programs'),
    verified_date = '2026-12-05',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gsr18v-800cn')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'For qualifying purchases dated June 1, 2023 or later, Bosch warrants 18V cordless power tools to the original end-user purchaser for five years from purchase against defects in material or workmanship. Bosch provides covered repair or replacement of defective parts. Normal wear is excluded, expressly including chucks and other listed wear items; damage from non-genuine Bosch parts and repairs outside Bosch or a Bosch Authorized Service Center is also excluded. Warranty claims require return of the complete product with transportation prepaid and dated proof of purchase when available.',
    display_value = '5-year limited warranty for the original end-user purchaser on qualifying purchases dated June 1, 2023 or later; normal wear including the chuck is not covered, and non-genuine parts or unauthorized repairs can exclude coverage.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtools.com/us/en/service/product-warranty'),
    verified_date = '2026-12-05',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gsr18v-800cn')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-05',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gsr18v-800cn')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-05',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gsr18v-800cn')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/gsr18v-800cb24-3601JK6010',
    repair_manual_available = 0,
    repair_manual_url = 'https://ocsmedia.boschtools.com/binary/manualsmedia/o256028v2_2610070413_GSR18V800C_202308.pdf',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtools.com/us/en/service/service-and-support-programs'),
    verified_date = '2026-12-05'
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gsr18v-800cn');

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
  '5-year limited warranty',
  'For qualifying purchases dated June 1, 2023 or later, Bosch warrants the 18V cordless power tool to the original end-user purchaser for five years from purchase against defects in material or workmanship and provides covered repair or replacement of defective parts.',
  'Normal wear is excluded, including chucks and other listed wear items. Damage from non-genuine Bosch parts, abuse, misuse, careless handling, or repairs outside Bosch or a Bosch Authorized Service Center is not covered. The complete product must be returned transportation prepaid for a claim.',
  s.id,
  '2026-12-05'
FROM products p
JOIN sources s ON s.url = 'https://www.boschtools.com/us/en/service/product-warranty'
WHERE p.slug = 'bosch-gsr18v-800cn'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-05'
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-gsr18v-800cn')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B0CRMB2TPF?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '80');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-05');

COMMIT;
