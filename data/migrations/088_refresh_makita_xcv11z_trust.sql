PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.makitatools.com/products/details/XCV11Z', 'Makita XCV11Z official product page', 'manufacturer', '2026-12-13'),
  ('https://cdn.makitatools.com/apps/cms/doc/prod/XCV/db17dbf5-e6dc-42f4-bed4-ee2ed457e129_XCV11_IM_885666A942_C6977.pdf', 'Makita XCV11 instruction manual', 'manufacturer', '2026-12-13'),
  ('https://cdn.makitatools.com/apps/cms/doc/prod/XCV/45b60f26-d035-407f-959f-112510220571_XCV11_PB_Breakdown_XCV11Z_01-19.pdf', 'Makita XCV11Z parts breakdown dated January 2019', 'manufacturer', '2026-12-13'),
  ('https://cdn.makitatools.com/apps/PriceManagement/upload/Nov%202026%20Parts%20Price%20List_2026_11_16_0956AM.xlsx', 'Makita USA parts price list effective November 16 2026', 'manufacturer', '2026-12-13'),
  ('https://www.makitatools.com/service/warranty', 'Makita USA current warranty policy', 'manufacturer', '2026-12-13'),
  ('https://www.makitatools.com/service/directrepair', 'Makita Direct Repair', 'manufacturer', '2026-12-13'),
  ('https://www.reddit.com/r/Makita/comments/1jhmkwv/bought_the_xcv11z_wetdry_vac_returned_it_less/', 'Mixed exact-model Makita XCV11Z owner reports including six-year use and an immediate return', 'owner-report', '2026-12-13'),
  ('https://www.reddit.com/r/Truckers/comments/1j49kl6/which_portable_vacuum_do_you_use/', 'Makita XCV11Z truck-use report after almost three years', 'owner-report', '2026-12-13'),
  ('https://www.reddit.com/r/Makita/comments/1efx04r/owners_of_the_2_gallon_18v_vacuum_would_you/', 'Makita XCV11Z three-year owner report and filter-clogging limitation', 'owner-report', '2026-12-13'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC recall listing CSV', 'first-party', '2026-12-13'),
  ('https://www.amazon.com/dp/B07M8JTDNS', 'Amazon exact Makita XCV11Z destination', 'other', '2026-12-13')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xcv11z');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.makitatools.com/products/details/XCV11Z' AS url,
         'current exact tool-only package identity, included accessories, performance specifications, and linked documentation' AS purpose
  UNION ALL SELECT 'https://cdn.makitatools.com/apps/cms/doc/prod/XCV/db17dbf5-e6dc-42f4-bed4-ee2ed457e129_XCV11_IM_885666A942_C6977.pdf',
         'exact-model operation, tank and HEPA-filter maintenance, operating limits, and authorized-service boundary'
  UNION ALL SELECT 'https://cdn.makitatools.com/apps/cms/doc/prod/XCV/45b60f26-d035-407f-959f-112510220571_XCV11_PB_Breakdown_XCV11Z_01-19.pdf',
         'exact-model four-page parts breakdown dated January 2019 with 44 unique extracted identifiers'
  UNION ALL SELECT 'https://cdn.makitatools.com/apps/PriceManagement/upload/Nov%202026%20Parts%20Price%20List_2026_11_16_0956AM.xlsx',
         'November 2026 comparison against the exact breakdown: 37 identifiers present, 36 categorized REG, one categorized OPE, none marked discontinued, and seven absent; not live-stock or checkout proof'
  UNION ALL SELECT 'https://www.makitatools.com/service/warranty',
         'current three-year lithium-ion-tool warranty, repair-or-replace remedy, and exclusions'
  UNION ALL SELECT 'https://www.makitatools.com/service/directrepair',
         'current factory repair path, warranty-cost boundary, estimate option, and shipping limits'
  UNION ALL SELECT 'https://www.reddit.com/r/Makita/comments/1jhmkwv/bought_the_xcv11z_wetdry_vac_returned_it_less/',
         'mixed anecdotal exact-model evidence including six years of several-times-weekly use and an immediate return for poor suction'
  UNION ALL SELECT 'https://www.reddit.com/r/Truckers/comments/1j49kl6/which_portable_vacuum_do_you_use/',
         'anecdotal exact-model truck-use report after almost three years without an issue'
  UNION ALL SELECT 'https://www.reddit.com/r/Makita/comments/1efx04r/owners_of_the_2_gallon_18v_vacuum_would_you/',
         'anecdotal exact-model three-year report noting frequent continued use and fairly quick HEPA clogging in woodworking'
  UNION ALL SELECT 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv',
         'bounded exact-term search of the current downloadable CPSC recall listing'
  UNION ALL SELECT 'https://www.amazon.com/dp/B07M8JTDNS',
         'current exact XCV11Z commercial destination; no price, rating, seller, or availability claim'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'makita-xcv11z';

UPDATE products
SET variant_notes = 'XCV11Z is the standalone U.S. 18V LXT tool-only package with a round wet/dry HEPA filter, pre-filter set, upholstery nozzle, crevice nozzle, and 1-inch by 6.5-foot anti-static hose. Battery, charger, and shoulder strap are not included. Evidence from the XCV11T two-battery kit and ADCV11Z Outdoor Adventure variant is not transferred to this record.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'Makita currently identifies XCV11Z as an 18V LXT brushless two-gallon HEPA portable wet/dry dust extractor and vacuum sold as a tool-only package. The product page lists 57 CFM, 27 inches of water lift, and up to 60 minutes of run time with a separately sold 5.0Ah BL1850B battery. The exact package includes a round wet/dry HEPA filter, pre-filter set, upholstery nozzle, crevice nozzle, and 1-inch by 6.5-foot anti-static hose; battery, charger, and shoulder strap are not included. The exact four-page parts breakdown dated January 2019 contains 44 unique extracted part identifiers covering the controller, indicator circuit, switch, stator, rotor, fan, housings, seals, filter, tank, hose, and nozzles. Makita USA''s parts price list effective November 16, 2026 contains 37 of those identifiers: 36 are categorized REG, one is categorized OPE, none is marked discontinued, and seven are absent. REG and OPE are catalog categories, not stock states. The workbook is a dated catalog and price-list snapshot, not proof of live inventory, successful checkout, production-revision compatibility, or future supply. The manual tells owners to empty the tank at least daily depending on dust volume, clean a clogged HEPA filter from time to time, wash it occasionally in water, dry it thoroughly in shade, and replace worn filters; it routes repairs and other maintenance or adjustment to Makita Authorized or Factory Service Centers. Direct Repair remains available with no user cost for covered warranty work and an estimate option for non-warranty repairs, but no XCV11Z-specific ceiling or complete repair economics are published. Current lithium-ion-tool warranty terms provide three years from original purchase against defects in workmanship and materials, with repair or replacement after inspection, subject to exclusions for repair attempts by others, normal wear, abuse, misuse, improper maintenance or operation, and alterations. Exact-model owner evidence remains mixed and anecdotal: one owner reported six years of use several times a week on different Makita tools, a truck driver reported almost three years without an issue, another owner reported about three years and continued frequent use while noting that the HEPA filter clogs fairly quickly in woodworking, and the first thread''s author returned the unit after one use because suction was inadequate for that application. These reports do not establish representative service life, failure rate, or universal extraction performance. The 10,157-row CPSC downloadable recall listing, current through November 25, 2026, returned no exact XCV11Z, XCV11, or B07M8JTDNS text match; that bounded search is not safety clearance. Amazon currently identifies ASIN B07M8JTDNS as the exact XCV11Z tool-only package, but this record publishes no Amazon price, rating, seller, or availability claim. Expected service life, representative failure rate, annual maintenance cost, complete repair economics, current street price, and a Buy-It-for-Life recommendation remain not yet verified.',
    expected_service_life_basis = 'Not yet verified. Accepted exact-model owner evidence includes individual reports at about three years, almost three years, and six years, plus an immediate return for inadequate suction; none supplies controlled workload, complete repair history, or representative sampling.',
    last_reviewed_date = '2026-12-13'
WHERE slug = 'makita-xcv11z';

UPDATE product_fields
SET raw_value = 'XCV11Z is an 18V LXT brushless two-gallon HEPA portable wet/dry dust extractor and vacuum sold as a tool-only package. Makita lists 57 CFM, 27 inches of water lift, and up to 60 minutes of run time with a separately sold 5.0Ah BL1850B battery. The package includes a round wet/dry HEPA filter, pre-filter set, upholstery nozzle, crevice nozzle, and 1-inch by 6.5-foot anti-static hose; battery, charger, and shoulder strap are not included.',
    display_value = '18V LXT brushless 2-gallon HEPA wet/dry vacuum: 57 CFM, 27-inch water lift, tool-only, with filter, pre-filter, nozzles, and hose.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.makitatools.com/products/details/XCV11Z'),
    verified_date = '2026-12-13',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xcv11z')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The exact XCV11Z four-page parts breakdown dated January 2019 contains 44 unique extracted part identifiers. Makita USA''s price list effective November 16, 2026 contains 37 of those identifiers: 36 are categorized REG, one is categorized OPE, none is marked discontinued, and seven are absent. REG and OPE are catalog categories rather than stock states. This dated workbook does not prove live inventory, successful checkout, compatibility with every production revision, or future supply.',
    display_value = 'Partial: 44 breakdown identifiers; the November 2026 price list contains 37, with 36 REG, one OPE, none marked discontinued, and seven absent. This dated catalog is not live stock or future-supply proof.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/PriceManagement/upload/Nov%202026%20Parts%20Price%20List_2026_11_16_0956AM.xlsx'),
    verified_date = '2026-12-13',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xcv11z')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'Makita publishes an exact XCV11 operating, safety, and maintenance manual. It documents daily tank emptying depending on dust volume, periodic HEPA-filter cleaning, occasional water washing, thorough shade drying, and worn-filter replacement. It directs repairs and other maintenance or adjustment to Makita Authorized or Factory Service Centers and is not an owner-repair manual.',
    display_value = 'Official manual covers tank and HEPA-filter maintenance; it is not an owner-repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/cms/doc/prod/XCV/db17dbf5-e6dc-42f4-bed4-ee2ed457e129_XCV11_IM_885666A942_C6977.pdf'),
    verified_date = '2026-12-13',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xcv11z')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owners can empty the tank at least daily depending on dust volume, clean and occasionally wash the HEPA filter, dry it thoroughly, and replace it when worn. Internal repairs and other maintenance or adjustment route to Makita Authorized or Factory Service Centers. Makita Direct Repair offers free shipping within its published limits, no user cost for covered warranty repairs, and an estimate option for non-warranty work.',
    display_value = 'Owner care covers daily tank emptying and HEPA maintenance; internal repairs route to authorized service, with Makita Direct Repair available.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/cms/doc/prod/XCV/db17dbf5-e6dc-42f4-bed4-ee2ed457e129_XCV11_IM_885666A942_C6977.pdf'),
    verified_date = '2026-12-13',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xcv11z')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'Makita''s current lithium-ion-tool warranty covers defects in workmanship and materials for three years from original purchase and provides repair or replacement after inspection when the trouble qualifies. Repairs made or attempted by others, normal wear and tear, abuse, misuse, improper maintenance or operation, and alterations are excluded.',
    display_value = '3-year limited warranty against defects; normal wear, misuse, unauthorized repair, improper maintenance or operation, and alterations are excluded.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.makitatools.com/service/warranty'),
    verified_date = '2026-12-13',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xcv11z')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-13',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xcv11z')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-13',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xcv11z')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://cdn.makitatools.com/apps/PriceManagement/upload/Nov%202026%20Parts%20Price%20List_2026_11_16_0956AM.xlsx',
    repair_manual_available = 0,
    repair_manual_url = 'https://cdn.makitatools.com/apps/cms/doc/prod/XCV/db17dbf5-e6dc-42f4-bed4-ee2ed457e129_XCV11_IM_885666A942_C6977.pdf',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn.makitatools.com/apps/PriceManagement/upload/Nov%202026%20Parts%20Price%20List_2026_11_16_0956AM.xlsx'),
    verified_date = '2026-12-13'
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xcv11z');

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
  '3-year limited warranty for Makita lithium-ion tools.',
  'Repair or replacement without charge for defects in workmanship or materials during the three-year period from original purchase.',
  'Repairs by others, normal wear, abuse, misuse, improper maintenance or operation, alterations, and current Makita terms apply.',
  s.id,
  '2026-12-13'
FROM products p
JOIN sources s ON s.url = 'https://www.makitatools.com/service/warranty'
WHERE p.slug = 'makita-xcv11z'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-13'
WHERE product_id = (SELECT id FROM products WHERE slug = 'makita-xcv11z')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B07M8JTDNS?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '88');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-13');

COMMIT;
