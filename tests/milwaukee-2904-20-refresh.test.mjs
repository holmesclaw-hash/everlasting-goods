import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "milwaukee-2904-20";
const manualUrl = "https://documents.milwaukeetool.com/58-14-9998d1.pdf";
const partsUrl = "https://documents.milwaukeetool.com/54-24-2990R.pdf";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the Milwaukee 2904-20 record publishes current package, service-parts, owner, warranty, and commerce boundaries", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.last_reviewed_date, "2026-12-14");
  assert.match(product.variant_notes, /2904-20.*tool-only.*1,400 in-lbs.*2,100 RPM.*6\.9.*AutoStop.*side handle.*belt clip.*battery.*charger/i);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    "https://www.milwaukeetool.com/products/details/m18-fuel-1-2-hammer-drill-driver-cordless-power-tool/2904-20",
    manualUrl,
    partsUrl,
    "https://www.milwaukeetool.com/support/registration-and-warranty",
    "https://www.reddit.com/r/MilwaukeeTool/comments/1sa31uk/warranty_disappointment_saga/",
    "https://www.reddit.com/r/MilwaukeeTool/comments/1su3pj4/milwaukee_5_year_warranty_is_not_a_joke/",
    "https://www.reddit.com/r/MilwaukeeTool/comments/1kac41w/a_positive_post_about_the_warranty_process/",
    "https://www.reddit.com/r/MilwaukeeTool/comments/1pi26ft/any_long_term_users_of_the_gen_4_m18_fuel_drills/",
    "https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv",
    "https://www.amazon.com/dp/B0BB854SJ8",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /2904-20.*M18 FUEL.*1\/2-inch hammer drill\/driver.*1,400 in-lbs.*2,100 RPM.*6\.9.*AutoStop/i);
  assert.match(fields.parts_availability.display_value, /partial.*May 2025.*30 main figure.*21.*part number.*nine.*without.*chuck.*live orderability.*not verified/i);
  assert.match(fields.repair_manual.display_value, /operator manual.*AutoStop.*cleaning.*inspection.*not.*owner-repair manual/i);
  assert.match(fields.serviceability.display_value, /cleaning.*battery contacts.*six months to one year.*internal repairs.*service facility.*Lightning Max Repair.*no public model-specific ceiling/i);
  assert.equal(fields.serviceability.evidence_tier, "T2");
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.street_price.display_value, "Not yet verified");
  assert.equal(fields.street_price.verified_date, "2026-12-14");

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.parts_url, partsUrl);
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.repair_manual_url, manualUrl);
  assert.equal(product.repairability.serviceability, "shop-serviceable");
  assert.match(product.recommendation_reasoning, /three years.*daily use.*chuck slippage.*mode collar/i);
  assert.match(product.recommendation_reasoning, /bought in 2022.*failing in 2025.*replaced.*April 2026/i);
  assert.match(product.recommendation_reasoning, /November 2025.*one hole.*unresolved.*six months.*factory-repair/i);
  assert.match(product.recommendation_reasoning, /10,157-row.*not safety clearance.*expected service life.*not yet verified/i);
  assert.match(product.expected_service_life_basis, /not yet verified.*three-year daily-use.*2022.*2025.*six-month.*representative sampling/i);

  assert.deepEqual(product.warranty, {
    warranty_length: "5-year limited power-tool warranty.",
    warranty_coverage: "For the original purchaser, Milwaukee may repair or replace power-tool parts it determines defective in material or workmanship during the five-year period, subject to current terms and exceptions.",
    warranty_exclusions: "Unauthorized repair attempts, misuse, alterations, abuse, normal wear, lack of maintenance, and accidents are excluded; chucks are specifically listed as normal-wear parts.",
    source_url: "https://www.milwaukeetool.com/support/registration-and-warranty",
    verified_date: "2026-12-14",
  });

  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B0BB854SJ8?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-12-14",
  }]);
});
