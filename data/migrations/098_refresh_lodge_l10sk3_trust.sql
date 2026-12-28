PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO sources (url, title, source_type, retrieved_date) VALUES
  ('https://www.lodgecastiron.com/products/round-cast-iron-classic-skillet?variant=51685752242548', 'Lodge 12 Inch Seasoned Cast Iron Skillet official product page', 'manufacturer', '2026-12-28'),
  ('https://www.lodgecastiron.com/products/round-cast-iron-classic-skillet.json', 'Lodge Classic Skillet official product JSON', 'manufacturer', '2026-12-28'),
  ('https://r.jina.ai/http://www.lodgecastiron.com/products/round-cast-iron-classic-skillet?variant=51685752242548', 'Lodge 12 Inch Seasoned Cast Iron Skillet current page readback', 'manufacturer', '2026-12-28'),
  ('https://www.lodgecastiron.com/pages/lodge-promise', 'Lodge Made Right limited lifetime warranty', 'manufacturer', '2026-12-28'),
  ('https://www.lodgecastiron.com/pages/how-to-clean', 'Lodge cast-iron cleaning and rust-recovery guidance', 'manufacturer', '2026-12-28'),
  ('https://www.lodgecastiron.com/pages/how-to-season', 'Lodge cast-iron oven re-seasoning guidance', 'manufacturer', '2026-12-28'),
  ('https://commons.wikimedia.org/wiki/File:Lodge_skillet.jpg', 'Wikimedia Commons Lodge 12-inch skillet image and license record', 'other', '2026-12-28'),
  ('https://www.centurylife.org/in-depth-product-review-lodge-12-inch-cast-iron-skillet-10sk-l10sk3ashh41b', 'CenturyLife Lodge 10SK and L10SK3 12-inch skillet review', 'other', '2026-12-28'),
  ('https://permies.com/t/21138/Lodge-good-skillet-brand', 'Permies Lodge 12-inch skillet owner discussion', 'owner-report', '2026-12-28'),
  ('https://www.reddit.com/r/BuyItForLife/comments/etysnu', 'Blocked direct Reddit route for 12-inch Lodge owner post', 'owner-report', '2026-12-28'),
  ('https://api.pullpush.io/reddit/search/submission/?ids=etysnu&size=1', 'PullPush archive of Reddit 12-inch Lodge owner post', 'owner-report', '2026-12-28'),
  ('https://api.pullpush.io/reddit/search/comment/?link_id=etysnu&size=100', 'PullPush archive of comments for Reddit 12-inch Lodge owner post', 'owner-report', '2026-12-28'),
  ('https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv', 'CPSC downloadable recall listing', 'first-party', '2026-12-28'),
  ('https://www.amazon.com/dp/B00006JSUB', 'Amazon exact standalone Lodge 12-inch skillet destination', 'other', '2026-12-28'),
  ('https://r.jina.ai/http://www.amazon.com/dp/B00006JSUB', 'Current Amazon B00006JSUB Lodge 12-inch skillet text readback', 'other', '2026-12-28')
ON CONFLICT(url) DO UPDATE SET
  title = excluded.title,
  source_type = excluded.source_type,
  retrieved_date = excluded.retrieved_date;

DELETE FROM product_sources
WHERE product_id = (SELECT id FROM products WHERE slug = 'lodge-l10sk3');

INSERT INTO product_sources (product_id, source_id, purpose)
SELECT p.id, s.id, selected.purpose
FROM products p
JOIN (
  SELECT 'https://www.lodgecastiron.com/products/round-cast-iron-classic-skillet?variant=51685752242548' AS url,
         'canonical current product page for the selected 12-inch variant' AS purpose
  UNION ALL SELECT 'https://www.lodgecastiron.com/products/round-cast-iron-classic-skillet.json',
         'current official variant ID, L10SK3 SKU, selected size, and weight data'
  UNION ALL SELECT 'https://r.jina.ai/http://www.lodgecastiron.com/products/round-cast-iron-classic-skillet?variant=51685752242548',
         'current product title, exact dimensions, origin, compatible heat sources, and care summary'
  UNION ALL SELECT 'https://www.lodgecastiron.com/pages/lodge-promise',
         'current warranty coverage, original-owner and authorized-seller limits, exclusions, care conditions, and November 11 2026 update date'
  UNION ALL SELECT 'https://www.lodgecastiron.com/pages/how-to-clean',
         'current wash, dry, oil, rust-recovery, no-soak, and no-dishwasher guidance'
  UNION ALL SELECT 'https://www.lodgecastiron.com/pages/how-to-season',
         'current oven re-seasoning process at 450 to 500 degrees Fahrenheit'
  UNION ALL SELECT 'https://commons.wikimedia.org/wiki/File:Lodge_skillet.jpg',
         'open-license exact named Lodge 12-inch skillet photograph and rights record'
  UNION ALL SELECT 'https://www.centurylife.org/in-depth-product-review-lodge-12-inch-cast-iron-skillet-10sk-l10sk3ashh41b',
         'exact-family independent review documenting handling, heating, surface, seasoning, and hot-handle tradeoffs'
  UNION ALL SELECT 'https://permies.com/t/21138/Lodge-good-skillet-brand',
         'dated owner report covering several years and a Lodge 12-inch skillet among multiple pieces'
  UNION ALL SELECT 'https://www.reddit.com/r/BuyItForLife/comments/etysnu',
         'canonical owner-post route; direct retrieval was blocked and no refreshed claim relies on blocked page content'
  UNION ALL SELECT 'https://api.pullpush.io/reddit/search/submission/?ids=etysnu&size=1',
         'archived 2020 submission title reporting about twelve years of 12-inch Lodge ownership and use for most home-cooked meals'
  UNION ALL SELECT 'https://api.pullpush.io/reddit/search/comment/?link_id=etysnu&size=100',
         'archived submitter comments reporting years of use, surface smoothing, workhorse use, and continued performance'
  UNION ALL SELECT 'https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv',
         'bounded exact-identifier recall-list scan, not safety clearance'
  UNION ALL SELECT 'https://www.amazon.com/dp/B00006JSUB',
         'exact tagged commercial destination identity'
  UNION ALL SELECT 'https://r.jina.ai/http://www.amazon.com/dp/B00006JSUB',
         'current exact-ASIN 12-inch Lodge title readback without republishing merchant price, rating, seller, or availability'
) selected
JOIN sources s ON s.url = selected.url
WHERE p.slug = 'lodge-l10sk3';

