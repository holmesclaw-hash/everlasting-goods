import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "dewalt-dcw600b";
const productUrl = "https://www.dewalt.com/en-us/product/dcw600b/20v-max-xr-brushless-cordless-compact-router-tool-only";
const partsUrl = "https://www.toolservicenet.com/en/Dewalt/WOODWORKING/ROUTERS/p/DCW600B-CA_1";
const manualUrl = "https://assets.dewalt.com/GLOBALBOM/QU/DCW600B/1/Instruction_Manual/EN/NA115327_DCW600_JUL22.pdf";
const diagramUrl = "https://assets.dewalt.com/GLOBALBOM/QU/DCW600B/1/Exploded_Diagram/EN/EA025823.gif";
const ownerUrl = "https://yo.asmbly.org/t/compact-router-broken-replacement/15448";
const amazonUrl = "https://www.amazon.com/dp/B07KSRTDML";
const amazonReadbackUrl = "https://r.jina.ai/http://www.amazon.com/dp/B07KSRTDML";
const warrantyUrl = "https://www.dewalt.com/support/warranty";
const recallUrl = "https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the DEWALT DCW600B record preserves current package, parts, warranty, owner, recall, and commerce boundaries", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.last_reviewed_date, "2026-12-22");

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [productUrl, partsUrl, manualUrl, diagramUrl, ownerUrl, amazonUrl, amazonReadbackUrl, warrantyUrl, recallUrl]) {
    assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);
  }

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /DCW600B.*20V MAX.*XR.*brushless.*tool only.*fixed base.*wrench.*16,000.*25,500 RPM/i);
  assert.match(fields.parts_availability.display_value, /Partial.*46.*45 purchasable.*37.*positive stock levels.*9.*zero.*inStock status.*checkout.*unverified/is);
  assert.equal(fields.parts_availability.verified_date, "2026-12-22");
  assert.equal(fields.parts_availability.source_url, partsUrl);
  assert.match(fields.repair_manual.display_value, /operating.*maintenance.*weekly vent cleaning.*dry.?cloth.*waxing.*not.*component-level repair manual/is);
  assert.equal(fields.repair_manual.source_url, manualUrl);
  assert.match(fields.serviceability.display_value, /owner.*bit.*collet.*base.*cleaning.*waxing.*internal.*authorized service/is);
  assert.equal(fields.serviceability.evidence_tier, "T2");
  assert.match(fields.warranty.display_value, /3-year.*original end-user.*authorized.?seller.*proof.?of.?purchase.*normal.?wear.*tool.?abuse/i);
  assert.equal(fields.warranty.source_url, warrantyUrl);
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.street_price.display_value, "Not yet verified");
  assert.equal(fields.street_price.verified_date, "2026-12-22");

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.parts_url, partsUrl);
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.repair_manual_url, manualUrl);
  assert.equal(product.repairability.serviceability, "shop-serviceable");
  assert.equal(product.repairability.verified_date, "2026-12-22");

  assert.match(product.recommendation_reasoning, /Type 1.*46.*37.*positive.*(?:9|nine).*zero.*45.*purchasable.*shared-shop.*more than five years.*(?:seized spindle|spindle seized)/is);
  assert.match(product.recommendation_reasoning, /10,196-row CPSC.*no exact.*DCW600B.*not safety clearance/i);
  assert.match(product.recommendation_reasoning, /Amazon.*B07KSRTDML.*DCW600B.*without.*price.*rating.*seller.*availability/i);
  assert.match(product.recommendation_reasoning, /representative.*service life.*repair economics.*remain unverified/i);
  assert.deepEqual(product.warranty, {
    warranty_length: "3-year limited warranty; 1 year free service; 90-day satisfaction guarantee",
    warranty_coverage: "For products stating this package, DEWALT covers the original end-user purchaser for defects in materials or workmanship for three years and provides one year of free service, subject to the current terms and proof of purchase.",
    warranty_exclusions: "Normal wear, tool abuse, accessories, damage after repairs made or attempted by others, and purchases from unauthorized sellers may be excluded; proof of purchase may be required.",
    source_url: warrantyUrl,
    verified_date: "2026-12-22",
  });

  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B07KSRTDML?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-12-22",
  }]);
});
