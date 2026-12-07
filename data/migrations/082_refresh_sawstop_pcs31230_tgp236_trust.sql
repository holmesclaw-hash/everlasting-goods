PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.sawstop.com/product/professional-cabinet-saw-pcs31230-tgp236', 'SawStop exact PCS31230-TGP236 product page', 'manufacturer', '2026-12-07'),
  ('https://www.sawstop.com/wp-content/uploads/2021/10/Owners-Manual_Feb-2024.pdf', 'SawStop PCS31230 owner manual revised February 2024', 'manufacturer', '2026-12-07'),
  ('https://www.sawstop.com/wp-content/uploads/2021/10/PCS300_PartsLists_Oct2025.pdf', 'SawStop PCS31230 3 HP parts list revised October 2025', 'manufacturer', '2026-12-07'),
  ('https://www.sawstop.com/product-category/parts/pcs', 'SawStop Professional Cabinet Saw replacement-parts catalog', 'manufacturer', '2026-12-07'),
  ('https://www.sawstop.com/product/3hp-1ph-230v-60hz-tefc-motor-pcs31230', 'SawStop exact PCS31230 3 HP motor product page', 'manufacturer', '2026-12-07'),
  ('https://www.sawstop.com/wp-content/uploads/2025/10/Belts-Replacing-Arbor-Motor-Belts-PCS.pdf', 'SawStop PCS arbor and motor belt replacement service procedure', 'manufacturer', '2026-12-07'),
  ('https://www.sawstop.com/support/warranty-information/', 'SawStop current warranty information', 'manufacturer', '2026-12-07'),
  ('https://www.reddit.com/r/woodworking/comments/16g7t2n/sawstop_professional_cabinet_saw_review_after_13/', 'Thirteen-year 3 HP SawStop PCS owner review', 'owner-report', '2026-12-07'),
  ('https://www.reddit.com/r/woodworking/comments/sabjhm/9_years_with_a_sawstop_3hp_pcs_what_i_have/', 'Nine-year 3 HP SawStop PCS owner review', 'owner-report', '2026-12-07'),
  ('https://www.reddit.com/r/woodworking/comments/mn1onw/knocking_noise_with_sawstop_pcs31230/', 'Exact PCS31230 owner report of knocking after moving the saw', 'owner-report', '2026-12-07'),
  ('https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=PCS31230-TGP236', 'SaferProducts exact-title PCS31230-TGP236 recall API query', 'other', '2026-12-07'),
  ('https://www.amazon.com/dp/B009C7NGTE', 'Amazon exact SawStop PCS31230-TGP236 destination', 'other', '2026-12-07')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-pcs31230-tgp236');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.sawstop.com/product/professional-cabinet-saw-pcs31230-tgp236' AS url,
         'current exact-package identity, 3 HP saw body, 36-inch T-Glide package, capacities, dimensions, and current product-page weight' AS purpose
  UNION ALL SELECT 'https://www.sawstop.com/wp-content/uploads/2021/10/Owners-Manual_Feb-2024.pdf',
         'exact PCS31230 electrical identity, package boundaries, warranty text, owner maintenance, alignment, adjustment, troubleshooting, specifications, and conflicting manual weight'
  UNION ALL SELECT 'https://www.sawstop.com/wp-content/uploads/2021/10/PCS300_PartsLists_Oct2025.pdf',
         'October 2025 exact 3 HP PCS exploded parts catalog for cabinet, electrical, motor, drive, arbor, brake, guard, and miter components'
  UNION ALL SELECT 'https://www.sawstop.com/product-category/parts/pcs',
         'current PCS replacement-parts storefront; dated catalog access without complete stock or checkout guarantee'
  UNION ALL SELECT 'https://www.sawstop.com/product/3hp-1ph-230v-60hz-tefc-motor-pcs31230',
         'current exact PCS31230 replacement motor destination'
  UNION ALL SELECT 'https://www.sawstop.com/wp-content/uploads/2025/10/Belts-Replacing-Arbor-Motor-Belts-PCS.pdf',
         'manufacturer service procedure for PCS motor and arbor belt replacement and two-to-four-year replacement guidance'
  UNION ALL SELECT 'https://www.sawstop.com/support/warranty-information/',
         'current Professional Cabinet Saw warranty duration and claim route'
  UNION ALL SELECT 'https://www.reddit.com/r/woodworking/comments/16g7t2n/sawstop_professional_cabinet_saw_review_after_13/',
         'independent thirteen-year 3 HP PCS-family owner report; fence-package identity and workload are incomplete'
  UNION ALL SELECT 'https://www.reddit.com/r/woodworking/comments/sabjhm/9_years_with_a_sawstop_3hp_pcs_what_i_have/',
         'independent nine-year 3 HP PCS-family owner report with maintenance and component complaints; exact package identity is incomplete'
  UNION ALL SELECT 'https://www.reddit.com/r/woodworking/comments/mn1onw/knocking_noise_with_sawstop_pcs31230/',
         'exact PCS31230 owner issue report without representative failure context or verified ownership duration'
  UNION ALL SELECT 'https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=PCS31230-TGP236',
         'exact-title recall API query returned an empty JSON array on December 7 2026; not a universal safety clearance'
  UNION ALL SELECT 'https://www.amazon.com/dp/B009C7NGTE',
         'exact commercial destination for PCS31230-TGP236; no price, rating, or availability claim'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'sawstop-pcs31230-tgp236';

