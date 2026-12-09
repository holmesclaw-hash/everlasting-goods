import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "dewalt-dcd800d1e1";
const productUrl = "https://www.dewalt.com/en-us/product/dcd800d1e1/20v-max-xr-brushless-cordless-12-drilldriver-kit";
const toolProductUrl = "https://www.dewalt.com/en-us/product/dcd800b/20v-max-xr-12-brushless-cordless-drilldriver-tool-only";
const serviceNetUrl = "https://www.toolservicenet.com/en/p/DCD800B";
const manualUrl = "https://assets.dewalt.com/GLOBALBOM/QU/DCD800B/1/Instruction_Manual/EN/NA229093_DCD800_DCD805_T1_NA.pdf";
const diagramUrl = "https://assets.dewalt.com/GLOBALBOM/QU/DCD800B/1/Exploded_Diagram/EN/DCD800.gif";
const warrantyUrl = "https://www.dewalt.com/en-us/support/warranty";
const recallCsvUrl = "https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the DEWALT DCD800D1E1 record separates the exact kit from a misleading retailer title", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.last_reviewed_date, "2026-12-09");
  assert.match(product.variant_notes, /DCD800.*DCBP034.*DCB203.*DCB112.*bag.*belt hook/i);
  assert.match(product.variant_notes, /does not include an impact driver/i);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    productUrl,
    toolProductUrl,
    serviceNetUrl,
    manualUrl,
    diagramUrl,
    warrantyUrl,
    recallCsvUrl,
    "https://www.reddit.com/r/Dewalt/comments/1lbj28z/how_many_other_people_are_rocking_the_dcd800",
    "https://www.reddit.com/r/Dewalt/comments/1gtj46k/ntd_i_finally_got_a_dcd800",
    "https://www.reddit.com/r/Dewalt/comments/1kp2tha/my_brand_new_drill_and_driver",
    "https://www.reddit.com/r/Dewalt/comments/1cfmgcn/dcd800",
    "https://www.reddit.com/r/Dewalt/comments/1i0ti8r/will_the_dcd800_drill_be_upgraded_like_the_1007",
    "https://www.amazon.com/dp/B00EOOZT5E",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /DCD800D1E1.*two batteries.*DCB112 charger.*0-650.*0-2,000 RPM.*no impact driver/i);
  assert.match(fields.parts_availability.display_value, /26 entries.*25 purchasable.*motor-and-switch.*transmission.*chuck.*six purchasable rows.*zero/i);
  assert.match(fields.repair_manual.display_value, /operating and maintenance manual.*not.*repair manual/i);
  assert.match(fields.serviceability.display_value, /weekly.*air-vent cleaning.*repairs.*factory or authorized service/i);
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.expected_service_life.verified_date, "2026-12-09");
  assert.equal(fields.annual_maintenance_cost.verified_date, "2026-12-09");
  assert.equal(fields.street_price.verified_date, "2026-12-09");
  assert.equal(fields.parts_availability.verified_date, "2026-12-09");
  assert.equal(fields.parts_availability.reverify_days, 30);

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.parts_url, serviceNetUrl);
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.repair_manual_url, manualUrl);
  assert.equal(product.repairability.serviceability, "shop-serviceable");
  assert.match(product.recommendation_reasoning, /three years.*couple of years.*daily cabinet and millwork.*chuck.*representative.*unverified/i);
  assert.match(product.recommendation_reasoning, /10,157.*CPSC.*November 25, 2026.*not safety clearance/i);

  assert.deepEqual(product.warranty, {
    warranty_length: "3-year limited warranty; 1-year free service; 90-day money-back guarantee.",
    warranty_coverage: "Faulty materials or workmanship for the original end-user purchaser; the first-year service contract covers maintenance and worn parts caused by normal use.",
    warranty_exclusions: "Normal wear, tool abuse, accessories, unauthorized repair damage, and unauthorized-seller limitations apply; proof of purchase may be required.",
    source_url: warrantyUrl,
    verified_date: "2026-12-09",
  });

  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B00EOOZT5E?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-12-09",
  }]);
});
