import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "bosch-1617evspk";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the Bosch 1617EVSPK record bounds current motor and base parts support without claiming representative lifespan", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.last_reviewed_date, "2026-12-15");
  assert.match(product.variant_notes, /06016176A1.*RA1161.*fixed.*RA1166.*plunge/i);
  assert.doesNotMatch(product.variant_notes, /3601F75710/i);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    "https://www.boschtools.com/us/en/products/1617evspk-0601617577",
    "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/search",
    "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/1617evspk-06016176A1",
    "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/router-1617-evs-06016176A1",
    "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/35024",
    "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/router-ra1161-2610927569",
    "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/20486",
    "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/router-ra1166-2610919881",
    "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/20482",
    "https://www.boschtools.com/us/en/ocsmedia/2610051825_1617_0518.pdf",
    "https://www.boschtools.com/us/en/service/product-warranty",
    "https://www.boschtools.com/us/en/service/service-and-support-programs",
    "https://www.boschtools.com/us/media/service/after_sales_service/service_and_support_programs/mvp_update080724.pdf",
    "https://www.reddit.com/r/woodworking/comments/1iudoea/good_purchase_bosch_router_1617evspk_combo/",
    "https://www.reddit.com/r/woodworking/comments/2tuf2a/bosch_1617evspk_plunge_router_plunging_is_not/",
    "https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv",
    "https://www.amazon.com/dp/B00005RHPD",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);
  for (const url of [
    "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/1617evspk-3601F75710",
    "https://www.garagejournal.com/forum/threads/bosch-1617-router-users-beware.327633/",
    "https://festoolownersgroup.com/threads/bosch-1617evspk-combo-router-kit.69166/",
    "https://slickdeals.net/f/18625288-bosch-2-25-hp-variable-speed-router-combination-kit-1617evspk-149-free-shipping",
  ]) assert.ok(!sourceUrls.has(url), `${slug} retained mismatched source ${url}`);

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /2\.25 HP.*12-amp.*8,000.*25,000 RPM.*RA1161.*RA1166/i);
  assert.match(fields.parts_availability.display_value, /partial.*106.*85 unique.*106.*cart.*91.*positive stock.*15.*zero stock/i);
  assert.equal(fields.parts_availability.evidence_tier, "T2");
  assert.equal(fields.parts_availability.verified_date, "2026-12-15");
  assert.match(fields.parts_availability.raw_value, /linked 1617EVSPK route.*HTTP 404/i);
  assert.match(fields.parts_availability.raw_value, /1617 EVS motor.*36 rows.*31 unique part numbers/is);
  assert.match(fields.parts_availability.raw_value, /RA1161 fixed base.*25 rows.*21 unique part numbers/is);
  assert.match(fields.parts_availability.raw_value, /RA1166 plunge base.*45 rows.*38 unique part numbers/is);
  assert.match(fields.parts_availability.raw_value, /dated catalog snapshot.*not proof.*future supply/is);
  assert.match(fields.repair_manual.display_value, /collet care.*brush inspection.*not an owner-repair manual/i);
  assert.match(fields.serviceability.display_value, /two to six months.*300.*400 hours.*authorized service.*dated.*repair ceilings/i);
  assert.equal(fields.serviceability.evidence_tier, "T2");
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.expected_service_life.verified_date, "2026-12-15");
  assert.equal(fields.annual_maintenance_cost.verified_date, "2026-12-15");
  assert.equal(fields.street_price.verified_date, "2026-12-15");

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.parts_url, "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/search");
  assert.equal(product.repairability.verified_date, "2026-12-15");
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.serviceability, "shop-serviceable");
  assert.equal(product.image_url, null);
  assert.match(product.recommendation_reasoning, /106.*85 unique.*91.*positive stock.*15.*zero stock.*\$123.*\$45.*\$90.*15 years.*over 20 years.*three.*25 years.*stiff plunge.*representative.*remain unverified/is);

  assert.deepEqual(product.warranty, {
    warranty_length: "1-year limited warranty for corded portable power tools.",
    warranty_coverage: "Repair or replacement without charge for defects in material or workmanship for the original purchaser during the one-year period.",
    warranty_exclusions: "Misuse, careless handling, unauthorized repair, accessory items including router bits, prepaid return, and current Bosch terms apply.",
    source_url: "https://www.boschtools.com/us/en/service/product-warranty",
    verified_date: "2026-12-15",
  });

  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B00005RHPD?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-12-15",
  }]);
});
