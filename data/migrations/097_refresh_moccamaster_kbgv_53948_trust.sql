PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://us.moccamaster.com/products/kbgv', 'Moccamaster KBGV official U.S. product page', 'manufacturer', '2026-12-23'),
  ('https://us.moccamaster.com/collections/kbgv-select-coffee-brewer-parts', 'Moccamaster KBGV Select replacement-parts catalog', 'manufacturer', '2026-12-23'),
  ('https://support.moccamaster.com/hc/en-us/articles/1500009429481-Can-I-get-my-Moccamaster-repaired', 'Moccamaster USA factory repair program', 'manufacturer', '2026-12-23'),
  ('https://support.moccamaster.com/hc/en-us/articles/1500012391061-What-is-the-warranty-on-my-Moccamaster-brewer', 'Moccamaster USA brewer warranty terms', 'manufacturer', '2026-12-23'),
  ('https://support.moccamaster.com/hc/en-us/articles/1500009436262-Moccamaster-Brewer-Instruction-Manual-English', 'Moccamaster brewer instruction manual English', 'manufacturer', '2026-12-23'),
  ('https://support.moccamaster.com/hc/en-us/articles/1500009428621-How-frequently-should-I-descale-and-clean-my-brewer-and-what-should-I-use', 'Moccamaster cleaning and descaling guidance', 'manufacturer', '2026-12-23'),
  ('https://support.moccamaster.com/hc/en-us/articles/1500012290522-How-can-I-tell-if-my-brewer-is-a-KBGV-Select', 'Moccamaster KBGV Select identification guidance', 'manufacturer', '2026-12-23'),
  ('https://support.moccamaster.com/hc/en-us/articles/1500009425282-Why-does-my-Moccamaster-have-removable-parts', 'Moccamaster removable-parts guidance', 'manufacturer', '2026-12-23'),
  ('https://commons.wikimedia.org/wiki/File:Technivorm_Moccamaster_K741.64B.jpg', 'Wikimedia Commons 15-year-old Technivorm Moccamaster K741.64B owner photograph', 'owner-report', '2026-12-23'),
  ('https://bestreviews.com/kitchen/coffee-accessories/technivorm-moccamaster--53923-kbgv-select-coffee-maker-juniper', 'BestReviews KBGV Select testing report', 'other', '2026-12-23'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC downloadable recall listing', 'first-party', '2026-12-23'),
  ('https://www.amazon.com/dp/B093DXS54M', 'Amazon exact Moccamaster 53948 KBGV Select destination', 'other', '2026-12-23'),
  ('https://r.jina.ai/http://www.amazon.com/dp/B093DXS54M', 'Current Amazon B093DXS54M Moccamaster text readback', 'other', '2026-12-23')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'moccamaster-kbgv-select-53948');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://us.moccamaster.com/products/kbgv' AS url,
         'current KBGV family identity, exact 53948 Matte Black variant, capacity, selector, shutoff, construction, and manufacturer support claims' AS purpose
  UNION ALL SELECT 'https://us.moccamaster.com/collections/kbgv-select-coffee-brewer-parts',
         'current exact-family catalog with ten external and service-item entries plus internally exposed inventory values'
  UNION ALL SELECT 'https://support.moccamaster.com/hc/en-us/articles/1500009429481-Can-I-get-my-Moccamaster-repaired',
         'current eligible-product warranty and $99 flat-rate factory repair routes, included shipping, and repaired-product warranty'
  UNION ALL SELECT 'https://support.moccamaster.com/hc/en-us/articles/1500012391061-What-is-the-warranty-on-my-Moccamaster-brewer',
         'current five-year new-brewer warranty, proof-of-purchase requirement, exclusions, and unauthorized-service boundary'
  UNION ALL SELECT 'https://support.moccamaster.com/hc/en-us/articles/1500009436262-Moccamaster-Brewer-Instruction-Manual-English',
         'current official operating-instruction article; no component-level repair manual was verified'
  UNION ALL SELECT 'https://support.moccamaster.com/hc/en-us/articles/1500009428621-How-frequently-should-I-descale-and-clean-my-brewer-and-what-should-I-use',
         'current 100-cycle descaling and cleaning guidance'
  UNION ALL SELECT 'https://support.moccamaster.com/hc/en-us/articles/1500012290522-How-can-I-tell-if-my-brewer-is-a-KBGV-Select',
         'current half-carafe and full-carafe selector identification boundary'
  UNION ALL SELECT 'https://support.moccamaster.com/hc/en-us/articles/1500009425282-Why-does-my-Moccamaster-have-removable-parts',
         'manufacturer explanation that removable components can be cleaned or replaced individually and that many current and older models retain parts support'
  UNION ALL SELECT 'https://commons.wikimedia.org/wiki/File:Technivorm_Moccamaster_K741.64B.jpg',
         'bounded 15-year historical K741.64B owner evidence with a replaced water container; different-model boundary'
  UNION ALL SELECT 'https://bestreviews.com/kitchen/coffee-accessories/technivorm-moccamaster--53923-kbgv-select-coffee-maker-juniper',
         'bounded independent testing of the separate 53923 color variant for usability and construction tradeoffs, not lifespan'
  UNION ALL SELECT 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv',
         'bounded exact-identifier recall-list scan, not safety clearance'
  UNION ALL SELECT 'https://www.amazon.com/dp/B093DXS54M',
         'exact tagged commercial destination identity'
  UNION ALL SELECT 'https://r.jina.ai/http://www.amazon.com/dp/B093DXS54M',
         'current exact-ASIN 53948 Matte Black title readback without republishing merchant price, rating, seller, or availability'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'moccamaster-kbgv-select-53948';

