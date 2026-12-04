import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "grizzly-g0771z";
const productUrl = "https://www.grizzly.com/products/grizzly-10-2-hp-120v-hybrid-table-saw-w-t-shaped-fence/g0771z";
const specUrl = "https://cdn2.grizzly.com/specsheets/g0771z_ds.pdf";
const manualUrl = "https://cdn1.grizzly.com/manuals/g0771z_m.pdf";
const partsListUrl = "https://cdn0.grizzly.com/partslists/g0771z_pl.pdf";
const partsUrl = "https://www.grizzly.com/products/g0771z/parts";
const warrantyUrl = "https://support.grizzly.com/hc/en-us/articles/4407181257751-Do-your-items-carry-a-warranty";
const repairUrl = "https://support.grizzly.com/hc/en-us/articles/23294713462167-Can-you-repair-my-item";
const partsPolicyUrl = "https://support.grizzly.com/hc/en-us/articles/4405505042839-How-can-I-purchase-parts";
const discontinuedPartsUrl = "https://support.grizzly.com/hc/en-us/articles/4404724076951-Do-you-discontinue-parts";
const ownerRepairUrl = "https://www.reddit.com/r/woodworking/comments/16qco9f/table_saw_lifting_mechanism_problems/";
const historicalOwnerUrl = "https://www.sawmillcreek.org/threads/grizzly-g0771z-user-opinions-thoughts.261090/";
const recallUrl = "https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=G0771Z";
const siblingRecallUrl = "https://www.cpsc.gov/Recalls/2015/Grizzly-Recalls-Table-Saws";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the Grizzly G0771Z record preserves exact-model construction, repair, owner, and destination evidence", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.brand, "Grizzly");
  assert.equal(product.model, "G0771Z");
  assert.equal(product.sku, "G0771Z");
  assert.equal(product.category, "table-saws");
  assert.equal(product.evidence_tier, "T2");
  assert.equal(product.last_reviewed_date, "2026-12-04");
  assert.match(product.variant_notes, /G0771Z.*manufactured since 12\/25/is);
  assert.match(product.variant_notes, /owner.*manual.*07\/24/is);
  assert.match(product.variant_notes, /recall.*G0771.*not.*G0771Z/is);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    productUrl,
    specUrl,
    manualUrl,
    partsListUrl,
    partsUrl,
    warrantyUrl,
    repairUrl,
    partsPolicyUrl,
    discontinuedPartsUrl,
    ownerRepairUrl,
    historicalOwnerUrl,
    recallUrl,
    siblingRecallUrl,
    "https://www.amazon.com/dp/B07K7SZPBR",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);
  assert.ok(
    !sourceUrls.has(
      "https://www.reddit.com/r/woodworking/comments/10ub8xc/dewalt_jobsite_or_grizzly_hybrid_table_saw/",
    ),
    "the G0962A40 owner follow-up must not be attributed to the G0771Z",
  );

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /G0771Z.*10-inch.*2 HP.*120V\/240V.*286 pounds.*cast-iron/is);
  assert.match(fields.warranty.display_value, /1-year limited warranty/i);
  assert.match(fields.repair_manual.display_value, /owner.?s manual.*maintenance.*service.*belt.*calibration/is);
  assert.match(fields.parts_availability.display_value, /exact-model.*motor.*capacitors.*bearings.*arbor.*belt.*guard/is);
  assert.match(fields.parts_availability.display_value, /not.*live stock|live stock.*not/is);
  assert.match(fields.serviceability.display_value, /owner-serviceable.*maintenance.*adjustment.*belt replacement/is);
  assert.match(fields.serviceability.display_value, /no onsite.*authorization.*LTL freight/is);
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.street_price.evidence_tier, "T4");
  assert.equal(fields.street_price.display_value, "Not yet verified");

  assert.match(product.recommendation_reasoning, /specification sheet dated December 2, 2026/is);
  assert.match(product.recommendation_reasoning, /2018.*early-use.*pre-07\/24 revision/is);
  assert.match(product.recommendation_reasoning, /no retrievable qualifying long-duration exact-model history/is);
  assert.match(product.recommendation_reasoning, /CPSC.*G0771.*not.*G0771Z/is);
  assert.match(product.recommendation_reasoning, /empty.*not.*safety clearance/is);

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.repair_manual_available, 1);
  assert.equal(product.repairability.serviceability, "user-serviceable");
  assert.equal(product.repairability.parts_url, partsUrl);
  assert.equal(product.repairability.repair_manual_url, manualUrl);
  assert.equal(product.repairability.verified_date, "2026-12-04");
  assert.equal(product.image_url, null);

  assert.equal(product.warranty.warranty_length, "1-year limited warranty");
  assert.equal(product.warranty.verified_date, "2026-12-04");

  assert.equal(product.affiliate_links.length, 1);
  const destination = new URL(product.affiliate_links[0].url);
  assert.equal(destination.hostname, "www.amazon.com");
  assert.equal(destination.pathname, "/dp/B07K7SZPBR");
  assert.equal(destination.searchParams.get("tag"), "everlastin08f-20");
  assert.equal(product.affiliate_links[0].exact_model, true);
  assert.equal(product.affiliate_links[0].verified_date, "2026-12-04");
});
