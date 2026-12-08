import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "makita-mac210q";
const productUrl = "https://www.makitatools.com/products/details/MAC210Q";
const manualUrl = "https://cdn.makitatools.com/apps/cms/doc/prod/MAC/79423a15-98e1-4185-b52b-d513cfbf30ec_MAC100Q_IM.pdf";
const partsUrl = "https://www.makita.ca/data/upload/parts_breakdown/MAC210Q%20-%20JUN2025.pdf";
const priceListUrl = "https://cdn.makitatools.com/apps/PriceManagement/upload/Oct%202026%20Parts%20Price%20List_2026_10_16_0637AM.xlsx";
const warrantyUrl = "https://www.makitatools.com/service/warranty";
const ownerUrl = "https://www.reddit.com/r/Makita/comments/17deniq/choosing_between_compressors";
const recallUrl = "https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=MAC210Q";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the Makita MAC210Q record preserves current identity, maintainability, owner-evidence, safety, and destination boundaries", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.brand, "Makita");
  assert.equal(product.model, "MAC210Q");
  assert.equal(product.sku, "MAC210Q");
  assert.equal(product.category, "air-compressors");
  assert.equal(product.evidence_tier, "T2");
  assert.equal(product.recommendation, "not-yet-verified");
  assert.equal(product.last_reviewed_date, "2026-12-08");
  assert.match(product.variant_notes, /120V.*1 HP.*2-gallon.*renewed MAC210Q-R/is);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    productUrl,
    manualUrl,
    partsUrl,
    priceListUrl,
    warrantyUrl,
    ownerUrl,
    recallUrl,
    "https://www.amazon.com/dp/B084GYHQFY",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);
  assert.equal(
    sourceUrls.has("https://www.amazon.com/dp/B08GYFBQV1"),
    false,
    "the renewed-product page must not remain attributed as a current owner report",
  );

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /MAC210Q.*120V.*1 HP.*2-gallon.*2 CFM.*90 PSI.*135 PSI.*60 dBA/is);
  assert.match(fields.identity.display_value, /product page.*44 pounds.*manual.*45\.2 pounds.*conflict/is);
  assert.match(fields.parts_availability.display_value, /May 2025.*motor.*reed-valve.*piston ring.*tank.*check valve/is);
  assert.match(fields.parts_availability.display_value, /October 2026.*29.*REG.*not.*live stock/is);
  assert.match(fields.repair_manual.display_value, /operating.*maintenance.*troubleshooting.*not.*component-repair manual/is);
  assert.match(fields.serviceability.display_value, /drain.*each use.*air[- ]filter.*safety[- ]valve.*yearly.*check[- ]valve.*50% duty cycle/is);
  assert.match(fields.serviceability.display_value, /authorized service/is);
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.annual_maintenance_cost.evidence_tier, "T4");
  assert.equal(fields.annual_maintenance_cost.display_value, "Not yet verified");
  assert.equal(fields.street_price.evidence_tier, "T4");
  assert.equal(fields.street_price.display_value, "Not yet verified");
  assert.match(fields.warranty.display_value, /1-year.*original purchase.*normal wear.*unauthorized repair/is);

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.serviceability, "user-serviceable");
  assert.equal(product.repairability.parts_url, priceListUrl);
  assert.equal(product.repairability.repair_manual_url, manualUrl);
  assert.equal(product.repairability.verified_date, "2026-12-08");

  assert.match(product.recommendation_reasoning, /close to 3,500 framing nails.*no ownership duration/is);
  assert.match(product.recommendation_reasoning, /no retrievable qualifying multi-year.*exact-model owner history/is);
  assert.match(product.recommendation_reasoning, /empty JSON array.*not safety clearance/is);
  assert.match(product.recommendation_reasoning, /service life.*failure rate.*maintenance cost.*repair economics.*not yet verified/is);

  assert.deepEqual(product.warranty, {
    warranty_length: "1-year general-product limited warranty.",
    warranty_coverage: "Defects in workmanship and materials from the date of original purchase; Makita may repair or replace after inspection.",
    warranty_exclusions: "Repairs made or attempted by others, normal wear and tear, abuse, misuse, improper maintenance or operation, and alterations are excluded; current Makita terms apply.",
    source_url: warrantyUrl,
    verified_date: "2026-12-08",
  });

  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B084GYHQFY?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-12-08",
  }]);
  assert.equal(product.image_url, null);
});
