import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "bosch-gkf125cen";
const productUrl = "https://www.boschtools.com/us/en/products/gkf125cen-0601628010";
const manualUrl = "https://ocsmedia.boschtools.com/binary/manualsmedia/o200941v2_2610052572_0918_GKF125CE.pdf";
const stalePartsUrl = "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/gkf125cen-3601F28110";
const partsUrl = "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/motor-gkf125ce-3601F28110";
const partsApiUrl = "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/api/product/explosionDiagram/24475";
const warrantyUrl = "https://www.boschtools.com/us/en/service/product-warranty";
const serviceUrl = "https://www.boschtools.com/us/en/service/service-and-support-programs";
const rateUrl = "https://www.boschtools.com/us/media/service/after_sales_service/service_and_support_programs/mvp_update080724.pdf";
const recallCsvUrl = "https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the Bosch GKF125CEN record preserves current package, parts, repair, owner-evidence, warranty, safety, and destination boundaries", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.brand, "Bosch");
  assert.equal(product.model, "GKF125CEN");
  assert.equal(product.sku, "0601628010");
  assert.equal(product.category, "routers");
  assert.equal(product.evidence_tier, "T2");
  assert.equal(product.recommendation, "not-yet-verified");
  assert.equal(product.last_reviewed_date, "2026-12-11");
  assert.match(product.variant_notes, /standalone.*fixed-base.*GKF125CE motor.*PR101.*base.*1\/4-inch.*wrench/i);
  assert.match(product.variant_notes, /GKF125CEK.*GKF125CEPK.*not transferred/i);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    productUrl,
    manualUrl,
    stalePartsUrl,
    partsUrl,
    partsApiUrl,
    warrantyUrl,
    serviceUrl,
    rateUrl,
    "https://toolup.com/products/bosch-gkf125cen-colt-1-25-hp-max-variable-speed-palm-router-1",
    "https://www.lowes.com/pd/Bosch-Colt-1-25-HP-Max-Variable-Speed-Palm-Router/5000026027",
    recallCsvUrl,
    "https://www.amazon.com/dp/B01AX4A95S",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);
  assert.equal(sourceUrls.has("https://www.reddit.com/r/Tools/comments/gwrtmo/bosch_resale_value/"), false);

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /GKF125CEN.*fixed-base.*7-amp.*1\.25.*16,000.*35,000 RPM.*1\/4-inch/is);
  assert.match(fields.parts_availability.display_value, /42.*rows.*37.*unique.*42.*cart-enabled.*41.*positive.*power cord.*zero/is);
  assert.match(fields.parts_availability.display_value, /dated.*snapshot.*not.*future[- ]supply/is);
  assert.equal(fields.parts_availability.source_url, partsApiUrl);
  assert.equal(fields.parts_availability.verified_date, "2026-12-11");
  assert.equal(fields.parts_availability.reverify_days, 30);
  assert.match(fields.repair_manual.display_value, /operating.*collet care.*brush inspection.*not.*owner-repair manual/i);
  assert.match(fields.serviceability.display_value, /collet care.*brush inspection.*authorized service.*MaxVantagePRO/i);
  assert.match(fields.warranty.display_value, /1-year.*original purchaser.*misuse.*careless.*unauthorized repair.*accessories/i);
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.expected_service_life.verified_date, "2026-12-11");
  assert.equal(fields.annual_maintenance_cost.verified_date, "2026-12-11");
  assert.equal(fields.street_price.verified_date, "2026-12-11");

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.parts_url, partsUrl);
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.repair_manual_url, manualUrl);
  assert.equal(product.repairability.serviceability, "shop-serviceable");
  assert.equal(product.repairability.verified_date, "2026-12-11");
  assert.match(product.recommendation_reasoning, /great after five to six years/i);
  assert.match(product.recommendation_reasoning, /stopped powering on under two years/i);
  assert.match(product.recommendation_reasoning, /two switch replacements in about a year and a half/i);
  assert.match(product.recommendation_reasoning, /10,157.*CPSC.*November 25, 2026.*not safety clearance/i);
  assert.match(product.recommendation_reasoning, /expected service life.*failure rate.*maintenance cost.*street price.*not yet verified/is);

  assert.deepEqual(product.warranty, {
    warranty_length: "1-year limited warranty for corded portable power tools.",
    warranty_coverage: "Repair or replacement without charge for defects in material or workmanship for the original purchaser during the one-year period.",
    warranty_exclusions: "Misuse, careless handling, repair by anyone other than Bosch or an authorized service station, accessory items, and current Bosch terms apply.",
    source_url: warrantyUrl,
    verified_date: "2026-12-11",
  });

  assert.equal(product.image_url, null);
  assert.equal(product.image_source_url, null);
  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B01AX4A95S?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-12-11",
  }]);
});
