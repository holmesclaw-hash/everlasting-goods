import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "bosch-4100xc-10";
const productUrl = "https://www.boschtools.com/us/en/products/4100xc-10-0601B13016";
const ownerUrl = "https://www.boschtools.com/ca/en/products/4100xc-10-0601B13016";
const manualUrl = "https://ocsmedia.boschtools.com/binary/manualsmedia/o206944v2_1600A01Z1U_1019_4100XC.pdf";
const partsUrl = "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/4100xc-10-3601L13015";
const warrantyUrl = "https://www.boschtools.com/us/en/service/product-warranty";
const recallUrl = "https://www.saferproducts.gov/RestWebServices/Recall?format=json&RecallTitle=4100XC-10";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the Bosch 4100XC-10 record preserves current identity, parts, service, owner-evidence, safety, and destination boundaries", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.brand, "Bosch");
  assert.equal(product.model, "4100XC-10");
  assert.equal(product.sku, "0601B13016");
  assert.equal(product.category, "table-saws");
  assert.equal(product.evidence_tier, "T2");
  assert.equal(product.recommendation, "not-yet-verified");
  assert.equal(product.last_reviewed_date, "2026-12-06");
  assert.match(product.variant_notes, /order number 0601B13016.*tool number 3601L13015.*GTA47W/is);
  assert.match(product.variant_notes, /4100XC-10.*older.*4100[- ]family/is);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    productUrl,
    ownerUrl,
    manualUrl,
    partsUrl,
    warrantyUrl,
    recallUrl,
    "https://www.amazon.com/dp/B0851KL858",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /4100XC-10.*0601B13016.*15-amp.*3,650.*30-inch.*94-pound.*GTA47W/is);
  assert.match(fields.parts_availability.display_value, /3601L13015.*219 unique.*190.*in stock.*one.*out of stock.*28/is);
  assert.match(fields.parts_availability.display_value, /motor.*armature.*carbon brush.*bearings.*gear.*switch/is);
  assert.match(fields.repair_manual.display_value, /operating.*maintenance.*troubleshooting.*not.*owner-repair manual/is);
  assert.match(fields.serviceability.display_value, /blade replacement.*alignment.*dust removal.*rails.*locking cams.*six months to one year/is);
  assert.match(fields.serviceability.display_value, /trained service.*electrical.*mechanical repairs/is);
  assert.equal(fields.serviceability.evidence_tier, "T2");
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.street_price.evidence_tier, "T4");
  assert.equal(fields.street_price.display_value, "Not yet verified");
  assert.match(fields.warranty.display_value, /1-year limited warranty.*original purchaser.*accessories.*excluded/is);

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.serviceability, "user-serviceable");
  assert.equal(product.repairability.parts_url, partsUrl);
  assert.equal(product.repairability.repair_manual_url, manualUrl);
  assert.equal(product.repairability.verified_date, "2026-12-06");

  assert.match(product.recommendation_reasoning, /worked well.*several years.*wheel-lift tubing/is);
  assert.match(product.recommendation_reasoning, /two-to-three-year.*still ran and cut.*stand collapsed.*five or six uses/is);
  assert.match(product.recommendation_reasoning, /hosted feed.*older 4100-family.*cannot establish exact 4100XC/is);
  assert.match(product.recommendation_reasoning, /empty.*not.*safety clearance/is);
  assert.match(product.recommendation_reasoning, /representative failure rate.*remain not yet verified/is);

  assert.deepEqual(product.warranty, {
    warranty_length: "1-year limited warranty",
    warranty_coverage: "Defects in material or workmanship for the original purchaser of Bosch corded portable and benchtop power tools.",
    warranty_exclusions: "Misuse, careless handling, unauthorized repair, and accessory items such as saw blades are excluded. The complete product must be returned transportation prepaid under Bosch's current claim terms.",
    source_url: warrantyUrl,
    verified_date: "2026-12-06",
  });

  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B0851KL858?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-12-06",
  }]);
  assert.equal(product.image_url, null);
});