UPDATE products
SET model = '12 Inch Seasoned Cast Iron Skillet',
    variant_notes = 'This record is for Lodge SKU L10SK3, the standalone 12-inch seasoned cast-iron skillet selected by variant 51685752242548 and exact ASIN B00006JSUB. The 10.25-inch B00006JSUA variant, the 13.25-inch L12SK3, and packages that add a silicone handle holder or other accessories are separate configurations; their package facts are not transferred.',
    recommendation = 'not-yet-verified',
    recommendation_reasoning = 'Lodge currently documents SKU L10SK3 as a USA-made 12-inch seasoned cast-iron skillet with integrated handles, a renewable seasoning surface, official cleaning and rust-recovery guidance, and a Made Right limited lifetime warranty for the original individual owner under normal household use. The warranty covers specified cracks, warping, shipping damage, and casting defects while excluding or voiding coverage for unauthorized sellers, commercial use, drops, misuse, overheating, rust, pitting, roughness, sticky or flaking seasoning, dishwasher washing, and soaking. One archived owner post reports about 12 years of 12-inch Lodge use for most meals cooked at home, with submitter comments describing continued workhorse use and good performance, but this is not representative current-SKU lifespan evidence. A case-insensitive scan of the current 10,196-row CPSC listing returned no exact L10SK3, B00006JSUB, 12 Inch Seasoned Cast Iron Skillet, or Lodge Cast Iron text match; this bounded result is not safety clearance. Current Amazon text identifies B00006JSUB as a Lodge pre-seasoned 12-inch cast-iron skillet without supporting publication of Amazon price, rating, seller, or availability. Expected service life, representative failure rate, annual maintenance cost, complete repair economics, current street price, and a Buy-It-for-Life or repair-versus-replace recommendation remain unverified.',
    image_alt = 'Lodge 12 Inch Seasoned Cast Iron Skillet viewed from above, showing the seasoned cooking surface, long handle, helper handle, and pour spouts',
    last_reviewed_date = '2026-12-28'
WHERE slug = 'lodge-l10sk3';

UPDATE product_fields
SET raw_value = 'Current official product data identifies selected variant 51685752242548 as SKU L10SK3 and the current page title as 12 Inch Seasoned Cast Iron Skillet. Lodge states that the USA-made pan is seasoned with vegetable oil and compatible with induction and other stovetops, ovens, grills, and campfires. Current dimensions are 18 inches long, 12.56 inches wide, and 2.25 inches high, with a listed weight of 7.69 pounds.',
    display_value = 'L10SK3 12-inch seasoned cast-iron skillet: 18 × 12.56 × 2.25 inches, 7.69 pounds, made in the USA.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://r.jina.ai/http://www.lodgecastiron.com/products/round-cast-iron-classic-skillet?variant=51685752242548'),
    verified_date = '2026-12-28',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'lodge-l10sk3')
  AND name = 'identity';

UPDATE product_fields
SET raw_value = 'The current Made Right warranty, last updated November 11, 2026, covers the original individual purchaser or recipient by gift in the United States for as long as that person owns the product. For seasoned cast iron under normal household use, Lodge lists cracks, warping, shipping damage, and specified casting defects as covered. The warranty is limited to Lodge or authorized-seller purchases and excludes commercial use, accidents, drops, mishandling, misuse, negligence, alterations, overheating, rust, pitting, roughness, sticky or flaking seasoning, odors, and other normal wear. Dishwasher washing, soaking, and microwave use void coverage.',
    display_value = 'Limited lifetime coverage for the original individual owner and authorized-seller purchase covers specified cracks, warping, shipping damage, and casting defects; rust, seasoning condition, commercial use, misuse, dishwasher washing, and soaking are excluded or void coverage.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.lodgecastiron.com/pages/lodge-promise'),
    verified_date = '2026-12-28',
    reverify_days = 90
