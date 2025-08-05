# Acceptance Criteria — Fulfillment Plan DW

## Functional
1. **Merge duplicates** by SKU before BOM expansion.
2. **Expand bundles** using BOM into component lines (`requestedQty = qty * component_qty`).
3. **FEFO allocation** across warehouses with possible **splits**; record `earliestExpiry` per split.
4. **Currency conversion** to USD using `fxJson.rates`, round with **HALF_EVEN** to 2 decimals.
5. **Tax**: `VAT19` = 19% of `unitPriceUSD * allocatedQty`, rounded to 2 decimals.
6. **SLA**: `EXPRESS` if `RequestedShipDate - now < 24h` (Europe/Berlin); else `STANDARD`.
7. **PII masking**: `emailHash = SHA-1(lowercase(email))`.
8. **Signature**: SHA-256 over `orderId|lineNo|finalSku|allocatedQty|warehouse|unitPriceUSD|taxAmountUSD` (hex).
9. **Stable lineNo** from original line order; splits share the same lineNo.

## Edge cases
- Partial allocation (insufficient stock) — output only non-zero splits.
- FEFO ties — break by warehouse name (lexicographically).
- Missing FX rate — fallback rate 1.0, add `fxFallback:true` to records.
- Missing email — `emailHash:null`.
- Unknown tax code — `taxAmountUSD:0` + `warnings:["UNKNOWN_TAX"]`.

## Performance
- Handle 10k+ order lines without OOM; prefer streaming/folds over large in-memory maps.

## Output
- **NDJSON** one JSON object per line with fields: `orderId,lineNo,originalSku,finalSku,allocatedQty,warehouse,unitPriceUSD,taxAmountUSD,shipSLA,earliestExpiry,pii,emailHash?,sig,warnings?`.
