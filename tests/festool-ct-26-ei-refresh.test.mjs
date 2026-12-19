import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "festool-ct-26-ei-hepa";
const productUrl = "https://www.festoolusa.com/products/dust-extractors/workshop-dust-extractors/577871---ct-26-ei-hepa-us";
const manualUrl = "https://www.festoolusa.com/product-downloads/file?path=94abd537-e2d9-11ef-8a5c-005056b3ad01.pdf";
const partsUrl = "https://www.festoolusa.com/service/repair-service/spare-parts";
const warrantyUrl = "https://www.festoolusa.com/service/warranty-all-inclusive/service-terms-and-conditions";
const launchUrl = "https://www.festoolusa.com/-/media/tts/fcp/festool-usa/downloads/press-releases/festool_2025_springlaunch_press-release.pdf";
const familyOwnerUrl = "https://www.reddit.com/r/Carpentry/comments/1knreo4/do_i_need_to_get_a_festool_vacuum/";
const familyOwnerRetrievalUrl = "https://api.pullpush.io/reddit/search/comment/?link_id=1knreo4&size=100";
const exactOwnerUrl = "https://www.reddit.com/r/Festool_Public/comments/1nlpbvq/ct26_ei_wont_power_on/";
const exactOwnerRetrievalUrl = "https://api.pullpush.io/reddit/search/submission/?ids=1nlpbvq";
const recallUrl = "https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the Festool CT 26 EI HEPA record preserves current identity, service, warranty, and owner-evidence boundaries", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.brand, "Festool");
  assert.equal(product.model, "CT 26 EI HEPA");
  assert.equal(product.sku, "577871");
  assert.equal(product.category, "dust-extractors");
  assert.equal(product.evidence_tier, "T2");
  assert.equal(product.recommendation, "not-yet-verified");
  assert.equal(product.last_reviewed_date, "2026-12-19");
  assert.match(product.variant_notes, /577871.*United States.*CT 26 EI HEPA.*not.*CT 26 E.*CT 26 E AC/i);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    productUrl,
    manualUrl,
    partsUrl,
    warrantyUrl,
    launchUrl,
    familyOwnerUrl,
    familyOwnerRetrievalUrl,
    exactOwnerUrl,
    exactOwnerRetrievalUrl,
    recallUrl,
    "https://www.amazon.com/dp/B0DYK9VDC1",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /577871.*CT 26 EI HEPA.*120 VAC.*26-liter.*138 CFM/i);
  assert.match(fields.identity.display_value, /product page.*30\.64.*25.*14.*22.*manual.*32\.2.*23-1\/8.*14-5\/8.*21-1\/4.*conflict/i);
  assert.match(fields.parts_availability.display_value, /partial.*online spare-parts catalog.*T-Nr.*exact 577871.*not independently verified/i);
  assert.doesNotMatch(fields.parts_availability.display_value, /10 years/i);
  assert.match(fields.repair_manual.display_value, /July 30, 2024.*operating and maintenance.*not.*repair manual/i);
  assert.match(fields.serviceability.display_value, /filter bag.*main filter.*fill-level sensors.*authorized service.*unauthorized repair/i);
  assert.equal(fields.serviceability.evidence_tier, "T2");
  assert.match(fields.warranty.display_value, /3-year.*authorized U\.S\. dealer.*proof of purchase.*no 30-day registration/i);
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.street_price.display_value, "Not yet verified");
  assert.equal(fields.street_price.verified_date, "2026-12-19");

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.parts_url, partsUrl);
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.repair_manual_url, manualUrl);
  assert.equal(product.repairability.serviceability, "shop-serviceable");
  assert.match(product.recommendation_reasoning, /March 26, 2025.*CT-26-family.*eight years.*CT26 EI.*six run-time hours.*no retrieved completed repair outcome/i);
  assert.match(product.recommendation_reasoning, /10,178-row CPSC.*no exact.*577871.*unrelated.*TS 55 REQ.*not safety clearance/i);
  assert.match(product.recommendation_reasoning, /Amazon.*B0DYK9VDC1.*exact.*December 19, 2026.*no.*price.*rating.*availability/i);
  assert.match(product.recommendation_reasoning, /expected service life.*representative failure rate.*remain unverified/i);
  assert.equal(product.image_url, null);
  assert.equal(product.image_source_url, null);

  assert.deepEqual(product.warranty, {
    warranty_length: "3 years from original retail purchase.",
    warranty_coverage: "New Festool power tools bought from authorized United States dealers are covered for defects in materials and workmanship, subject to the current terms and proof of purchase.",
    warranty_exclusions: "The current terms exclude unauthorized repairs outside documented routine maintenance, non-Festool or modified parts, misuse, abnormal wear, normal maintenance, non-rated power, non-Festool accessories, and high-volume industrial use; they do not state a 30-day registration requirement.",
    source_url: warrantyUrl,
    verified_date: "2026-12-19",
  });

  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B0DYK9VDC1?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-12-19",
  }]);
});
