PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.grizzly.com/products/grizzly-10-2-hp-120v-hybrid-table-saw-w-t-shaped-fence/g0771z', 'Grizzly G0771Z official product page', 'manufacturer', '2026-12-04'),
  ('https://cdn2.grizzly.com/specsheets/g0771z_ds.pdf', 'Grizzly G0771Z machine data sheet current December 2 2026', 'manufacturer', '2026-12-04'),
  ('https://cdn1.grizzly.com/manuals/g0771z_m.pdf', 'Grizzly G0771Z owner manual revised July 2024 with December 2025 update', 'manufacturer', '2026-12-04'),
  ('https://cdn0.grizzly.com/partslists/g0771z_pl.pdf', 'Grizzly G0771Z parts list for machines manufactured since July 2024', 'manufacturer', '2026-12-04'),
  ('https://www.grizzly.com/products/g0771z/parts', 'Grizzly G0771Z exact-model parts catalog', 'manufacturer', '2026-12-04'),
  ('https://support.grizzly.com/hc/en-us/articles/4405505042839-How-can-I-purchase-parts', 'Grizzly current parts purchasing and revision-matching guidance', 'manufacturer', '2026-12-04'),
  ('https://support.grizzly.com/hc/en-us/articles/4404724076951-Do-you-discontinue-parts', 'Grizzly current replacement-parts retention policy', 'manufacturer', '2026-12-04'),
  ('https://support.grizzly.com/hc/en-us/articles/23294713462167-Can-you-repair-my-item', 'Grizzly current repair service policy', 'manufacturer', '2026-12-04'),
  ('https://support.grizzly.com/hc/en-us/articles/4407181257751-Do-your-items-carry-a-warranty', 'Grizzly current house-brand limited warranty policy', 'manufacturer', '2026-12-04'),
  ('https://www.reddit.com/r/woodworking/comments/16qco9f/table_saw_lifting_mechanism_problems/', 'G0771Z owner report about a blade-lift failure and replacement-part delay', 'owner-report', '2026-12-04'),
  ('https://www.sawmillcreek.org/threads/grizzly-g0771z-user-opinions-thoughts.261090/', 'Sawmill Creek G0771Z early-owner setup and alignment reports', 'owner-report', '2026-12-04'),
  ('https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=G0771Z', 'SaferProducts exact-title G0771Z recall API query', 'other', '2026-12-04'),
  ('https://www.cpsc.gov/Recalls/2015/Grizzly-Recalls-Table-Saws', 'CPSC 2015 recall for separate Grizzly G0771 table saw', 'other', '2026-12-04'),
  ('https://www.amazon.com/dp/B07K7SZPBR', 'Amazon exact Grizzly G0771Z destination', 'other', '2026-12-04')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'grizzly-g0771z');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.grizzly.com/products/grizzly-10-2-hp-120v-hybrid-table-saw-w-t-shaped-fence/g0771z' AS url,
         'current exact-model product identity and official document route' AS purpose
  UNION ALL SELECT 'https://cdn2.grizzly.com/specsheets/g0771z_ds.pdf',
         'manufacturer specification sheet accurate as of December 2 2026 for current G0771Z dimensions, weight, electrical configuration, capacity, construction, and one-year warranty listing'
  UNION ALL SELECT 'https://cdn1.grizzly.com/manuals/g0771z_m.pdf',
         'July 2024 base owner manual plus December 2025 update for machines manufactured since December 2025, including maintenance, troubleshooting, adjustments, service procedures, parts, wiring, and revision boundaries'
  UNION ALL SELECT 'https://cdn0.grizzly.com/partslists/g0771z_pl.pdf',
         'revision-specific exact-model component identifiers for machines manufactured since July 2024 plus explicit availability limitation'
  UNION ALL SELECT 'https://www.grizzly.com/products/g0771z/parts',
         'exact-model online parts catalog; current individual stock and successful checkout were not independently verified'
  UNION ALL SELECT 'https://support.grizzly.com/hc/en-us/articles/4405505042839-How-can-I-purchase-parts',
         'current parts-search, revision matching, substitution, limited-availability, out-of-stock, and discontinued-part guidance'
  UNION ALL SELECT 'https://support.grizzly.com/hc/en-us/articles/4404724076951-Do-you-discontinue-parts',
         'current policy to retain replacement parts during production and for up to five years after discontinuation, subject to remaining stock and substitutes'
  UNION ALL SELECT 'https://support.grizzly.com/hc/en-us/articles/23294713462167-Can-you-repair-my-item',
         'current Grizzly technical-support and factory-repair route, authorization requirement, no-onsite boundary, freight responsibility, and general non-warranty fee schedule'
  UNION ALL SELECT 'https://support.grizzly.com/hc/en-us/articles/4407181257751-Do-your-items-carry-a-warranty',
         'current one-year Grizzly house-brand warranty, original-purchaser requirement, proof-of-purchase requirement, and exclusions'
  UNION ALL SELECT 'https://www.reddit.com/r/woodworking/comments/16qco9f/table_saw_lifting_mechanism_problems/',
         'bounded exact-model owner-reported blade-lift failure and replacement-part delay without purchase date, ownership duration, workload, revision identity, or completed repair outcome'
  UNION ALL SELECT 'https://www.sawmillcreek.org/threads/grizzly-g0771z-user-opinions-thoughts.261090/',
         'bounded 2018 exact-model early-use reports covering setup, cast-iron wing fit, alignment, fence adjustment, replacement-part delay, and differing same-batch experiences; these predate the current July 2024 revision'
  UNION ALL SELECT 'https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=G0771Z',
         'exact-title recall API query returned an empty result on December 4 2026; not a universal safety clearance'
  UNION ALL SELECT 'https://www.cpsc.gov/Recalls/2015/Grizzly-Recalls-Table-Saws',
         'CPSC recall boundary for the separate G0771 model and specified serial range, not the G0771Z in this record'
  UNION ALL SELECT 'https://www.amazon.com/dp/B07K7SZPBR',
         'exact commercial destination whose indexed product identity matches Grizzly G0771Z; no price, rating, or availability claim'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'grizzly-g0771z';