UPDATE products
SET variant_notes = 'This exact commercial record is for United States model 53948, the Matte Black 40-ounce glass-carafe KBGV configuration with a half- or full-carafe selector and 100-minute automatic shutoff. Moccamaster currently titles the family KBGV Coffee Maker, while its support and parts pages retain the KBGV Select name. The photographed 15-year-old K741.64B is historical owner evidence, not the same model, and its service duration is not transferred to current model 53948.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'The current KBGV Select parts collection exposes 10 catalog entries for removable or service items. Eight carry positive internal inventory values and two carry negative values; those internal fields do not prove checkout, every internal component, continued supply, or future availability. Moccamaster currently offers eligible brewers a $99 factory repair service including parts, labor, and inbound and outbound shipping, with a one-year warranty on Moccamaster USA repairs. The new-brewer warranty lasts five years from the original purchase date and requires proof of purchase, while carafes and replaceable parts are excluded and unauthorized service may void coverage. The exact historical K741.64B photo documents one 15-year-old machine with a replaced water container, but it is not current-model lifespan evidence. A case-insensitive scan of the current 10,196-row CPSC listing returned no exact 53948, B093DXS54M, KBGV Select, or Moccamaster text match; this bounded result is not safety clearance. Current Amazon text identifies B093DXS54M as the Matte Black 53948 KBGV Select, so the exact destination is verified on December 23, 2026 without publishing Amazon price, rating, seller, or availability. Exact-53948 expected service life, representative failure rate, annual maintenance cost, complete repair economics beyond the eligible flat-rate service, current street price, and a Buy-It-for-Life or repair-versus-replace recommendation remain unverified.',
    last_reviewed_date = '2026-12-23'
WHERE slug = 'moccamaster-kbgv-select-53948';

UPDATE product_fields
SET raw_value = 'Moccamaster currently titles the family KBGV Coffee Maker. Exact United States variant 53948 is Matte Black with a 1.25-liter or 40-ounce glass carafe, half-carafe and full-carafe selector, automatic drip-stop brew basket, and 100-minute automatic shutoff. Current support states that the selector identifies a KBGV Select even when SELECT is not printed on the brewer.',
    display_value = 'Exact U.S. model 53948: Matte Black KBGV Select/KBGV Coffee Maker, 40-ounce glass carafe, half/full selector, and 100-minute auto-off.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://us.moccamaster.com/products/kbgv'),
    verified_date = '2026-12-23',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'moccamaster-kbgv-select-53948')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The current KBGV Select collection exposes 10 catalog entries: brew-basket lid, automatic-drip-stop brew basket, reservoir lid, nine-hole outlet arm, brew-basket bracket, 1.25-liter glass carafe, carafe lid, scoop, rubber-feet kit, and automatic-drip-stop repair kit. Eight entries carry positive internal inventory values and two carry negative values. Moccamaster separately says removable parts let individual components be cleaned or replaced and that replacement parts are available for many current and older models. The collection and internal values do not prove checkout, every internal component, compatibility across every revision, continued supply, or future availability.',
    display_value = 'Partial: 10 current catalog entries; 8 expose positive internal inventory values and 2 negative values. Checkout, every internal component, revision coverage, and future supply remain unverified.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://us.moccamaster.com/collections/kbgv-select-coffee-brewer-parts'),
    verified_date = '2026-12-23',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'moccamaster-kbgv-select-53948')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'Moccamaster publishes a current English instruction article and a KBGV Select four-step quick-brew guide covering setup and brewing. No component-level repair instructions were verified in the current official materials. Cleaning guidance separately directs descaling every 100 brew cycles, or more often with hard water.',
    display_value = 'Current instruction and quick-brew guidance covers setup, brewing, and 100-cycle descaling; it is not a component-level repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://support.moccamaster.com/hc/en-us/articles/1500009436262-Moccamaster-Brewer-Instruction-Manual-English'),
    verified_date = '2026-12-23',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'moccamaster-kbgv-select-53948')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'Owners can clean, descale, and replace cataloged removable components. For eligible internal faults, Moccamaster USA currently offers a $99 flat-rate factory repair service including parts, labor, and inbound and outbound shipping. Moccamaster USA repairs carry a one-year warranty. Eligibility and price can change, and unauthorized repair may void the new-brewer warranty.',
    display_value = 'Removable components are owner-replaceable; eligible internal work follows a current $99 factory service including shipping and a one-year repair warranty.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://support.moccamaster.com/hc/en-us/articles/1500009429481-Can-I-get-my-Moccamaster-repaired'),
    verified_date = '2026-12-23',
    reverify_days = 30
