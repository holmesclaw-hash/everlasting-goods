import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "makita-xcv11z";
const productUrl = "https://www.makitatools.com/products/details/XCV11Z";
const manualUrl = "https://cdn.makitatools.com/apps/cms/doc/prod/XCV/db17dbf5-e6dc-42f4-bed4-ee2ed457e129_XCV11_IM_885666A942_C6977.pdf";
const breakdownUrl = "https://cdn.makitatools.com/apps/cms/doc/prod/XCV/45b60f26-d035-407f-959f-112510220571_XCV11_PB_Breakdown_XCV11Z_01-19.pdf";
const partsPriceUrl = "https://cdn.makitatools.com/apps/PriceManagement/upload/Nov%202026%20Parts%20Price%20List_2026_11_16_0956AM.xlsx";
const warrantyUrl = "https://www.makitatools.com/service/warranty";
const directRepairUrl = "https://www.makitatools.com/service/directrepair";
const recallCsvUrl = "https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the Makita XCV11Z record preserves current package, parts, maintenance, service, owner-evidence, warranty, safety, and destination boundaries", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.brand, "Makita");
  assert.equal(product.model, "XCV11Z");
  assert.equal(product.sku, "XCV11Z");
  assert.equal(product.category, "dust-extractors");
  assert.equal(product.evidence_tier, "T2");
  assert.equal(product.recommendation, "not-yet-verified");
  assert.equal(product.last_reviewed_date, "2026-12-13");
  assert.match(product.variant_notes, /tool-only.*battery.*charger.*XCV11T.*not transferred/i);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    productUrl,
    manualUrl,
    breakdownUrl,
    partsPriceUrl,
    warrantyUrl,
    directRepairUrl,
    "https://www.reddit.com/r/Makita/comments/1jhmkwv/bought_the_xcv11z_wetdry_vac_returned_it_less/",
    "https://www.reddit.com/r/Truckers/comments/1j49kl6/which_portable_vacuum_do_you_use/",
    "https://www.reddit.com/r/Makita/comments/1efx04r/owners_of_the_2_gallon_18v_vacuum_would_you/",
    recallCsvUrl,
    "https://www.amazon.com/dp/B07M8JTDNS",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /18V.*brushless.*2-gallon.*57 CFM.*27-inch.*tool-only/i);
  assert.match(fields.parts_availability.display_value, /44.*identifiers.*price list.*37.*36.*REG.*one.*OPE.*seven.*absent/i);
  assert.match(fields.parts_availability.display_value, /dated.*not.*live stock.*future[- ]supply/i);
  assert.equal(fields.parts_availability.source_url, partsPriceUrl);
  assert.equal(fields.parts_availability.verified_date, "2026-12-13");
  assert.equal(fields.parts_availability.reverify_days, 30);
  assert.match(fields.repair_manual.display_value, /tank.*HEPA.*not.*owner-repair manual/i);
  assert.match(fields.serviceability.display_value, /daily.*tank.*HEPA.*authorized service.*Direct Repair/i);
  assert.match(fields.warranty.display_value, /3-year.*defects.*normal wear.*misuse.*unauthorized repair.*alterations/i);
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.expected_service_life.verified_date, "2026-12-13");
  assert.equal(fields.annual_maintenance_cost.verified_date, "2026-12-13");
  assert.equal(fields.street_price.verified_date, "2026-12-13");
  assert.match(product.recommendation_reasoning, /six years.*three years.*returned.*suction.*inadequate/is);
  assert.match(product.recommendation_reasoning, /HEPA.*clogs.*fairly quickly/is);
  assert.match(product.recommendation_reasoning, /10,157.*CPSC.*November 25, 2026.*not safety clearance/is);
  assert.match(product.recommendation_reasoning, /expected service life.*failure rate.*maintenance cost.*street price.*not yet verified/is);

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.parts_url, partsPriceUrl);
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.repair_manual_url, manualUrl);
  assert.equal(product.repairability.serviceability, "shop-serviceable");
  assert.equal(product.repairability.verified_date, "2026-12-13");

  assert.deepEqual(product.warranty, {
    warranty_length: "3-year limited warranty for Makita lithium-ion tools.",
    warranty_coverage: "Repair or replacement without charge for defects in workmanship or materials during the three-year period from original purchase.",
    warranty_exclusions: "Repairs by others, normal wear, abuse, misuse, improper maintenance or operation, alterations, and current Makita terms apply.",
    source_url: warrantyUrl,
    verified_date: "2026-12-13",
  });
  assert.equal(product.image_url, null);
  assert.equal(product.image_source_url, null);

  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B07M8JTDNS?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-12-13",
  }]);
});
