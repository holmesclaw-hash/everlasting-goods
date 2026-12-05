import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "bosch-gsr18v-800cn";
const productUrl = "https://www.boschtools.com/us/en/products/gsr18v-800cn-06019K6010";
const manualUrl = "https://ocsmedia.boschtools.com/binary/manualsmedia/o256028v2_2610070413_GSR18V800C_202308.pdf";
const partsUrl = "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/gsr18v-800cb24-3601JK6010";
const warrantyUrl = "https://www.boschtools.com/us/en/service/product-warranty";
const serviceUrl = "https://www.boschtools.com/us/en/service/service-and-support-programs";
const rateUrl = "https://www.boschtools.com/us/media/service/after_sales_service/service_and_support_programs/mvp_053124.pdf";
const launchUrl = "https://us.bosch-press.com/pressportal/us/en/press-release-24768.html";
const recallUrl = "https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=GSR18V-800CN";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the Bosch GSR18V-800CN record preserves current exact-model parts, service, warranty, safety, and destination boundaries", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.brand, "Bosch");
  assert.equal(product.model, "GSR18V-800CN");
  assert.equal(product.sku, "06019K6010");
  assert.equal(product.category, "drill-drivers");
  assert.equal(product.evidence_tier, "T2");
  assert.equal(product.recommendation, "not-yet-verified");
  assert.equal(product.last_reviewed_date, "2026-12-05");
  assert.match(product.variant_notes, /bare-tool.*battery.*charger.*case.*not included/is);
  assert.match(product.variant_notes, /GSR18V-800C.*not.*GSB18V-800C/is);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    productUrl,
    manualUrl,
    partsUrl,
    warrantyUrl,
    serviceUrl,
    rateUrl,
    launchUrl,
    recallUrl,
    "https://www.amazon.com/dp/B0CRMB2TPF",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);
  assert.ok(
    product.sources.every((source) => source.source_type !== "owner-report"),
    "no owner report should be attributed until exact-model duration is independently verified",
  );

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /GSR18V-800CN.*bare tool.*2\.5 pounds.*565.*0-630.*0-2,100.*all-metal.*chuck/is);
  assert.match(fields.warranty.display_value, /5-year limited warranty.*original end-user.*June 1, 2023/is);
  assert.match(fields.warranty.display_value, /normal wear.*chuck.*not covered/is);
  assert.match(fields.repair_manual.display_value, /operating.*maintenance.*no user-serviceable parts inside/is);
  assert.match(fields.parts_availability.display_value, /exact tool number 3601JK6010.*25 unique.*chuck.*stator.*gearbox.*rotor.*electronics/is);
  assert.match(fields.parts_availability.display_value, /dated snapshot.*switch.*unavailable/is);
  assert.match(fields.serviceability.display_value, /Bosch Factory.*MaxVantagePRO/is);
  assert.match(fields.serviceability.display_value, /May 31, 2024.*\$90/is);
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.street_price.evidence_tier, "T4");
  assert.equal(fields.street_price.display_value, "Not yet verified");

  assert.match(product.recommendation_reasoning, /for sale in February 2024/is);
  assert.match(product.recommendation_reasoning, /no qualifying long-duration exact-model owner history/is);
  assert.match(product.recommendation_reasoning, /empty.*not.*safety clearance/is);

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.serviceability, "shop-serviceable");
  assert.equal(product.repairability.parts_url, partsUrl);
  assert.equal(product.repairability.repair_manual_url, manualUrl);
  assert.equal(product.repairability.verified_date, "2026-12-05");
  assert.equal(product.image_url, null);

  assert.equal(product.warranty.warranty_length, "5-year limited warranty");
  assert.equal(product.warranty.verified_date, "2026-12-05");

  assert.equal(product.affiliate_links.length, 1);
  const destination = new URL(product.affiliate_links[0].url);
  assert.equal(destination.hostname, "www.amazon.com");
  assert.equal(destination.pathname, "/dp/B0CRMB2TPF");
  assert.equal(destination.searchParams.get("tag"), "everlastin08f-20");
  assert.equal(product.affiliate_links[0].exact_model, true);
  assert.equal(product.affiliate_links[0].verified_date, "2026-12-05");
});
