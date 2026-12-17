import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "sawstop-cns175-tgp236";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the SawStop CNS175-TGP236 record exposes the current warranty conflict and bounded owner evidence", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.brand, "SawStop");
  assert.equal(product.model, "Contractor Saw CNS175");
  assert.equal(product.sku, "CNS175-TGP236");
  assert.equal(product.category, "table-saws");
  assert.equal(product.evidence_tier, "T2");
  assert.equal(product.recommendation, "not-yet-verified");
  assert.equal(product.last_reviewed_date, "2026-12-17");
  assert.match(product.variant_notes, /CNS175-TGP236.*1\.75.*36-inch.*T-Glide.*30-inch.*52-inch/i);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    "https://www.sawstop.com/product/contractor-saw-cns175-tgp236",
    "https://www.sawstop.com/wp-content/uploads/2026/04/Contractor-Saw-Owners-Manual_US_EN-3-1.pdf",
    "https://www.sawstop.com/wp-content/uploads/2026/04/Parts_Lists_CNS.pdf",
    "https://www.sawstop.com/product-category/parts/cns",
    "https://www.sawstop.com/support/warranty-information/",
    "https://www.reddit.com/r/woodworking/comments/6xw1xd/in_the_last_year_i_lost_a_job_and_decided_to/dmlaz5j/",
    "https://api.pullpush.io/reddit/search/comment/?ids=dmlaz5j",
    "https://www.reddit.com/r/BeginnerWoodWorking/comments/1f769r5/did_the_thing/ll5hkml/",
    "https://api.pullpush.io/reddit/search/comment/?ids=ll5hkml",
    "https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv",
    "https://www.amazon.com/dp/B006G36VHG",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /1\.75.*10-inch.*36-inch.*T-Glide/i);
  assert.match(fields.identity.raw_value, /two steel extension wings.*69 1\/8.*45.*34 3\/4/is);
  assert.match(fields.parts_availability.display_value, /partial.*249 distinct.*13.*parts categories/i);
  assert.match(fields.parts_availability.raw_value, /251.*CNS-format.*249 distinct.*not.*live stock.*checkout.*future supply/is);
  assert.equal(fields.parts_availability.verified_date, "2026-12-17");
  assert.match(fields.repair_manual.display_value, /owner.*maintenance manual.*not.*repair manual/i);
  assert.match(fields.serviceability.display_value, /cartridge.*50 hours.*gearing.*motor-?belt/i);
  assert.match(fields.warranty.display_value, /two-year.*regist.*six-month.*refurbished/i);
  assert.match(fields.warranty.raw_value, /current warranty page.*registration.*six months.*manual.*one year.*conflict/is);
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.expected_service_life.verified_date, "2026-12-17");
  assert.equal(fields.annual_maintenance_cost.verified_date, "2026-12-17");
  assert.equal(fields.street_price.verified_date, "2026-12-17");
  assert.match(product.recommendation_reasoning, /mobile base.*for years.*dust.*plentiful.*exact TGP236.*representative.*remain unverified/is);

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.parts_url, "https://www.sawstop.com/product-category/parts/cns");
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.serviceability, "user-serviceable");
  assert.equal(product.repairability.verified_date, "2026-12-17");
  assert.equal(product.image_url, null);
  assert.equal(product.image_source_url, null);

  assert.deepEqual(product.warranty, {
    warranty_length: "Two years for a registered new Contractor Saw; six months for a refurbished Contractor Saw.",
    warranty_coverage: "Original retail purchaser buying from an authorized SawStop distributor, subject to current registration and proof-of-purchase requirements.",
    warranty_exclusions: "Misuse, abuse, negligence, accidents, normal wear, unauthorized repair or alteration, lack of maintenance, unauthorized modification, and operation outside the distributor country are excluded.",
    source_url: "https://www.sawstop.com/support/warranty-information/",
    verified_date: "2026-12-17",
  });

  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B006G36VHG?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-12-17",
  }]);
});