UPDATE products
SET variant_notes = 'Exact current Grizzly G0771Z 10-inch 2 HP hybrid table saw. The current specification sheet is accurate as of December 2, 2026. The base owner manual is revised July 2024 for machines manufactured since 07/24, and its latest included update applies to machines manufactured since 12/25; match the machine ID-label manufacture date to the applicable manual, wiring, insert, switch, motor, and part revision before service. The 2015 CPSC recall cited in this record covers the separate G0771 and specified serial numbers, not the G0771Z; do not transfer that recall or findings from other Grizzly table-saw models to this package.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'Grizzly currently publishes a G0771Z specification sheet dated December 2, 2026, a July 2024 owner manual, a December 2025 update for machines manufactured since 12/25, and an exact revision-aware parts list. The documentation identifies the motor, capacitors, bearings, arbor, belt, trunnions, fence, switch, blade guard, and other service components and provides maintenance, troubleshooting, calibration, alignment, and belt-replacement procedures. Grizzly states that replacement parts are kept during production and for up to five years after discontinuation, but the exact parts documents do not guarantee every shown component is orderable and current individual stock or checkout was not independently verified. The current repair policy offers phone or email help and authorized factory repair without onsite service; this 286-pound machine must be crated and shipped by LTL at the owner''s expense for non-warranty factory work. The retained 2023 owner report describes a blade-lift failure and delayed replacement part without purchase date, ownership duration, workload, revision identity, or completed outcome. A separate 2018 thread contains mixed early-use setup and alignment reports from a pre-07/24 revision, not representative long-duration evidence for the current machine. A bounded current search produced no retrievable qualifying long-duration exact-model history, so expected service life, representative failure rate, annual maintenance cost, repair economics, street price, and a Buy-It-for-Life recommendation remain not yet verified. The CPSC''s 2015 recall names model G0771 and specified serial numbers, not G0771Z. The exact-title G0771Z SaferProducts query returned an empty result on December 4, 2026; that narrow query is not safety clearance.',
    expected_service_life_basis = 'Not yet verified. The accepted exact-model evidence consists of one repair report without purchase date or ownership duration and mixed 2018 early-use reports for a pre-07/24 revision; the bounded current search produced no retrievable qualifying long-duration history for the current G0771Z revision.',
    last_reviewed_date = '2026-12-04'
WHERE slug = 'grizzly-g0771z';

