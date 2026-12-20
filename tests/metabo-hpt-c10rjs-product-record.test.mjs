import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "metabo-hpt-c10rjs";
const productUrl = "https://metabo-hpt.com/products/product/c10rjs-10-jobsite-table-saw-w-fold-roll-stand-metabo-hpt";
const manualUrl = "https://www.metabo-hpt.com/docs/default-source/product-owners-manuals/c10rj(s)-instruction-manual-071320.pdf?sfvrsn=4a65d267_1";
const partsListUrl = "https://www.metabo-hpt.com/docs/default-source/product-parts-lists/c10rjs_e3_bd.pdf?sfvrsn=5c64e2db_1";
const partsUrl = "https://www.metabo-hpt.com/support/parts";
const serviceUrl = "https://www.metabo-hpt.com/support/tool-repair-service";
const warrantyUrl = "https://www.metabo-hpt.com/support/warranty-information/metabo-hpt-tool-warranty";
const ownerThreadUrl = "https://www.reddit.com/r/METABOHPT/comments/18s8rq5/thoughts_on_the_c10rjs_table_saw/";
const ownerRetrievalUrl = "https://api.pullpush.io/reddit/search/comment/?link_id=18s8rq5&size=100";
const failureThreadUrl = "https://www.reddit.com/r/Tools/comments/1prvy6b/how_do_i_even_fix_this_there_isnt_even_a_parts/";
const failureRetrievalUrl = "https://api.pullpush.io/reddit/search/submission/?ids=1prvy6b";
const recallUrl = "https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv";
const amazonReadbackUrl = "https://r.jina.ai/http://www.amazon.com/dp/B086YHDYPW";
const amazonCanadaReadbackUrl = "https://r.jina.ai/http://www.amazon.ca/dp/B086YHDYPW";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the Metabo HPT C10RJS record preserves current package, parts, warranty, owner, recall, and commerce boundaries", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.brand, "Metabo HPT");
  assert.equal(product.model, "C10RJS");
  assert.equal(product.sku, "C10RJS");
  assert.equal(product.category, "table-saws");
  assert.equal(product.evidence_tier, "T2");
  assert.equal(product.recommendation, "not-yet-verified");
  assert.equal(product.last_reviewed_date, "2026-12-20");
  assert.match(product.variant_notes, /C10RJS.*C10RJ\(S\).*C10RJSM.*717709027831.*C10RJ.*HiKOKI/i);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    productUrl,
    manualUrl,
    partsListUrl,
    partsUrl,
    serviceUrl,
    warrantyUrl,
    ownerThreadUrl,
    ownerRetrievalUrl,
    failureThreadUrl,
    failureRetrievalUrl,
    recallUrl,
    "https://www.amazon.com/dp/B086YHDYPW",
    amazonReadbackUrl,
    amazonCanadaReadbackUrl,
    "https://www.acmetools.com/metabo-hpt-10in-jobsite-table-saw-with-fold-roll-stand-c10rjsm/717709027831.html",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /120V.*15A.*10-inch.*4,500 RPM.*35-inch.*100 lb.*fold-and-roll stand/i);
  assert.match(fields.parts_availability.display_value, /partial.*14-page.*294.*287 distinct.*official parts path.*orderability.*unverified/i);
  assert.match(fields.repair_manual.display_value, /instruction manual.*maintenance.*adjustments.*not.*internal repair manual/i);
  assert.match(fields.serviceability.display_value, /owner cleaning.*fastener.*guard.*adjustments.*lifetime bearing lubrication.*authorized repair/i);
  assert.match(fields.warranty.display_value, /2-year.*original purchaser.*proof of purchase.*registration.*not required.*authorized online retailer/i);
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.street_price.display_value, "Not yet verified");
  assert.equal(fields.street_price.verified_date, "2026-12-20");
  assert.match(product.recommendation_reasoning, /workplace.*three.*stand.*bolts.*fence bolts.*ten months.*alignment bolt.*without.*completed repair outcome/i);
  assert.match(product.recommendation_reasoning, /10,178-row CPSC.*no exact.*C10RJS.*not safety clearance/i);
  assert.match(product.recommendation_reasoning, /Amazon\.com.*no product title.*Amazon Canada.*B086YHDYPW.*October 3, 2026/i);
  assert.match(product.recommendation_reasoning, /representative service life.*failure rate.*remain unverified/i);

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.parts_url, partsUrl);
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.repair_manual_url, manualUrl);
  assert.equal(product.repairability.serviceability, "shop-serviceable");
  assert.deepEqual(product.warranty, {
    warranty_length: "2 years from the original purchase date.",
    warranty_coverage: "Table saws are covered for the original purchaser against defects in materials and workmanship, subject to proof of purchase and the current terms.",
    warranty_exclusions: "Online purchases must be from an authorized online retailer; normal wear, alignment adjustments, maintenance items, abuse, improper maintenance or setup, unauthorized repairs, nonconforming parts, accidents, and use after partial failure are excluded. Registration within 10 days is not required for coverage.",
    source_url: warrantyUrl,
    verified_date: "2026-12-20",
  });
  assert.equal(product.image_url, null);
  assert.equal(product.image_source_url, null);

  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B086YHDYPW?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-10-03",
  }]);
});
