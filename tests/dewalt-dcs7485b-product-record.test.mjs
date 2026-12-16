import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

const slug = "dewalt-dcs7485b";

async function record() {
  const database = JSON.parse(
    await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8"),
  );
  return database.products.find((product) => product.slug === slug);
}

test("the DEWALT DCS7485B record bounds revision-specific parts and mixed owner evidence", async () => {
  const product = await record();
  assert.ok(product, `${slug} must be generated from SQLite`);
  assert.equal(product.brand, "DEWALT");
  assert.equal(product.model, "DCS7485");
  assert.equal(product.sku, "DCS7485B");
  assert.equal(product.category, "table-saws");
  assert.equal(product.evidence_tier, "T2");
  assert.equal(product.recommendation, "not-yet-verified");
  assert.equal(product.last_reviewed_date, "2026-12-16");
  assert.match(product.variant_notes, /tool-only.*battery.*charger.*Types 1, 3, and 10.*type number/i);

  const sourceUrls = new Set(product.sources.map((source) => source.url));
  for (const url of [
    "https://www.dewalt.com/en-us/product/dcs7485b/60v-max-table-saw-tool-only",
    "https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/1/Instruction_Manual/EN/N492099_DCS7485.pdf",
    "https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/3/Instruction_Manual/EN/N785278_DCS7485_NA.pdf",
    "https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/10/Instruction_Manual/EN/NA136581_DCS7485_NA.pdf",
    "https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_1",
    "https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_3",
    "https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_10",
    "https://www.dewalt.com/en-us/support/warranty",
    "https://www.dewalt.com/service-center",
    "https://www.youtube.com/watch?v=GJbcTIEbipU",
    "https://www.reddit.com/r/Dewalt/comments/1q0ko26/flexvolt_table_saw_repair/",
    "https://www.reddit.com/r/Dewalt/comments/1bzaspn/60v_miter_and_table_saw_run_time/",
    "https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv",
    "https://www.amazon.com/dp/B01H9BLZ6A",
  ]) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);
  for (const url of [
    "https://support.dewalt.com/hc/en-us/articles/7985430800781-Where-can-I-buy-spare-parts-for-my-tool",
    "https://www.acmetools.com/dewalt-flexvolt-60v-max-8-1-4in-table-saw-bare-tool-dcs7485b/885911454162.html",
  ]) assert.ok(!sourceUrls.has(url), `${slug} retained stale source ${url}`);

  const fields = Object.fromEntries(product.fields.map((field) => [field.name, field]));
  assert.match(fields.identity.display_value, /60V MAX.*brushless.*8-1\/4-inch.*5,?800 RPM.*24-inch.*tool-only/i);
  assert.match(fields.identity.raw_value, /feature.*5,?150 RPM.*6-1\/2-inch.*conflict.*manual/is);
  assert.match(fields.parts_availability.display_value, /partial.*542.*359 unique.*529.*numeric prices.*13.*blank/i);
  assert.match(fields.parts_availability.raw_value, /Type 1.*184 part rows.*182 unique/is);
  assert.match(fields.parts_availability.raw_value, /Type 3.*179 rows.*178 unique/is);
  assert.match(fields.parts_availability.raw_value, /Type 10.*179 rows.*177 unique/is);
  assert.match(fields.parts_availability.raw_value, /dated.*not proof.*checkout.*future supply/is);
  assert.equal(fields.parts_availability.verified_date, "2026-12-16");
  assert.match(fields.repair_manual.display_value, /three type-specific.*operating.*maintenance manuals.*not owner-repair manuals/i);
  assert.match(fields.serviceability.display_value, /cleaning.*height-adjustment screw.*authorized service/i);
  assert.equal(fields.expected_service_life.evidence_tier, "T4");
  assert.equal(fields.expected_service_life.display_value, "Not yet verified");
  assert.equal(fields.expected_service_life.verified_date, "2026-12-16");
  assert.equal(fields.annual_maintenance_cost.verified_date, "2026-12-16");
  assert.equal(fields.street_price.verified_date, "2026-12-16");
  assert.match(product.recommendation_reasoning, /two years.*blade.*lower.*easy fix.*stay on.*representative.*remain unverified/is);

  assert.equal(product.repairability.parts_availability, "partial");
  assert.equal(product.repairability.parts_url, "https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_10");
  assert.equal(product.repairability.repair_manual_available, 0);
  assert.equal(product.repairability.repair_manual_url, "https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/10/Instruction_Manual/EN/NA136581_DCS7485_NA.pdf");
  assert.equal(product.repairability.serviceability, "user-serviceable");
  assert.equal(product.repairability.verified_date, "2026-12-16");
  assert.equal(product.image_url, null);
  assert.equal(product.image_source_url, null);

  assert.deepEqual(product.warranty, {
    warranty_length: "3-year limited warranty; 1-year free service contract; 90-day money-back guarantee.",
    warranty_coverage: "Qualifying defects in materials or workmanship are covered for the original end-user purchaser; the first-year service contract covers maintenance and worn parts caused by normal use.",
    warranty_exclusions: "Normal wear under the defect warranty, abuse, unauthorized-seller limitations, and current claim requirements apply.",
    source_url: "https://www.dewalt.com/en-us/support/warranty",
    verified_date: "2026-12-16",
  });

  assert.deepEqual(product.affiliate_links, [{
    program_name: "Amazon Associates",
    url: "https://www.amazon.com/dp/B01H9BLZ6A?tag=everlastin08f-20",
    exact_model: true,
    verified_date: "2026-12-16",
  }]);
});
