import assert from "node:assert/strict";
import { createHash } from "node:crypto";
import { createRequire } from "node:module";
import { readFile } from "node:fs/promises";
import test from "node:test";

import initSqlJs from "sql.js";

const require = createRequire(import.meta.url);

async function loadGeneratedDatabase() {
  const text = await readFile(new URL("../src/generated/database.json", import.meta.url), "utf8");
  return JSON.parse(text);
}

async function loadSqliteDatabase() {
  const wasmPath = require.resolve("sql.js/dist/sql-wasm.wasm");
  const SQL = await initSqlJs({ locateFile: () => wasmPath });
  const database = await readFile(new URL("../data/everlasting.db", import.meta.url));
  return new SQL.Database(database);
}

test("generated database is synchronized to the tracked SQLite source", async () => {
  const generated = await loadGeneratedDatabase();
  const database = await readFile(new URL("../data/everlasting.db", import.meta.url));
  const digest = createHash("sha256").update(database).digest("hex");
  assert.equal(generated.database_sha256, digest);
  assert.equal(generated.schema_version, 1);
});

test("database generation is deterministic for a fixed migration", async () => {
  const generated = await loadGeneratedDatabase();
  assert.equal(generated.generated_at, "2026-12-28T00:00:00.000Z");
});

test("category one contains at least fifteen publishable T1 or T2 tool records", async () => {
  const generated = await loadGeneratedDatabase();
  const publishable = generated.products.filter((product) =>
    ["T1", "T2"].includes(product.evidence_tier)
    && product.category_group === "tools-shop"
  );
  assert.ok(publishable.length >= 15, `expected >=15 publishable tool records, found ${publishable.length}`);

  for (const product of publishable) {
    assert.ok(product.brand);
    assert.ok(product.model);
    assert.ok(product.slug);
    assert.ok(product.last_reviewed_date);
    assert.ok(product.sources.length >= 1, `${product.slug} needs a source`);
    for (const source of product.sources) {
      assert.match(source.url, /^https:\/\//);
      assert.match(source.retrieved_date, /^\d{4}-\d{2}-\d{2}$/);
    }
  }
});

test("published fields declare evidence and freshness instead of plausible guesses", async () => {
  const generated = await loadGeneratedDatabase();
  for (const product of generated.products) {
    for (const field of product.fields) {
      assert.ok(["T1", "T2", "T3", "T4"].includes(field.evidence_tier));
      assert.match(field.verified_date, /^\d{4}-\d{2}-\d{2}$/);
      assert.ok(Number.isInteger(field.reverify_days) && field.reverify_days > 0);
      assert.equal(typeof field.is_stale, "boolean");
      if (field.evidence_tier === "T4") {
        assert.equal(field.display_value, "Not yet verified");
      } else {
        assert.ok(field.source_url, `${product.slug}.${field.name} needs a source URL`);
      }
    }
  }
});

test("T1 fields are backed only by first-party sources", async () => {
  const db = await loadSqliteDatabase();
  const result = db.exec(`
    SELECT p.slug, pf.name, COALESCE(s.source_type, 'missing') AS source_type
    FROM product_fields pf
    JOIN products p ON p.id = pf.product_id
    LEFT JOIN sources s ON s.id = pf.source_id
    WHERE pf.evidence_tier = 'T1'
      AND COALESCE(s.source_type, 'missing') <> 'first-party'
    ORDER BY p.slug, pf.name
  `);
  const rows = result[0]?.values ?? [];
  db.close();

  assert.deepEqual(rows, [], `T1 fields must not cite manufacturer or missing sources: ${JSON.stringify(rows)}`);
});

test("affiliate destinations are exact-model Amazon links for every published record", async () => {
  const generated = await loadGeneratedDatabase();
  const expectedAsins = {
    "california-air-tools-8010": "B00WM1VPKE",
    "makita-mac210q": "B084GYHQFY",
    "bosch-gsr18v-535fcb15": "B07Z5QNBVS",
    "dewalt-dcd793b": "B0BY13XZXT",
    "dewalt-dcd794b": "B0BY1QMH24",
    "dewalt-dcd801b": "B0F94FMBYW",
    "makita-xfd15zb": "B09BXZTGR1",
    "dewalt-dcd800b": "B09ZQ4VTXK",
    "dewalt-dcd800d1e1": "B00EOOZT5E",
    "makita-xfd14z": "B093QS3VJR",
    "milwaukee-2904-20": "B0BB854SJ8",
    "milwaukee-3601-20": "B0CRPLWH24",
    "fein-turbo-i": "B00K69ILFQ",
    "festool-ct-26-ei-hepa": "B0DYK9VDC1",
    "makita-xcv11z": "B07M8JTDNS",
    "makita-vc4210l": "B07ZMN75V2",
    "bosch-1617evspk": "B00005RHPD",
    "dewalt-dcw600b": "B07KSRTDML",
    "makita-rt0701c": "B00E7D3V4S",
    "bosch-4100xc-10": "B0851KL858",
    "dewalt-dwe7491rs": "B00F2CGXGG",
    "estwing-b3-3lb": "B00002N5NI",
    "grizzly-g0899": "B08B6G2L6P",
    "grizzly-g0771z": "B07K7SZPBR",
    "grizzly-g0860": "B07K1YTJZD",
    "grizzly-g0785": "B083JQWX18",
    "grizzly-g0548zp": "B00DQJPBJ2",
    "grizzly-g0940": "B0BBKQ4W6S",
    "grizzly-g0453z": "B0017IF2RU",
    "grizzly-g1021z": "B0000DD0AS",
    "grizzly-g0946": "B0B75GFZ98",
    "grizzly-g0925": "B088FZKW39",
    "sawstop-pcs31230-tgp236": "B009C7NGTE",
    "bosch-gsr18v-800cn": "B0CRMB2TPF",
    "dewalt-dwp611": "B0048EFUV8",
    "makita-rf1101": "B00004YN3N",
    "bosch-pr20evs": "B01M0J08MF",
    "bosch-gkf125cen": "B01AX4A95S",
    "dewalt-dcs7485b": "B01H9BLZ6A",
    "sawstop-cns175-tgp236": "B006G36VHG",
    "sawstop-jss-120a60": "B07WV5X277",
    "metabo-hpt-c10rjs": "B086YHDYPW",
    "makita-xcv22ptu": "B0B52D7QP4",
    "makita-xcv24zx": "B09SNVX392",
    "lodge-l10sk3": "B00006JSUB",
    "makita-mac5200": "B0001Q2VPU",
    "victorinox-fibrox-5-2063-20": "B008M5U1C2",
    "makita-ls0816f": "B0CRHR8FBC",
    "makita-ls1219l": "B07B3WF2Y2",
    "makita-kp0800k": "B0033WSK5O",
    "moccamaster-kbgv-select-53948": "B093DXS54M",
    "merkur-34c": "B002A8JO1Q",
  };
  const refreshedRestoredGuideSlugs = new Set([
    "merkur-34c",
    "lodge-l10sk3",
    "estwing-b3-3lb",
    "victorinox-fibrox-5-2063-20",
  ]);

  assert.equal(generated.products.length, Object.keys(expectedAsins).length);
  for (const product of generated.products) {
    assert.equal(product.affiliate_links.length, 1, `${product.slug} needs one verified destination`);
    const [link] = product.affiliate_links;
    assert.equal(link.program_name, "Amazon Associates");
    assert.equal(link.exact_model, true);
    assert.equal(
      link.verified_date,
      product.slug === "lodge-l10sk3"
        ? "2026-12-28"
      : product.slug === "moccamaster-kbgv-select-53948"
        ? "2026-12-23"
      : refreshedRestoredGuideSlugs.has(product.slug)
        ? "2026-11-17"
      : product.slug === "makita-mac210q"
        ? "2026-12-08"
      : product.slug === "makita-xfd15zb"
        ? "2026-12-02"
      : product.slug === "dewalt-dcd793b"
        ? "2026-11-29"
      : product.slug === "milwaukee-3601-20"
        ? "2026-12-03"
      : product.slug === "grizzly-g0771z"
        ? "2026-12-04"
      : product.slug === "bosch-gsr18v-800cn"
        ? "2026-12-05"
      : product.slug === "bosch-4100xc-10"
        ? "2026-12-06"
      : product.slug === "sawstop-pcs31230-tgp236"
        ? "2026-12-07"
      : product.slug === "dewalt-dcd801b"
        ? "2026-11-28"
      : product.slug === "dewalt-dcd794b"
        ? "2026-11-27"
      : product.slug === "makita-rt0701c"
        ? "2026-10-22"
      : product.slug === "grizzly-g0925"
        ? "2026-10-16"
      : product.slug === "grizzly-g1021z" || product.slug === "grizzly-g0946"
        ? "2026-10-15"
      : product.slug === "merkur-34c"
        ? "2026-10-14"
      : product.slug === "grizzly-g0453z"
        ? "2026-10-14"
      : product.slug === "moccamaster-kbgv-select-53948"
        ? "2026-10-13"
      : product.slug === "california-air-tools-8010"
        ? "2026-10-08"
      : product.slug === "dewalt-dcd800b"
        ? "2026-11-20"
      : product.slug === "makita-xfd14z"
        ? "2026-11-21"
      : product.slug === "fein-turbo-i"
        ? "2026-11-23"
      : product.slug === "makita-vc4210l"
        ? "2026-11-24"
      : product.slug === "grizzly-g0548zp"
        ? "2026-10-12"
      : product.slug === "grizzly-g0940"
        ? "2026-10-12"
      : product.slug === "grizzly-g0785"
        ? "2026-10-11"
      : product.slug === "grizzly-g0860"
        ? "2026-10-10"
      : product.slug === "festool-ct-26-ei-hepa"
        ? "2026-12-19"
      : product.slug === "dewalt-dcw600b"
        ? "2026-12-22"
      : product.slug === "bosch-1617evspk"
        ? "2026-12-15"
      : product.slug === "milwaukee-2904-20"
        ? "2026-12-14"
      : product.slug === "bosch-gkf125cen"
        ? "2026-12-11"
      : product.slug === "dewalt-dcs7485b"
        ? "2026-12-16"
      : product.slug === "sawstop-cns175-tgp236"
        ? "2026-12-17"
      : product.slug === "sawstop-jss-120a60"
        ? "2026-10-02"
      : product.slug === "metabo-hpt-c10rjs"
        ? "2026-10-03"
      : product.slug === "makita-xcv22ptu"
        ? "2026-10-04"
      : product.slug === "makita-xcv24zx"
        ? "2026-10-05"
      : product.slug === "lodge-l10sk3"
        ? "2026-10-05"
      : product.slug === "makita-mac5200"
        ? "2026-10-05"
      : product.slug === "victorinox-fibrox-5-2063-20"
        ? "2026-10-06"
      : product.slug === "makita-ls0816f"
        ? "2026-10-07"
      : product.slug === "makita-ls1219l"
        ? "2026-10-08"
      : product.slug === "makita-kp0800k"
        ? "2026-10-09"
      : product.slug === "makita-xcv11z"
        ? "2026-12-13"
      : product.slug === "bosch-pr20evs"
        ? "2026-12-12"
      : product.slug === "makita-rf1101"
        ? "2026-12-10"
      : product.slug === "dewalt-dcd800d1e1"
        ? "2026-12-09"
      : product.slug === "makita-mac210q"
        ? "2026-09-21"
      : product.slug === "sawstop-pcs31230-tgp236"
        ? "2026-09-20"
      : product.slug === "bosch-gsr18v-535fcb15"
        ? "2026-10-21"
        : product.slug === "bosch-4100xc-10"
          ? "2026-09-19"
        : product.slug === "dewalt-dwp611"
          ? "2026-11-22"
        : product.slug === "dewalt-dwe7491rs"
          ? "2026-11-25"
        : product.slug === "estwing-b3-3lb"
        ? "2026-10-28"
        : product.slug === "grizzly-g0899"
          ? "2026-11-26"
          : product.slug === "grizzly-g0771z"
            ? "2026-09-12"
          : "2026-08-25"
    );
    const parsed = new URL(link.url);
    assert.equal(parsed.hostname, "www.amazon.com");
    assert.equal(parsed.pathname, `/dp/${expectedAsins[product.slug]}`);
    assert.equal(parsed.searchParams.get("tag"), "everlastin08f-20");
    assert.equal(parsed.searchParams.has("k"), false);
  }
});

test("manufacturer research is reconciled to exact manuals and only verified parts catalogs", async () => {
  const generated = await loadGeneratedDatabase();
  const expected = {
    "makita-xfd15zb": ["https://cdn.makitatools.com/apps/cms/doc/prod/XFD/cac6dead-d147-406d-ba4b-19ef50ba65e4_XFD15_IM_885850-949.pdf", "https://cdn.makitatools.com/apps/cms/doc/prod/XFD/2ff76fd6-57f3-49ab-b2a7-56d05d27421e_XFD15_PB_Breakdown_XFD15RB,ZB_06-21.pdf", "https://www.makitatools.com/service/service-centers"],
    "dewalt-dcd793b": ["https://assets.dewalt.com/GLOBALBOM/QU/DCD793B/1/Instruction_Manual/EN/DCD793-DCD798_NA.pdf", "https://www.toolservicenet.com/en//Dewalt/CORDLESS-DRILLS/DRILLS%2C-20V/20V-BRUSHLESS-COMPACT-DRILL-DRIVER/p/DCD793B_1", "https://assets.dewalt.com/GLOBALBOM/QU/DCD793B/1/Exploded_Diagram/EN/E21151.svg"],
    "dewalt-dcd794b": ["https://assets.dewalt.com/GLOBALBOM/QU/DCD794B/1/Instruction_Manual/EN/NA597019_DCD794_DCD799_NA_NBC.pdf", "https://www.toolservicenet.com/en//Dewalt/CORDLESS-DRILLS/DRILLS%2C-20V/20V-MAX-COMPACT-DRILL-DRIVER-BARE/p/DCD794B_1", "https://assets.dewalt.com/GLOBALBOM/QU/DCD794B/1/Exploded_Diagram/EN/DCD794_B_C1_D1_T1.svg"],
    "dewalt-dcd801b": ["https://assets.dewalt.com/GLOBALBOM/QU/DCD801B/1/Instruction_Manual/EN/NA283252_man_cordless_drill_drivers_DCD801_DCD806_NA.pdf", "https://www.toolservicenet.com/en//Dewalt/CORDLESS-DRILLS/DRILLS%2C-20V/20V-MAX-XR-DRILL-DRIVER---BARE/p/DCD801B_1", "https://assets.dewalt.com/GLOBALBOM/QU/DCD801B/1/Exploded_Diagram/EN/NA370838-SRD1_DCD801_.svg"],
    "dewalt-dcd800b": ["https://assets.dewalt.com/GLOBALBOM/QU/DCD800B/1/Instruction_Manual/EN/NA229093_DCD800_DCD805_T1_NA.pdf", "https://www.toolservicenet.com/en/p/DCD800B", "https://assets.dewalt.com/GLOBALBOM/QU/DCD800B/1/Exploded_Diagram/EN/DCD800.gif"],
    "milwaukee-2904-20": ["https://documents.milwaukeetool.com/58-14-9998d1.pdf", "https://documents.milwaukeetool.com/54-24-2990R.pdf"],
    "milwaukee-3601-20": ["https://documents.milwaukeetool.com/58-14-9845d2.pdf", "https://documents.milwaukeetool.com/54-06-2995R.pdf"],
    "makita-xfd14z": ["https://cdn.makitatools.com/apps/cms/doc/prod/XFD/398deb0c-2db4-4690-a5b8-9be116dc1e01_XFD14_IM_885859-941.pdf", "https://cdn.makitatools.com/apps/cms/doc/prod/XFD/ee24317d-fede-46ed-b1bf-eb8a8c4ac745_XFD14_PB_Breakdown_XFD14T,Z_02-21.pdf"],
    "bosch-gsr18v-535fcb15": ["https://ocsmedia.boschtools.com/binary/manualsmedia/o206866v2_2610055572GSR18V535FC012020.pdf", "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/gsr18v-535fcb15-3601JG7110"],
    "bosch-gsr18v-800cn": ["https://ocsmedia.boschtools.com/binary/manualsmedia/o256028v2_2610070413_GSR18V800C_202308.pdf", "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/gsr18v-800cb24-3601JK6010", "https://www.boschtools.com/us/en/service/service-and-support-programs"],
    "dewalt-dwp611": ["https://assets.dewalt.com/GLOBALBOM/QU/DWP611/1/Instruction_Manual/EN/N336740_DWP611.pdf", "https://www.toolservicenet.com/en//Dewalt/WOODWORKING/ROUTERS/PREMIUM-COMPACT-ROUTER/p/DWP611"],
    "makita-rf1101": ["https://cdn.makitatools.com/apps/cms/doc/prod/RF1/71c406df-49e6-4f04-8ffa-2fe5cf660011_RF1101_IM.pdf", "https://cdn.makitatools.com/apps/cms/doc/prod/RF1/d592ab2b-3110-437b-b4b1-963239e0f331_RF1101_PB.pdf"],
    "makita-xcv11z": ["https://cdn.makitatools.com/apps/cms/doc/prod/XCV/db17dbf5-e6dc-42f4-bed4-ee2ed457e129_XCV11_IM_885666A942_C6977.pdf", "https://cdn.makitatools.com/apps/cms/doc/prod/XCV/45b60f26-d035-407f-959f-112510220571_XCV11_PB_Breakdown_XCV11Z_01-19.pdf"],
    "bosch-pr20evs": ["https://ocsmedia.boschtools.com/binary/manualsmedia/o18973v2_2610021461_0612_PR1020E.pdf", "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/pr20evs-3601F0A710"],
    "bosch-gkf125cen": ["https://ocsmedia.boschtools.com/binary/manualsmedia/o200941v2_2610052572_0918_GKF125CE.pdf", "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/gkf125cen-3601F28110"],
    "dewalt-dcs7485b": ["https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/1/Instruction_Manual/EN/N492099_DCS7485.pdf", "https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/3/Instruction_Manual/EN/N785278_DCS7485_NA.pdf", "https://assets.dewalt.com/GLOBALBOM/QU/DCS7485B/10/Instruction_Manual/EN/NA136581_DCS7485_NA.pdf", "https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_1", "https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_3", "https://www.toolservicenet.com/b2b/en/Dewalt/WOODWORKING/BENCH-SAWS/p/DCS7485B_10"],
    "sawstop-cns175-tgp236": ["https://www.sawstop.com/wp-content/uploads/2026/04/Contractor-Saw-Owners-Manual_US_EN-3-1.pdf", "https://www.sawstop.com/wp-content/uploads/2026/04/Parts_Lists_CNS.pdf", "https://www.sawstop.com/product-category/parts/cns"],
    "sawstop-jss-120a60": ["https://www.sawstop.com/wp-content/uploads/2026/04/Jobsite-Saw-Pro-Owners-Manual.pdf", "https://www.sawstop.com/wp-content/uploads/2026/04/Parts-Lists-JSS-Pro-WEB-1.pdf", "https://www.sawstop.com/product-category/parts/jss/jss-120a60/", "https://www.sawstop.com/wp-content/uploads/2025/10/Switchbox-JSS-Switchbox-Replacement.pdf"],
    "metabo-hpt-c10rjs": ["https://www.metabo-hpt.com/docs/default-source/product-owners-manuals/c10rj(s)-instruction-manual-071320.pdf?sfvrsn=4a65d267_1", "https://www.metabo-hpt.com/docs/default-source/product-parts-lists/c10rjs_e3_bd.pdf?sfvrsn=5c64e2db_1", "https://www.metabo-hpt.com/support/parts"],
    "makita-xcv22ptu": ["https://cdn.makitatools.com/apps/cms/doc/prod/XCV/327ba01a-87b8-469b-b38e-6be962ae4f80_XCV22,XCV25_IM.pdf", "https://cdn.makitatools.com/apps/cms/doc/prod/XCV/0334bc58-3f68-4102-9b70-b4ea1c4be548_XCV22_PB_Breakdown_XCV22PTU,ZU_03-22.pdf", "https://www.makitatools.com/service/service-centers"],
    "makita-xcv24zx": ["https://cdn.makitatools.com/apps/cms/doc/prod/XCV/b58f6877-de2d-4939-96c0-2ea531cdeddd_XCV24_IM.pdf", "https://cdn.makitatools.com/apps/cms/doc/prod/XCV/2c7a26bd-5cec-457d-87d5-c35c68b0d626_XCV24_PB_Breakdown_XCV24ZX_03-22.pdf", "https://www.makitatools.com/service/service-centers"],
    "makita-mac5200": ["https://cdn.makitatools.com/apps/cms/doc/prod/MAC/6c053afe-5af8-4199-9800-542d3ad26216_MAC5200_IM.pdf", "https://cdn.makitatools.com/apps/cms/doc/prod/MAC/22580537-bd3c-41b9-ac3f-25cdf10bbfc0_MAC5200_PB.pdf", "https://www.makitatools.com/service/service-centers"],
    "makita-ls0816f": ["https://cdn.makitatools.com/apps/cms/doc/prod/LS0/5a667c69-f6b2-4cc6-89d1-683656871f48_LS0816F_IM_NA3-2311.pdf", "https://cdn.makitatools.com/apps/cms/doc/prod/LS0/f3b24fa2-2e6e-451c-86a1-2497a27b408b_LS0816F_PB_Breakdown_LS0816F_11-24.pdf", "https://www.makitatools.com/service/service-centers"],
    "makita-ls1219l": ["https://cdn.makitatools.com/apps/cms/doc/prod/LS1/b54a9ea9-3bbb-491a-befd-b66075fc70e3_LS1219L_IM__885618A943_C1920.pdf", "https://cdn.makitatools.com/apps/cms/doc/prod/LS1/d654a02d-1035-4495-9ada-4eb6b6bcc3b9_LS1219L_PB_Breakdown_LS1219L_01-18.pdf", "https://www.makitatools.com/service/service-centers"],
    "makita-kp0800k": ["https://cdn.makitatools.com/apps/cms/doc/prod/KP0/69b0a804-31cf-45e1-a370-0dfb478ff682_KP0800K_IM.pdf", "https://cdn.makitatools.com/apps/cms/doc/prod/KP0/99eafa22-ff0d-4654-9ef1-c525d875c5e6_KP0800K_PB.pdf", "https://www.makitatools.com/service/service-centers"],
    "bosch-1617evspk": ["https://www.boschtools.com/us/en/ocsmedia/2610051825_1617_0518.pdf"],
    "dewalt-dcw600b": ["https://assets.dewalt.com/GLOBALBOM/QU/DCW600B/1/Instruction_Manual/EN/NA115327_DCW600_JUL22.pdf", "https://www.toolservicenet.com/en/Dewalt/WOODWORKING/ROUTERS/p/DCW600B-CA_1", "https://assets.dewalt.com/GLOBALBOM/QU/DCW600B/1/Exploded_Diagram/EN/EA025823.gif"],
    "bosch-4100xc-10": ["https://ocsmedia.boschtools.com/binary/manualsmedia/o206944v2_1600A01Z1U_1019_4100XC.pdf", "https://www.boschtoolservice.com/us/en/bosch-pt/spareparts/4100xc-10-3601L13015"],
    "makita-rt0701c": ["https://cdn.makitatools.com/apps/cms/doc/prod/RT0/647d7eb3-3b81-48d3-b5c1-3ae0fe4e121d_RT0701C_IM.pdf", "https://cdn.makitatools.com/apps/cms/doc/prod/RT0/1a53392d-f910-408c-9f73-fbc7ed56d465_RT0701C_PB_Breakdown_RT0701C_8-13.pdf"],
  };
  for (const [slug, urls] of Object.entries(expected)) {
    const product = generated.products.find((item) => item.slug === slug);
    assert.ok(product, `${slug} must exist`);
    const sourceUrls = new Set(product.sources.map((source) => source.url));
    for (const url of urls) assert.ok(sourceUrls.has(url), `${slug} missing ${url}`);
  }
});
