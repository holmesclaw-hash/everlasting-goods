import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "sawstop-pcs31230-tgp236";
const productUrl = "https://www.sawstop.com/product/professional-cabinet-saw-pcs31230-tgp236";
const manualUrl = "https://www.sawstop.com/wp-content/uploads/2021/10/Owners-Manual_Feb-2024.pdf";
const partsListUrl = "https://www.sawstop.com/wp-content/uploads/2021/10/PCS300_PartsLists_Oct2025.pdf";
const beltProcedureUrl = "https://www.sawstop.com/wp-content/uploads/2025/10/Belts-Replacing-Arbor-Motor-Belts-PCS.pdf";
const motorUrl = "https://www.sawstop.com/product/3hp-1ph-230v-60hz-tefc-motor-pcs31230";
const warrantyUrl = "https://www.sawstop.com/support/warranty-information/";
const ownerThirteenYearUrl = "https://www.reddit.com/r/woodworking/comments/16g7t2n/sawstop_professional_cabinet_saw_review_after_13/";
const ownerNineYearUrl = "https://www.reddit.com/r/woodworking/comments/sabjhm/9_years_with_a_sawstop_3hp_pcs_what_i_have/";
const exactOwnerIssueUrl = "https://www.reddit.com/r/woodworking/comments/mn1onw/knocking_noise_with_sawstop_pcs31230/";
const recallUrl = "https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=PCS31230-TGP236";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the SawStop PCS31230-TGP236 record documents maintainability without overstating repair support", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.last_reviewed_date, "2026-12-07");
  assert.match(product.variant_notes, /PCS31230.*3 HP.*208-240V.*13-amp.*TGP236.*36-inch/i);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    productUrl,
    manualUrl,
    partsListUrl,
    beltProcedureUrl,
    motorUrl,
    warrantyUrl,
    ownerThirteenYearUrl,
    ownerNineYearUrl,
    exactOwnerIssueUrl,
    recallUrl,
    "https://www.amazon.com/dp/B009C7NGTE",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /PCS31230-TGP236.*3 HP.*208-240V.*36-inch.*T-Glide/i);
  assert.match(fields.identity.display_value, /product page.*505 pounds.*manual.*426 pounds.*conflict/i);
  assert.match(fields.parts_availability.display_value, /October 2025.*motor.*contactor.*switch.*arbor.*belts.*bearings.*brake cartridge/i);
  assert.match(fields.parts_availability.display_value, /current storefront.*complete inventory.*not verified/i);
  assert.match(fields.repair_manual.display_value, /owner.*maintenance.*belt-replacement service procedure.*not.*comprehensive.*repair manual/i);
  assert.match(fields.serviceability.display_value, /brake-cartridge.*alignment.*lubrication.*belt replacement.*2 to 4 years/i);
  assert.equal(fields.serviceability.evidence_tier, "T2");
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.street_price.evidence_tier, "T4");
  assert.equal(fields.street_price.display_value, "Not yet verified");

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.serviceability, "user-serviceable");
  assert.equal(product.repairability.parts_url, "https://www.sawstop.com/product-category/parts/pcs");
  assert.equal(product.repairability.repair_manual_url, manualUrl);
  assert.equal(product.repairability.verified_date, "2026-12-07");
  assert.match(product.recommendation_reasoning, /owner evidence.*13-year.*9-year.*reports for 3 HP PCS-family/i);
  assert.match(product.recommendation_reasoning, /exact PCS31230 knocking-noise report/i);
  assert.match(product.recommendation_reasoning, /do not establish.*representative failure rate.*Expected service life.*not yet verified/is);
  assert.match(product.recommendation_reasoning, /SaferProducts query.*empty JSON array.*not safety clearance/i);

  assert.deepEqual(product.warranty, {
    warranty_length: "2 years new; 1 year refurbished.",
    warranty_coverage: "Defects in material or workmanship for the original retail purchaser of a Professional Cabinet Saw purchased from an authorized SawStop distributor.",
    warranty_exclusions: "Misuse, abuse, negligence, accidents, normal wear and tear, unauthorized repair or alteration, lack of maintenance, and use outside the authorized distributor's country are excluded; current SawStop terms apply.",
    source_url: warrantyUrl,
    verified_date: "2026-12-07",
  });

  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B009C7NGTE?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-12-07",
  }]);
});