UPDATE product_fields
SET raw_value = 'Grizzly identifies the exact current G0771Z as a 10-inch 2 HP hybrid table saw that can operate on 120V or 240V and is prewired for 120V. The December 2, 2026 specification sheet lists a 286-pound machine, 64 x 40-1/4 x 36-inch overall dimensions, 30-inch right rip capacity, 3-1/4-inch maximum 90-degree cut, a precision-ground cast-iron table and wings, cast-iron trunnions, and a belt-drive TEFC capacitor-start induction motor.',
    display_value = 'Exact current Grizzly G0771Z 10-inch 2 HP 120V/240V hybrid table saw, prewired for 120V: 286 pounds, 30-inch right rip capacity, precision-ground cast-iron table and wings, cast-iron trunnions, and belt-drive induction motor.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn2.grizzly.com/specsheets/g0771z_ds.pdf'),
    verified_date = '2026-12-04',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'grizzly-g0771z')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The current exact-model manual and parts list identify a revision-specific 2 HP motor, motor fan and cover, run and start capacitors, centrifugal switch and contacts, motor and arbor bearings, arbor, pulleys, poly-V belt, main trunnions, elevation and tilt components, switch assemblies, fence parts, riving knife, blade guard, cabinet, and hardware. The December 2025 update adds revised table and insert parts for machines manufactured since 12/25. Grizzly says its online parts store shows current and legacy parts, substitutes, low supply, out-of-stock status, and revision identifiers, and states that replacement parts are retained during production and for up to five years after discontinuation. The manuals explicitly do not guarantee every shown part is available; current individual stock, successful checkout, compatibility with every production revision, and future supply were not independently verified.',
    display_value = 'Partial: exact-model revision-aware documentation identifies the motor, capacitors, bearings, arbor, belt, trunnions, switch, fence, and blade-guard components, but the list is not live stock proof and not every shown part is guaranteed available; match the manufacture date before ordering.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn0.grizzly.com/partslists/g0771z_pl.pdf'),
    verified_date = '2026-12-04',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'grizzly-g0771z')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'The July 2024 exact-model owner manual and December 2025 update provide a maintenance schedule, cast-iron protection, trunnion and leadscrew lubrication, motor and electrical troubleshooting, blade and fence calibration, miter-slot and riving-knife alignment, table-insert adjustment, belt tensioning and replacement, 120V and 240V wiring diagrams, and a revision-specific parts catalog. The 240V conversion and electrical installation are assigned to an electrician or qualified service personnel. The manual is a substantial owner maintenance and service guide, but it is not a complete rebuild manual for every component or production revision.',
    display_value = 'Substantial exact-model owner''s manual: maintenance and service procedures include troubleshooting, lubrication, insert adjustment, belt replacement, alignment, and calibration; qualified personnel are required for voltage conversion and electrical work.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://cdn1.grizzly.com/manuals/g0771z_m.pdf'),
    verified_date = '2026-12-04',
    reverify_days = 365
WHERE product_id = (SELECT id FROM products WHERE slug = 'grizzly-g0771z')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owner-serviceable work includes the documented weekly and monthly cleaning, six-to-twelve-month lubrication, inspection, alignment and calibration procedures, insert adjustment, belt tensioning and replacement, and revision-matched component replacement within the owner''s skill level. Grizzly says product specialists can guide minor repairs by phone or email and offers authorized factory repair at its facilities, but no onsite repair. Factory work requires prior authorization. For non-warranty repairs, machines over 70 pounds must be crated and shipped by LTL freight at the owner''s expense both ways; the current general policy lists a diagnostic fee and hourly labor plus parts, with an estimate after inspection rather than a G0771Z-specific repair ceiling.',
    display_value = 'Owner-serviceable for documented maintenance, adjustment, calibration, and belt replacement; Grizzly factory repair has no onsite service, requires prior authorization, and requires owner-arranged LTL freight for this 286-pound machine during non-warranty work.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://support.grizzly.com/hc/en-us/articles/23294713462167-Can-you-repair-my-item'),
    verified_date = '2026-12-04',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'grizzly-g0771z')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'Grizzly currently warrants its house-brand products to the original purchaser for one year from purchase. Proof of purchase is required. Current exclusions include misuse, abuse, negligence, accidents, repairs, improper wiring, alterations, lack of maintenance, and consumable parts; third-party repairs, services, and machinery transport expenses are not reimbursed, and liability is limited to the purchase price.',
    display_value = '1-year limited warranty for the original purchaser from purchase, with proof of purchase required; misuse, repairs, improper wiring, alterations, lack of maintenance, consumables, third-party repair costs, and transport expenses are excluded or not reimbursed.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://support.grizzly.com/hc/en-us/articles/4407181257751-Do-your-items-carry-a-warranty'),
    verified_date = '2026-12-04',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'grizzly-g0771z')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-04',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'grizzly-g0771z')
  AND name IN ('expected_service_life', 'annual_maintenance_cost');

UPDATE product_fields
SET verified_date = '2026-12-04',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'grizzly-g0771z')
  AND name = 'street_price';

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://www.grizzly.com/products/g0771z/parts',
    repair_manual_available = 1,
    repair_manual_url = 'https://cdn1.grizzly.com/manuals/g0771z_m.pdf',
    serviceability = 'user-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://support.grizzly.com/hc/en-us/articles/23294713462167-Can-you-repair-my-item'),
    verified_date = '2026-12-04'
WHERE product_id = (SELECT id FROM products WHERE slug = 'grizzly-g0771z');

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
  'Grizzly warrants the house-brand product to the original purchaser for one year from purchase, subject to proof of purchase and the current written terms.',
  'Misuse, abuse, negligence, accidents, repairs, improper wiring, alterations, lack of maintenance, consumable parts, third-party repairs or services, and machinery transport expenses are excluded or not reimbursed; liability is limited to the purchase price.',
  s.id,
  '2026-12-04'
FROM products p
JOIN sources s ON s.url = 'https://support.grizzly.com/hc/en-us/articles/4407181257751-Do-your-items-carry-a-warranty'
WHERE p.slug = 'grizzly-g0771z'
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-04'
WHERE product_id = (SELECT id FROM products WHERE slug = 'grizzly-g0771z')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B07K7SZPBR?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '79');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-04');

COMMIT;
