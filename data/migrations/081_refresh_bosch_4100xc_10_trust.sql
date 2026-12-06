PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.boschtools.com/us/en/products/4100xc-10-0601B13016', 'Bosch 4100XC-10 official product page', 'manufacturer', '2026-12-06'),
  ('https://www.boschtools.com/ca/en/products/4100xc-10-0601B13016', 'Bosch 4100XC-10 manufacturer-hosted owner review feed', 'owner-report', '2026-12-06'),
  ('https://ocsmedia.boschtools.com/binary/manualsmedia/o206944v2_1600A01Z1U_1019_4100XC.pdf', 'Bosch 4100XC operating and safety manual dated October 31 2019', 'manufacturer', '2026-12-06'),
  ('https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/4100xc-10-3601L13015', 'Bosch 4100XC exact-tool-number 3601L13015 spare-parts catalog', 'manufacturer', '2026-12-06'),
  ('https://www.boschtools.com/us/en/service/product-warranty', 'Bosch current portable and benchtop power-tool warranty', 'manufacturer', '2026-12-06'),
  ('https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=4100XC-10', 'SaferProducts exact-title 4100XC-10 recall API query', 'other', '2026-12-06'),
  ('https://www.amazon.com/dp/B0851KL858', 'Amazon exact Bosch 4100XC-10 destination', 'other', '2026-12-06')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-4100xc-10');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.boschtools.com/us/en/products/4100xc-10-0601B13016' AS url,
         'current exact-package identity, order number, specifications, included GTA47W stand, controls, guarding, dimensions, and weight' AS purpose
  UNION ALL SELECT 'https://www.boschtools.com/ca/en/products/4100xc-10-0601B13016',
         'manufacturer-hosted owner reports, limited to current-model-labeled evidence because the feed also contains explicitly older 4100-family reports'
  UNION ALL SELECT 'https://ocsmedia.boschtools.com/binary/manualsmedia/o206944v2_1600A01Z1U_1019_4100XC.pdf',
         'exact-model operating, safety, maintenance, lubrication, troubleshooting, alignment, replacement, and qualified-repair boundaries'
  UNION ALL SELECT 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/4100xc-10-3601L13015',
         'current exact-tool-number 3601L13015 exploded catalog and dated status snapshot for structural, motor, drive, electrical, control, and stand-related parts'
  UNION ALL SELECT 'https://www.boschtools.com/us/en/service/product-warranty',
         'current one-year portable and benchtop power-tool warranty, original-purchaser requirement, claim process, and accessory exclusions'
  UNION ALL SELECT 'https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=4100XC-10',
         'exact-title recall API query returned an empty result on December 6 2026; not a universal safety clearance'
  UNION ALL SELECT 'https://www.amazon.com/dp/B0851KL858',
         'exact commercial destination for the Bosch 4100XC-10; no price, rating, or availability claim'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'bosch-4100xc-10';

UPDATE products
SET sku = '0601B13016',
    variant_notes = 'Exact current US 4100XC-10 package, Bosch order number 0601B13016, containing the 4100XC saw with tool number 3601L13015 and the GTA47W Gravity-Rise wheeled stand. Keep this package separate from older Bosch 4100-family saws and stand revisions that appear in the shared manufacturer-hosted review feed.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'Bosch currently identifies the exact 4100XC-10 package as order number 0601B13016: a 15-amp, 3,650-rpm, 10-inch worksite table saw with 30-inch right rip capacity, 94-pound saw-and-stand weight, soft start, Constant Response circuitry, restart protection, SquareLock fence, Smart Guard system, and the GTA47W Gravity-Rise wheeled stand. The exact tool-number 3601L13015 catalog exposed 219 unique spare-part numbers on December 6, 2026. It explicitly labeled 190 in stock, one nameplate out of stock, and 28 without an in-stock label; listed service parts included the motor, armature, carbon brushes, bearings, gear housing, toothed gears, switch, housings, rails, and hardware. This is a dated catalog-status snapshot, not proof of successful checkout, compatibility with a different production code, or future supply. The exact-model manual supports blade replacement, blade and fence alignment, dust removal, guard maintenance, table waxing, and occasional oiling of the sliding rails and table locking cams. It recommends factory or authorized service after six months to one year depending on use for brushes, cleaning, inspection, relubrication, electrical testing, and repairs, and routes all electrical and mechanical repairs to trained repair personnel. Current exact-model-labeled owner evidence is mixed: one October 2026 report says the saw had worked well for several years but criticizes weak wheel-lift tubing, and a separate two-to-three-year report says the saw still ran and cut while the stand collapsed after five or six uses. Another report explicitly identifies a new 4100XC stand collapse after two weeks. The same hosted feed also contains reports that explicitly describe older 4100-family machines purchased in 2010 or 2011 and an eighteen-year-old saw, so those cannot establish exact 4100XC-10 longevity. The current one-year warranty applies to the original purchaser of Bosch portable and benchtop tools, excludes misuse, careless handling, unauthorized repair, and accessory items such as saw blades, and requires prepaid return of the complete tool for a claim. The exact-title recall query returned an empty result on December 6, 2026, which is not safety clearance. Representative failure rate, expected service life, annual maintenance cost, repair economics, street price, and a Buy-It-for-Life recommendation remain not yet verified.',
    expected_service_life_basis = 'Not yet verified. Current exact-model-labeled owner reports include several years of satisfactory saw operation alongside stand-tubing failures, but the manufacturer-hosted feed commingles older 4100-family machines and the bounded evidence is not representative lifespan data for order number 0601B13016.',
    last_reviewed_date = '2026-12-06'
