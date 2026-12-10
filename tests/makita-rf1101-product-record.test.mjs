import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "makita-rf1101";
const productUrl = "https://www.makitatools.com/products/details/RF1101";
const manualUrl = "https://cdn.makitatools.com/apps/cms/doc/prod/RF1/71c406df-49e6-4f04-8ffa-2fe5cf660011_RF1101_IM.pdf";
const partsUrl = "https://cdn.makitatools.com/apps/cms/doc/prod/RF1/d592ab2b-3110-437b-b4b1-963239e0f331_RF1101_PB.pdf";
const priceListUrl = "https://cdn.makitatools.com/apps/PriceManagement/upload/Nov%202026%20Parts%20Price%20List_2026_11_16_0956AM.xlsx";
const warrantyUrl = "https://www.makitatools.com/service/warranty";
const directRepairUrl = "https://www.makitatools.com/service/directrepair";
const recallCsvUrl = "https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the Makita RF1101 record preserves current package, parts, owner-evidence, warranty, safety, and destination boundaries", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.brand, "Makita");
  assert.equal(product.model, "RF1101");
  assert.equal(product.sku, "RF1101");
  assert.equal(product.category, "routers");
  assert.equal(product.evidence_tier, "T2");
  assert.equal(product.recommendation, "not-yet-verified");
  assert.equal(product.last_reviewed_date, "2026-12-10");
  assert.match(product.variant_notes, /fixed-base package.*RF1101KIT2.*plunge base/i);
  assert.match(product.variant_notes, /conflicting.*Base: Plunge.*not.*package evidence/i);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    productUrl,
    manualUrl,
    partsUrl,
    priceListUrl,
    warrantyUrl,
    directRepairUrl,
    "https://www.sawdustzone.org/forum/discussions/project-related-discussions/52941-shelf-pin-jig/page2",
    "https://sawmillcreek.org/threads/warning-about-routers.274839/page-5",
    recallCsvUrl,
    "https://www.amazon.com/dp/B00004YN3N",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);
  assert.equal(sourceUrls.has("https://mimf.com/phpbb/viewtopic.php?t=2845"), false);
  assert.equal(sourceUrls.has("https://www.lumberjocks.com/threads/makita-router-question-rf1101-varible-speed.42433/"), false);

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /RF1101.*fixed-base.*11-amp.*8,000.*24,000 RPM.*1\/4-inch.*1\/2-inch collets/is);
  assert.match(fields.parts_availability.display_value, /65.*identifiers.*November 2026.*49.*44.*unstarred.*five.*discontinued.*four.*alternatives.*16.*absent/is);
  assert.match(fields.parts_availability.display_value, /not.*live[- ]stock.*checkout/is);
  assert.equal(fields.parts_availability.source_url, priceListUrl);
  assert.equal(fields.parts_availability.verified_date, "2026-12-10");
  assert.equal(fields.parts_availability.reverify_days, 30);
  assert.match(fields.repair_manual.display_value, /operating.*carbon-brush replacement.*not.*component-repair manual/i);
  assert.match(fields.serviceability.display_value, /carbon brushes.*authorized or factory service.*Direct Repair/i);
  assert.match(fields.warranty.display_value, /1-year.*normal wear.*attempted repair.*improper maintenance/i);
  assert.doesNotMatch(fields.warranty.display_value, /30-day/i);
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.expected_service_life.verified_date, "2026-12-10");
  assert.equal(fields.annual_maintenance_cost.verified_date, "2026-12-10");
  assert.equal(fields.street_price.verified_date, "2026-12-10");

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.parts_url, priceListUrl);
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.repair_manual_url, manualUrl);
  assert.equal(product.repairability.serviceability, "user-serviceable");
  assert.equal(product.repairability.verified_date, "2026-12-10");
  assert.match(product.recommendation_reasoning, /six- or seven-year-old.*smooth and accurate.*speed surging.*seven years.*controller/is);
  assert.match(product.recommendation_reasoning, /10,157.*CPSC.*November 25, 2026.*not safety clearance/i);
  assert.match(product.recommendation_reasoning, /service life.*failure rate.*maintenance cost.*repair economics.*not yet verified/is);

  assert.deepEqual(product.warranty, {
    warranty_length: "1-year general-product limited warranty.",
    warranty_coverage: "Defects in workmanship and materials from the date of original purchase; Makita may repair or replace after inspection.",
    warranty_exclusions: "Repairs made or attempted by others, normal wear and tear, abuse, misuse, improper maintenance or operation, and alterations are excluded; current Makita terms apply.",
    source_url: warrantyUrl,
    verified_date: "2026-12-10",
  });

  assert.equal(product.image_url, null);
  assert.equal(product.image_source_url, null);
  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B00004YN3N?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-12-10",
  }]);
});