UPDATE products
SET variant_notes = 'PCS31230 identifies the 3 HP, single-phase, 208-240V, 13-amp saw body. TGP236 identifies the 36-inch Professional T-Glide fence, rails, and extension-table package. Keep it separate from PCS175 1.75 HP bodies and TGP252 52-inch packages. Current exact-package documentation conflicts on assembled weight: the product page lists 505 pounds while the February 2024 owner manual lists 426 pounds for the 36-inch T-Glide fence, rails, and table configuration.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'SawStop currently identifies PCS31230-TGP236 as a 3 HP Professional Cabinet Saw package with a 36-inch Professional T-Glide fence system. The exact PCS31230 manual specifies single-phase 208-240V operation at 13 amps, a 10-inch blade, 36-inch maximum rip to the right, 3-1/8-inch maximum cut at 90 degrees, and owner procedures for cartridge inspection and replacement, alignment, gearing adjustment, belt tension, lubrication, cabinet cleaning, rust prevention, and troubleshooting. Current manufacturer documentation conflicts on assembled weight: the exact product page lists 505 pounds, while the February 2024 manual lists 426 pounds for the 36-inch T-Glide fence, rails, and table configuration, so this record preserves both rather than selecting one. The October 2025 exploded catalog names the 3 HP motor, contactor, switch box, power cable, arbor, bearings, pulleys, belts, brake cartridge, guard, cabinet, table, trunnions, gearing, and other structural and electrical components. SawStop also publishes a current exact PCS31230 motor destination, a PCS parts storefront, and a service procedure for replacing the motor and arbor belts that typically recommends replacing both after two to four years of use. This demonstrates substantial documented maintenance and parts support, but it does not prove current stock for every listed part, successful checkout, compatibility across every serial revision, or future supply. Independent owner evidence includes 13-year and 9-year reports for 3 HP PCS-family saws, plus an exact PCS31230 knocking-noise report without verified ownership duration. The long-duration reports are useful but do not establish the exact TGP236 package, controlled workload, full repair history, or representative failure rate. The current warranty remains two years for a new Professional Cabinet Saw and one year for a refurbished saw for the original retail purchaser through an authorized distributor, subject to exclusions. An exact-title SaferProducts query returned an empty JSON array on December 7, 2026; that narrow result is not safety clearance. The Amazon destination still identifies ASIN B009C7NGTE as PCS31230-TGP236, but no price, rating, or availability claim is made. Expected service life, representative failure rate, annual maintenance cost, repair economics, street price, and a Buy-It-for-Life recommendation remain not yet verified.',
    expected_service_life_basis = 'Not yet verified. Independent reports describe 13-year and 9-year ownership of 3 HP PCS-family saws, but exact TGP236 package identity, controlled workload, complete repair history, and representative sampling are absent; the exact PCS31230 issue report does not state a qualifying ownership duration.',
    last_reviewed_date = '2026-12-07'
WHERE slug = 'sawstop-pcs31230-tgp236';