WHERE slug = 'bosch-4100xc-10';

UPDATE product_fields
SET raw_value = 'Bosch identifies 4100XC-10 as order number 0601B13016, an exact US package containing the 4100XC 10-inch worksite table saw and GTA47W Gravity-Rise wheeled stand. The current page lists a 15-amp motor, 3,650-rpm no-load speed, 30-inch right and 8.5-inch left rip capacities, 3-1/8-inch maximum cut at 90 degrees, 2-1/4-inch maximum cut at 45 degrees, 58-pound bare-saw weight, and 94-pound saw-and-stand weight, plus soft start, Constant Response circuitry, restart protection, SquareLock fence, Smart Guard system, and arbor lock.',
    display_value = 'Exact 4100XC-10 package (order 0601B13016): 15-amp, 3,650-rpm 10-inch saw with 30-inch right rip capacity, 94-pound saw-and-stand weight, Smart Guard system, SquareLock fence, and included GTA47W Gravity-Rise stand.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtools.com/us/en/products/4100xc-10-0601B13016'),
    verified_date = '2026-12-06',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-4100xc-10')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The exact tool-number 3601L13015 exploded catalog exposed 219 unique spare-part numbers on December 6, 2026. It explicitly labeled 190 in stock, one nameplate out of stock, and 28 without an in-stock label. Listed service parts included the motor, armature, carbon brushes, ball bearings, gear housing, toothed gears, bearing sleeve, switch, housings, rails, table components, and hardware. This is a volatile dated status snapshot and does not prove successful checkout, every production-code compatibility, or future supply.',
    display_value = 'Partial: the exact 3601L13015 catalog displayed 219 unique part numbers, including the motor, armature, carbon brushes, bearings, gears, switch, housings, rails, and hardware; 190 were labeled in stock, one out of stock, and 28 had no in-stock label in this dated snapshot.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/4100xc-10-3601L13015'),
    verified_date = '2026-12-06',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-4100xc-10')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'Bosch publishes an exact 4100XC operating and safety manual dated October 31, 2019. It documents assembly, blade and riving-knife replacement, blade and fence alignment, positive-stop adjustment, cleaning, lubrication, maintenance, troubleshooting, guarding, and dust collection. It is not an owner-repair manual: all electrical and mechanical repairs are assigned to trained repair personnel using identical replacement parts.',
    display_value = 'Exact-model operating, safety, maintenance, alignment, lubrication, and troubleshooting manual is available, but it is not an owner-repair manual and routes electrical and mechanical repairs to trained service.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://ocsmedia.boschtools.com/binary/manualsmedia/o206944v2_1600A01Z1U_1019_4100XC.pdf'),
    verified_date = '2026-12-06',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-4100xc-10')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owner procedures include blade replacement, blade and rip-fence alignment, guard and anti-kickback-device maintenance, frequent dust removal from the cabinet and motor, blade cleaning, table waxing, and occasional oiling of the sliding rails and front and rear table locking cams. The manual advises returning the saw after six months to one year depending on use for brush replacement, cleaning, inspection, fresh lubrication, electrical testing, and repairs. All electrical and mechanical repairs are reserved for trained repair personnel, a Bosch Factory Service Center, an Authorized Service Station, or another competent repair service.',
    display_value = 'User-maintainable for blade replacement, alignment, dust removal, guard care, table waxing, and oiling the rails and locking cams; Bosch recommends trained service after six months to one year for brushes, inspection, relubrication, electrical testing, and all electrical or mechanical repairs.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://ocsmedia.boschtools.com/binary/manualsmedia/o206944v2_1600A01Z1U_1019_4100XC.pdf'),
    verified_date = '2026-12-06',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-4100xc-10')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'Bosch warrants portable and benchtop power tools to the original purchaser for one year from purchase against defects in material or workmanship. Bosch provides repair or replacement of qualifying defective parts without charge. Misuse, careless handling, and repair by persons other than Bosch or an Authorized Service Station are excluded. Accessory items including circular saw blades are excluded, and a claim requires prepaid return of the complete tool.',
    display_value = '1-year limited warranty for the original purchaser; misuse, careless handling, unauthorized repair, and accessories such as saw blades are excluded, and the complete tool must be returned transportation prepaid for a claim.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.boschtools.com/us/en/service/product-warranty'),
    verified_date = '2026-12-06',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-4100xc-10')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-06',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-4100xc-10')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-06',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-4100xc-10')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/4100xc-10-3601L13015',
    repair_manual_available = 0,
    repair_manual_url = 'https://ocsmedia.boschtools.com/binary/manualsmedia/o206944v2_1600A01Z1U_1019_4100XC.pdf',
    serviceability = 'user-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://ocsmedia.boschtools.com/binary/manualsmedia/o206944v2_1600A01Z1U_1019_4100XC.pdf'),
    verified_date = '2026-12-06'
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-4100xc-10');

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
  '1-year limited warranty',
  'Defects in material or workmanship for the original purchaser of Bosch corded portable and benchtop power tools.',
  'Misuse, careless handling, unauthorized repair, and accessory items such as saw blades are excluded. The complete product must be returned transportation prepaid under Bosch''s current claim terms.',
  s.id,
  '2026-12-06'
FROM products p
JOIN sources s ON s.url = 'https://www.boschtools.com/us/en/service/product-warranty'
WHERE p.slug = 'bosch-4100xc-10'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-06'
WHERE product_id = (SELECT id FROM products WHERE slug = 'bosch-4100xc-10')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B0851KL858?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '81');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-06');

COMMIT;