WHERE product_id = (SELECT id FROM products WHERE slug = 'lodge-l10sk3')
  AND name = 'warranty';

UPDATE product_fields
SET raw_value = 'Lodge publishes current owner guidance for washing with warm soapy water, drying completely, applying a thin oil layer, removing rust, and re-seasoning. Its oven re-seasoning procedure specifies a very thin oil layer, an upside-down pan, 450 to 500 degrees Fahrenheit for one hour, and cooling in the oven. These are maintenance and surface-recovery instructions, not a component-level or structural repair manual.',
    display_value = 'Official cleaning, rust recovery, and 450–500°F oven re-seasoning guidance is available; it is maintenance guidance, not a structural repair manual.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.lodgecastiron.com/pages/how-to-clean'),
    verified_date = '2026-12-28',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'lodge-l10sk3')
  AND name = 'repair_manual';

UPDATE product_fields
SET raw_value = 'The current L10SK3 is a single cast-iron body with integrated long and helper handles. No separately replaceable structural assemblies are documented for the exact skillet. Routine surface wear or rust is addressed through cleaning, oiling, and re-seasoning rather than replacement parts.',
    display_value = 'No replaceable assemblies are documented; routine surface wear or rust is addressed through cleaning, oiling, and re-seasoning.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.lodgecastiron.com/products/round-cast-iron-classic-skillet.json'),
    verified_date = '2026-12-28',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'lodge-l10sk3')
  AND name = 'parts_availability';

UPDATE product_fields
SET raw_value = 'Owners can perform Lodge-documented washing, complete drying, oiling, rust removal, and oven re-seasoning. Structural cracks or warping are not documented as user repairs and instead follow the warranty decision path when current coverage conditions are met.',
    display_value = 'User-serviceable for cleaning, rust removal, and seasoning recovery; structural cracks or warping are not documented user repairs.',
    evidence_tier = 'T2',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.lodgecastiron.com/pages/how-to-clean'),
    verified_date = '2026-12-28',
    reverify_days = 180
WHERE product_id = (SELECT id FROM products WHERE slug = 'lodge-l10sk3')
  AND name = 'serviceability';

UPDATE product_fields
SET verified_date = '2026-12-28'
WHERE product_id = (SELECT id FROM products WHERE slug = 'lodge-l10sk3')
  AND name IN ('expected_service_life', 'street_price', 'annual_maintenance_cost');

UPDATE repairability
SET parts_availability = 'none',
    parts_url = NULL,
    repair_manual_available = 0,
    repair_manual_url = 'https://www.lodgecastiron.com/pages/how-to-clean',
    serviceability = 'user-serviceable',
    source_id = (SELECT id FROM sources WHERE url = 'https://www.lodgecastiron.com/pages/how-to-clean'),
    verified_date = '2026-12-28'
WHERE product_id = (SELECT id FROM products WHERE slug = 'lodge-l10sk3');

INSERT INTO warranties (
  product_id,
  warranty_length,
  warranty_coverage,
  warranty_exclusions,
  source_id,
  verified_date
) VALUES (
  (SELECT id FROM products WHERE slug = 'lodge-l10sk3'),
  'Limited lifetime warranty for the original individual owner',
  'For an original individual purchaser or gift recipient in the United States using seasoned cast iron in normal household cooking, Lodge lists cracks, warping, shipping damage, and specified casting defects as covered conditions for as long as that person owns the product.',
  'Unauthorized-seller purchases may be rejected. Commercial use, accidents, drops, mishandling, misuse, negligence, alteration, overheating, rust, pitting, roughness, sticky or flaking seasoning, odors, dishwasher washing, soaking, microwave use, and other normal wear are excluded or void coverage.',
  (SELECT id FROM sources WHERE url = 'https://www.lodgecastiron.com/pages/lodge-promise'),
  '2026-12-28'
)
ON CONFLICT(product_id) DO UPDATE SET
  warranty_length = excluded.warranty_length,
  warranty_coverage = excluded.warranty_coverage,
  warranty_exclusions = excluded.warranty_exclusions,
  source_id = excluded.source_id,
  verified_date = excluded.verified_date;

UPDATE affiliate_links
SET verified_date = '2026-12-28'
WHERE product_id = (SELECT id FROM products WHERE slug = 'lodge-l10sk3')
  AND program_name = 'Amazon Associates'
  AND url = 'https://www.amazon.com/dp/B00006JSUB?tag=everlastin08f-20'
  AND exact_model = 1;

INSERT OR REPLACE INTO metadata (key, value) VALUES ('evidence_revision', '98');
INSERT OR REPLACE INTO metadata (key, value) VALUES ('last_migrated_date', '2026-12-28');

COMMIT;
