%dw 2.0
output application/json writePayloadAs: "lines", skipNullOn: "everywhere"
import * from dw::Crypto
ns o http://example.com/order
ns c http://example.com/common

// Inputs available via:
// payload           -> Orders XML (already read as XML)
// vars.fxJson       -> FX JSON (object with rates, e.g., { rates: { EUR: 1.08 } })
// vars.bomCsv       -> BOM rows (CSV parsed -> array of objects)
// vars.inventoryCsv -> Inventory rows (CSV parsed -> array of objects)
//
// TODOs (ask CurieTech AI to implement):
// 1) Merge duplicate SKUs (pre-BOM).
// 2) Expand bundle SKUs using BOM to component lines.
// 3) FEFO allocation across warehouses (split lines if needed).
// 4) Currency conversion to USD (banker's rounding).
// 5) Tax computation by taxCode (e.g., VAT19 -> 19%).
// 6) SLA from requested ship date vs now (timezone Europe/Berlin).
// 7) PII masking: emailHash = SHA-1(lowercase(email)).
// 8) Signature: SHA-256 over key fields (see criteria.md).
// 9) Edge cases: missing FX, partial allocation, ties, unknown tax.
//
// Helper ideas (to be implemented):
// fun toUSD(amount, ccy) = ...
/*
fun toUSD(amount, ccy) =
  if (ccy as String) == "USD"
  then amount
  else (amount / ((vars.fxJson.rates[(ccy as String)] default 1.0) as Number))
       as Number {format: "###.00", roundingMode: "HALF_EVEN"}
*/

---
// Placeholder output so the project compiles/runs.
// Replace entirely with the real implementation.
(
  payload.o#Orders.o#Order default [] map (ord, idx) -> {
    orderId: (ord.@id default "UNKNOWN"),
    note: "TODO: Implement fulfillment plan transformation"
  }
)
