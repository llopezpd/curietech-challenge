# CurieTech DW Challenge — Mule 4 Minimal Project

This repo packages the **inputs** and a **minimal Mule 4 project** to test CurieTech AI on a complex DataWeave task: *Order → Fulfillment Plan*.

## What’s included
- `src/main/resources/data/` — sample **orders.xml**, **inventory.csv**, **fx.json**, **bom.csv**
- `src/main/resources/dw/fulfillment-plan.dwl` — **skeleton** DW script with TODOs
- `src/main/mule/dw-challenge-flow.xml` — simple flow that loads inputs and runs the DW
- `src/test/munit/dw-challenge-test.xml` — MUnit test **scaffold** (ignored by default)
- `acceptance/criteria.md` — acceptance criteria & edge cases

## Quick start (Anypoint Studio)
1. **File ▶ Import... ▶ Maven ▶ Existing Maven Projects** → select project root.
2. Open `dw-challenge-flow.xml`. Run the flow to execute the DW skeleton.
3. Implement the DW in `dw/fulfillment-plan.dwl` (or ask CurieTech AI to generate it).
4. (Optional) Enable the MUnit test by removing `<munit:ignore/>` and run `mvn test`.

## CLI
```bash
mvn -q clean package
mvn -q test   # runs MUnit (ignored until you remove the ignore flag)
```

## Output
The DataWeave should emit **NDJSON** (one JSON per line). The scaffold currently outputs a placeholder so the project compiles until you implement the full logic.
