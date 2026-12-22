# DEWALT DCW600B trust refresh — 2026-12-22

## Scope

The evidence boundary is the current United States DCW600B tool-only 20V MAX XR brushless compact router package with fixed base and wrench; the product page says the battery and charger are sold separately.[1]

## Findings

DEWALT’s current product page identifies DCW600B as the tool-only compact router, lists a fixed base and wrench, and documents variable-speed control, dual LEDs, soft start, full-time electronic feedback, and an electronic brake.[1] The current Type 1 manual specifies seven settings from approximately 16,000 to 25,500 RPM and a 1/4-inch collet.[6]

The exact DCW600B-CA Type 1 ServiceNet payload contains 46 distinct service-part rows.[2] All 46 carry an `inStock` status, but only 37 expose a positive numeric stock level; nine expose stock level zero, 45 are marked purchasable with a price, and the depth adjuster is marked non-purchasable with no price.[2] The catalog includes a motor-and-switch assembly, collet assembly, housings, LED light, height adjuster, and base assembly, but its internally inconsistent status fields do not prove successful checkout, continued supply, complete revision coverage, or future availability.[2]

The manual documents owner tasks including bit and collet changes, fixed-base and depth adjustments, weekly dry-air vent cleaning, dry-cloth cleaning, and waxing the motor and base.[6] It routes internal repairs, maintenance, and adjustment to DEWALT factory or authorized service, so it is an operating and maintenance manual rather than a component-level owner repair manual.[6]

The exact product page still states a three-year limited warranty, one year of free service, and a 90-day satisfaction guarantee.[1] DEWALT’s current warranty terms limit coverage to the original end-user purchaser, may require proof of purchase, tie coverage to DEWALT or an authorized seller unless law prohibits that restriction, exclude normal wear and tool abuse, and exclude accessories or damage after repairs made or attempted by others.[5]

Owner evidence remains one bounded shared-shop report rather than representative lifespan data.[3] The shop discussion says the router was used frequently, was believed to be more than five years old, and ended with a spindle that would not turn and difficult disassembly; it does not establish purchase date, controlled workload, maintenance history, repair cost, or a population failure rate.[3]

A case-insensitive scan of the current 10,196-row downloadable CPSC listing returned no exact `DCW600B`, `DCW600`, `B07KSRTDML`, or `DEWALT router` text match.[8] This bounded scan is not safety clearance and does not replace serial-number, incident, or future-recall review.[8]

The current Amazon text readback identifies ASIN `B07KSRTDML` as the DEWALT DCW600B tool-only router.[4] The exact tagged destination can therefore advance to December 22, 2026 without publishing Amazon price, rating, seller, or availability claims.[4]

## Editorial decision

Refresh the existing structured T2 record with the exact package boundary, the internally inconsistent 46-row ServiceNet snapshot, current owner-maintenance and authorized-service boundaries, current authorized-seller warranty conditions, the bounded CPSC scan, and the current exact Amazon identity.[1][2][4]

Keep the recommendation neutral. Representative service life, failure frequency, annual maintenance cost, complete repair economics, current street price, and a Buy-It-for-Life recommendation remain unverified.[2][3]

Do not publish or restore an article. Existing repository evidence does not establish lawful reusable exact-DCW600B photograph rights, and this structured-record refresh does not create a text-first workaround.

## Sources

[1] https://www.dewalt.com/en-us/product/dcw600b/20v-max-xr-brushless-cordless-compact-router-tool-only — DEWALT DCW600B official product page
    > "The 20V MAX* XR® cordless compact router provides power like a corded compact router while providing the convenience of a cordless tool."
    > "3 Year Limited Warranty, 1 Year Free Service, 90 Days Satisfaction Guaranteed"
[2] https://www.toolservicenet.com/en/Dewalt/WOODWORKING/ROUTERS/p/DCW600B-CA_1 — DEWALT ServiceNet DCW600B-CA Type 1 parts catalog
    > ""description":"MOTOR & SWITCH SA""
[3] https://yo.asmbly.org/t/compact-router-broken-replacement/15448 — Asmbly shared-shop DCW600 failure report
    > "The DCW600 is not working and I believe should be replaced. Spindle doesn’t turn at all even manually, extremely difficult to disassemble (more than it should be), and it is from ATXHS days (guessing more than 5 years)."
[4] https://r.jina.ai/http://www.amazon.com/dp/B07KSRTDML — Amazon DCW600B route text mirror
    > "Title: DEWALT 20V Max XR Cordless Router, Brushless, Tool Only (DCW600B) - Amazon.com"
[5] https://www.dewalt.com/support/warranty — DEWALT warranty support
    > "This warranty is extended only to the original end-user purchaser of the product."
    > "This warranty does not cover part failure due to normal wear or tool abuse."
    > "Because DEWALT cannot control the quality of products sold by unauthorized sellers, this warranty applies only if the product was purchased from DEWALT or a DEWALT authorized seller, unless otherwise prohibited by law."
[6] https://assets.dewalt.com/GLOBALBOM/QU/DCW600B/1/Instruction_Manual/EN/NA115327_DCW600_JUL22.pdf — DEWALT DCW600 Type 1 instruction manual NA115327
    > "This router is equipped with a variable speed dial 4 with 7 speeds between 16000 and 25500 RPM."
    > "Blow dirt and dust out of all air vents with clean, dry air at least once a week."
    > "Use a dry cloth. Never let any liquid get inside the tool; never immerse any part of the tool into a liquid."
[8] https://www.cpsc.gov/s3fs-public/recall-data/recalls_recall_listing.csv — CPSC recall listing CSV
    > ""Recall Number","Product Safety Warning Number",Date,"Product Safety Warning Date","Recall Heading","Name of product",Description,"Hazard Description","Consumer Action","Original Product Safety Warning Announcement","Remedy Type",Units,Incidents,Remedy,"Sold At Label","Sold At",Importers,Manufacturers,Distributors,"Manufactured In","Custom Label","Custom Field""
