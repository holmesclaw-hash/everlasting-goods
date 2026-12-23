import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "moccamaster-kbgv-select-53948";
const productUrl = "https://us.moccamaster.com/products/kbgv";
const manualUrl = "https://support.moccamaster.com/hc/en-us/articles/1500009436262-Moccamaster-Brewer-Instruction-Manual-English";
const partsUrl = "https://us.moccamaster.com/collections/kbgv-select-coffee-brewer-parts";
const repairUrl = "https://support.moccamaster.com/hc/en-us/articles/1500009429481-Can-I-get-my-Moccamaster-repaired";
const warrantyUrl = "https://support.moccamaster.com/hc/en-us/articles/1500012391061-What-is-the-warranty-on-my-Moccamaster-brewer";
const cleaningUrl = "https://support.moccamaster.com/hc/en-us/articles/1500009428621-How-frequently-should-I-descale-and-clean-my-brewer-and-what-should-I-use";
const identificationUrl = "https://support.moccamaster.com/hc/en-us/articles/1500012290522-How-can-I-tell-if-my-brewer-is-a-KBGV-Select";
const removablePartsUrl = "https://support.moccamaster.com/hc/en-us/articles/1500009425282-Why-does-my-Moccamaster-have-removable-parts";
const historicalOwnerUrl = "https://commons.wikimedia.org/wiki/File:Technivorm_Moccamaster_K741.64B.jpg";
const recallUrl = "https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv";
const amazonReadbackUrl = "https://r.jina.ai/http://www.amazon.com/dp/B093DXS54M";

async function record() {
  const generated = JSON.parse(await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"));
  return generated.products.find((product) => product.slug === slug);
}

test("the Moccamaster KBGV Select 53948 record preserves current-model, repair, and lifespan boundaries", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.brand, "Moccamaster");
  assert.equal(product.model, "KBGV Select");
  assert.equal(product.sku, "53948");
  assert.equal(product.category, "drip-coffee-makers");
  assert.equal(product.category_group, "kitchen");
  assert.equal(product.evidence_tier, "T2");
  assert.equal(product.recommendation, "not-yet-verified");
  assert.equal(product.last_reviewed_date, "2026-12-23");
  assert.match(product.variant_notes, /53948.*Matte Black.*40-ounce.*glass-carafe.*KBGV.*half.*full/is);
  assert.match(product.variant_notes, /K741\.64B.*historical.*not.*same model/is);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    productUrl,
    manualUrl,
    partsUrl,
    repairUrl,
    warrantyUrl,
    cleaningUrl,
    identificationUrl,
    removablePartsUrl,
    historicalOwnerUrl,
    recallUrl,
    amazonReadbackUrl,
  ]) assert.ok(sourceUrls.has(url), `missing source ${url}`);

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /53948.*Matte Black.*KBGV.*40-ounce.*glass[- ]carafe.*half.*full.*100-minute/is);
  assert.match(fields.parts_availability.display_value, /Partial.*10.*catalog.*8.*positive.*2.*negative.*checkout.*every internal component.*future supply.*unverified/is);
  assert.match(fields.repair_manual.display_value, /instruction.*quick-brew.*not.*component-level repair manual/is);
  assert.match(fields.serviceability.display_value, /removable.*replace.*\$99.*factory.*one-year/is);
  assert.match(fields.warranty.display_value, /five years.*original purchase date.*proof of purchase.*carafes.*replaceable parts.*unauthorized repair/is);
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.street_price.evidence_tier, "T4");
  assert.equal(fields.street_price.display_value, "Not yet verified");
  assert.equal(fields.annual_maintenance_cost.evidence_tier, "T4");
  assert.equal(fields.annual_maintenance_cost.display_value, "Not yet verified");
  assert.match(product.recommendation_reasoning, /10.*catalog.*\$99.*factory repair.*five years.*K741\.64B.*15-year.*10,196-row CPSC.*B093DXS54M.*expected service life.*remain unverified/is);

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.parts_url, partsUrl);
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.repair_manual_url, manualUrl);
  assert.equal(product.repairability.serviceability, "shop-serviceable");
  assert.equal(product.repairability.verified_date, "2026-12-23");

  assert.equal(product.warranty.warranty_length, "5 years limited warranty");
  assert.equal(product.warranty.verified_date, "2026-12-23");

  assert.equal(product.expected_service_life_years, null);
  assert.equal(product.street_price_cents, null);
  assert.equal(product.annual_maintenance_cost_cents, null);
  assert.equal(product.image_url, null);
  assert.equal(product.image_source_url, null);
  assert.equal(product.image_license_basis, null);
  assert.equal(product.image_license_url, null);
  assert.equal(product.image_attribution, null);
  assert.equal(product.image_alt, null);

  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B093DXS54M?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-12-23",
  }]);
});

test("the restored Moccamaster guide links to the structured repairability record", async () => {
  const page = await readFile(new URL("../src/app/articles/[slug]/page.tsx", import.meta.url), "utf8");
  assert.match(page, /\[MOCCAMASTER_GUIDE_SLUG\]:\s*\{[\s\S]*?databaseSlug:\s*"moccamaster-kbgv-select-53948"/);
});