WHERE product_id = (SELECT id FROM products WHERE slug = 'moccamaster-kbgv-select-53948')
  AND name = 'serviceability';

UPDATE product_fields
SET raw_value = 'New Moccamaster brewers carry five years of coverage from the original purchase date for manufacturing defects in materials and workmanship. Proof of purchase is required. Carafes and replaceable parts are excluded, along with misuse, negligent handling, failure to descale or maintain, failure to follow instructions, modification, alteration, and repairs by anyone other than Moccamaster USA or an authorized service center. Unauthorized service may void coverage.',
    display_value = 'Five years from the original purchase date with proof of purchase; carafes, replaceable parts, misuse, neglected maintenance, modification, and unauthorized repair are excluded or may void coverage.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://support.moccamaster.com/hc/en-us/articles/1500012391061-What-is-the-warranty-on-my-Moccamaster-brewer'),
    verified_date = '2026-12-23',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'moccamaster-kbgv-select-53948')
  AND name = 'warranty';

UPDATE product_fields
SET verified_date = '2026-12-23'
WHERE product_id = (SELECT id FROM products WHERE slug = 'moccamaster-kbgv-select-53948')
  AND name IN ('expected_service_life', 'street_price', 'annual_maintenance_cost');

UPDATE repairability
SET parts_availability = 'partial',
    parts_url = 'https://us.moccamaster.com/collections/kbgv-select-coffee-brewer-parts',
    repair_manual_available = 0,
    repair_manual_url = 'https://support.moccamaster.com/hc/en-us/articles/1500009436262-Moccamaster-Brewer-Instruction-Manual-English',
    serviceability = 'shop-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://support.moccamaster.com/hc/en-us/articles/1500009429481-Can-I-get-my-Moccamaster-repaired'),
    verified_date = '2026-12-23'
WHERE product_id = (SELECT id FROM products WHERE slug = 'moccamaster-kbgv-select-53948');

INSERT INTO warranties (
  product_id,
  warranty_length,
  warranty_coverage,
  warranty_exclusions,
  source_id,
  verified_date
) VALUES (
  (SELECT id FROM products WHERE slug = 'moccamaster-kbgv-select-53948'),
  '5 years limited warranty',
  'New Moccamaster brewers are covered for manufacturing defects in materials and workmanship for five years from the original purchase date. Proof of purchase is required, and a qualifying brewer may be repaired or replaced at no charge.',
  'Carafes and replaceable parts, misuse or negligent handling, failure to descale or maintain, failure to follow instructions, modification or alteration, and repairs outside Moccamaster USA or an authorized service center are excluded or may void coverage.',
  (SELECT id FROM sources WHERE url = 'https://support.moccamaster.com/hc/en-us/articles/1500012391061-What-is-the-warranty-on-my-Moccamaster-brewer'),
  '2026-12-23'
)
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-23'
WHERE product_id = (SELECT id FROM products WHERE slug = 'moccamaster-kbgv-select-53948')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B093DXS54M?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '97');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-23');

COMMIT;