UPDATE product_fields
SET raw_value = 'PCS31230-TGP236 is the current package combining the PCS31230 3 HP Professional Cabinet Saw body with a 36-inch Professional T-Glide fence, rails, and extension table. The manual specifies single-phase 208-240V operation at 13 amps, a 10-inch blade, 36-inch maximum rip to the right, and 3-1/8-inch maximum cut at 90 degrees. Current exact-package documentation conflicts on assembled weight: the product page lists 505 pounds, while the February 2024 owner manual lists 426 pounds for the 36-inch T-Glide fence, rails, and table configuration.',
    display_value = 'PCS31230-TGP236: 3 HP, single-phase 208-240V saw with 36-inch Professional T-Glide package, 36-inch right rip capacity, and 3-1/8-inch cut at 90 degrees. The product page lists 505 pounds while the manual lists 426 pounds for the 36-inch package, an unresolved documentation conflict.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/product/professional-cabinet-saw-pcs31230-tgp236'),
    verified_date = '2026-12-07',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-pcs31230-tgp236')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'SawStop publishes an October 2025 exact 3 HP PCS exploded catalog covering the cabinet, table, 230V contactor, switch box, power cable, exact PCS31230 motor, trunnions, gearing, arbor, bearings, pulleys, motor and arbor belts, brake cartridge, guard, and miter gauge. The current storefront also exposes an exact PCS31230 replacement motor and PCS component categories. This is partial current support: complete inventory, successful checkout for every catalog number, serial-revision compatibility, and future supply were not verified.',
    display_value = 'Partial: the October 2025 exact-model catalog covers the motor, contactor, switch, power cable, arbor, belts, bearings, brake cartridge, guard, trunnions, gearing, cabinet, and table; the current storefront exposes exact-model components, but complete inventory and checkout were not verified.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/wp-content/uploads/2021/10/PCS300_PartsLists_Oct2025.pdf'),
    verified_date = '2026-12-07',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-pcs31230-tgp236')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'SawStop publishes an exact PCS31230 owner manual covering setup, operation, cartridge work, alignment, adjustments, maintenance, troubleshooting, specifications, and illustrated component identification. SawStop separately publishes a detailed service procedure for replacing the motor and arbor belts. These documents materially support owner maintenance and a bounded belt repair, but they are not a comprehensive component-level repair manual.',
    display_value = 'Exact owner operating and maintenance documentation plus a detailed belt-replacement service procedure are available; they are not a comprehensive component-level repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/wp-content/uploads/2021/10/Owners-Manual_Feb-2024.pdf'),
    verified_date = '2026-12-07',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-pcs31230-tgp236')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owner procedures include brake-cartridge inspection after about every 50 hours, cartridge replacement, blade and brake spacing, table and blade alignment, riving-knife and spreader alignment, belt-tension adjustment, gearing adjustment, cabinet cleaning, rust prevention, lubrication of elevation and tilt mechanisms, and troubleshooting. A separate service procedure documents motor and arbor belt replacement and says SawStop typically recommends replacing both belts after two to four years of use. Brake cartridges are sealed with no user-serviceable internal parts, and the published documents do not cover every electrical or structural repair.',
    display_value = 'User-maintainable for brake-cartridge inspection and replacement, alignment, cleaning, rust prevention, lubrication, gearing and belt adjustment, plus documented belt replacement typically recommended after 2 to 4 years; sealed cartridges and undocumented component repairs remain outside owner service.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/wp-content/uploads/2025/10/Belts-Replacing-Arbor-Motor-Belts-PCS.pdf'),
    verified_date = '2026-12-07',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-pcs31230-tgp236')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'SawStop warrants a new Professional Cabinet Saw purchased by the original retail purchaser from an authorized SawStop distributor against defects in material and workmanship for two years; a refurbished Professional Cabinet Saw receives one year. Misuse, abuse, negligence, accidents, normal wear and tear, unauthorized repair or alteration, lack of maintenance, modification without prior written permission, and use outside the country of the authorized distributor are excluded. SawStop directs owners to contact SawStop before returning a saw or part for warranty inspection.',
    display_value = '2 years new or 1 year refurbished for the original retail purchaser through an authorized distributor; misuse, wear, unauthorized repair or modification, lack of maintenance, and out-of-country use are excluded.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/support/warranty-information/'),
    verified_date = '2026-12-07',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-pcs31230-tgp236')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-07',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-pcs31230-tgp236')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-07',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-pcs31230-tgp236')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.sawstop.com/product-category/parts/pcs',
    repair_manual_available = 0,
    repair_manual_url = 'https://www.sawstop.com/wp-content/uploads/2021/10/Owners-Manual_Feb-2024.pdf',
    serviceability = 'user-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.sawstop.com/wp-content/uploads/2025/10/Belts-Replacing-Arbor-Motor-Belts-PCS.pdf'),
    verified_date = '2026-12-07'
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-pcs31230-tgp236');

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
  '2 years new; 1 year refurbished.',
  'Defects in material or workmanship for the original retail purchaser of a Professional Cabinet Saw purchased from an authorized SawStop distributor.',
  'Misuse, abuse, negligence, accidents, normal wear and tear, unauthorized repair or alteration, lack of maintenance, and use outside the authorized distributor''s country are excluded; current SawStop terms apply.',
  s.id,
  '2026-12-07'
FROM products p
JOIN sources s ON s.url = 'https://www.sawstop.com/support/warranty-information/'
WHERE p.slug = 'sawstop-pcs31230-tgp236'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-07'
WHERE product_id = (SELECT id FROM products WHERE slug = 'sawstop-pcs31230-tgp236')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B009C7NGTE?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '82');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-07');

COMMIT;
