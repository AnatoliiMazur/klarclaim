# 001 — Domain: deductible and co-pay calculation (adults)

Status: Approved
Owner: Anatolii (business rules). `Money` written by hand; the rest by Claude, test-first (since 2026-12-06).
Milestone: W1 (30.11–06.12.2026)

## User story
As a **claims handler**, I want the system to calculate how much Musterkasse reimburses for a bill, so that every decision uses the same, tested rules (KVG deductible and co-pay) and I can explain the amount to the policyholder.

## Business rules (verify every number on Fedlex in W1 and record the article in docs/glossary.md)
- **Franchise (deductible)**: per calendar year, chosen by the adult: CHF 300 / 500 / 1'000 / 1'500 / 2'000 / 2'500. The insured pays bills 100% until the deductible is used up.
- **Selbstbehalt (co-pay)**: after the deductible, the insured pays **10%** of each bill, up to **CHF 700 per year** for adults.
- Payout = bill − deductible part − co-pay part.
- Money is CHF, `BigDecimal`, final payout rounded to **0.05** (5 Rappen), `RoundingMode.HALF_UP`.
- Year-to-date values (deductible used, co-pay paid) come from earlier approved claims of the same policy year.
- Out of this slice (W2): children (cap CHF 350, deductible 0–600), hospital contribution CHF 15/day, four-eyes.

## Acceptance criteria (hand-computed examples — copy them into parameterised tests)
| # | Deductible | Deductible already used | Co-pay already paid | Bill | Expected payout | Why |
|---|---|---|---|---|---|---|
| 1 | 1'500 | 480 | 0 | 480.00 | **0.00** | Whole bill goes to the open deductible (1'020 open before) |
| 2 | 1'500 | 960 | 0 | 1'200.00 | **594.00** | 540 finishes the deductible; 10% of 660 = 66 co-pay; 660 − 66 |
| 3 | 300 | 300 | 0 | 100.00 | **90.00** | Deductible used up; co-pay 10 |
| 4 | 300 | 300 | 695 | 100.00 | **95.00** | Only 5 co-pay left until the 700 cap |
| 5 | 300 | 300 | 700 | 100.00 | **100.00** | Co-pay cap reached — full reimbursement |
| 6 | 2'500 | 0 | 0 | 2'500.00 | **0.00** | Exactly fills the deductible |
| 7 | 300 | 300 | 0 | 33.33 | **30.00** | 10% of 33.33 = 3.333 → payout 29.997 → rounded to 0.05 = 30.00; co-pay part = 33.33 − 30.00 = 3.33 (co-pay absorbs the rounding, see Decision 1) |
| 8 | 300 | 0 | 0 | 10'000.00 | **9'000.00** | 300 finishes the deductible; 10% of 9'700 = 970, but capped at 700; 9'700 − 700 |

Given a policy with deductible D, deductible used U and co-pay paid P,
When a bill of amount A is calculated,
Then the payout, the deductible part and the co-pay part match the table, and deductible part + co-pay part + payout = A exactly (after rounding).

Negative cases:
- Bill amount ≤ 0 → `IllegalArgumentException` (or a domain exception) with a clear message.
- Deductible not in the allowed adult list → rejected when creating `CostShareRules`/policy.
- Money with more than 2 decimals (e.g. 33.333) → rejected when creating `Money` (Decision 2).
- Deductible used greater than the deductible (D 300, U 400) → rejected.
- Co-pay already paid greater than the adult cap (P 750, cap 700) → rejected.

## Decisions (owner, 30.11.2026)
1. **Rounding:** only the final payout is rounded to 0.05 (`HALF_UP`). The deductible part is exact; the co-pay part = bill − deductible part − rounded payout, so it absorbs the rounding difference and the three parts always add up to the bill.
2. **More than 2 decimals:** rejected, not normalised. A bill never has fractions of a Rappen, so it is an input error; silently fixing money is dangerous. The UI and the API (Bean Validation) also check it, but `Money` is the last line of defence. *Updated 06.12.2026:* trailing zeros do not count — `"33.330"` is the same amount as `33.33` and is accepted (only real fractions of a Rappen, like `33.333`, are rejected). This also matches Bean Validation `@Digits`, which ignores trailing zeros.
3. **Intermediate amounts** (e.g. 10% of 33.33 = 3.333): `Money` always holds exactly 2 decimals. The calculator does intermediate maths in plain `BigDecimal` and turns the result into `Money` only through rounding to 0.05. So every `Money` object is always valid, and `equals` is safe.
4. **Payout never exceeds what is left after the deductible** (06.12.2026): payout = min(rounded payout, bill − deductible part). Example: co-pay cap reached, bill 100.03 → rounded payout would be 100.05, so the payout is 100.03 and the co-pay part is 0.00. Without this rule the payout could be larger than the bill and the co-pay part negative. HALF_UP rounding (Decision 1) still applies whenever there is a co-pay.

| # | Deductible | Deductible already used | Co-pay already paid | Bill | Expected payout | Why |
|---|---|---|---|---|---|---|
| 9 | 300 | 300 | 700 | 100.03 | **100.03** | Cap reached; rounding would give 100.05 > bill, so Decision 4 limits it to 100.03 |
| 10 | 300 | 250 | 700 | 100.03 | **50.03** | 50 finishes the deductible; cap reached; 50.03 would round to 50.05 > 50.03 left, so 50.03 |

## Design (owner decides; suggestions only)
- `Money` (record wrapping BigDecimal, CHF only): `plus`, `minus`, `percent`, `min`, `roundTo5Rappen()`, `isZero`.
- `CostShareRules` (record): `id` (e.g. `KVG-2026.1`), `copayRate` 0.10, `copayCapAdult` 700.
- `ReimbursementCalculator.calculate(rules, deductible, deductibleUsed, copayPaid, bill)` → `ReimbursementBreakdown(deductiblePart, copayPart, payout, rulesetId)`.
- No Spring, no JPA, no static `now()`.

## Test list
- Domain: rows 1–10 as one `@ParameterizedTest` + negative cases (one test each); `Money` arithmetic and rounding tests (incl. `29.925 → 29.95`, a tie that tells HALF_UP from HALF_EVEN) and `"33.330"` accepted as `33.33`.
- Adapter / IT: none in this slice.
- PIT target on `claims.domain`: ≥ 70% (W2).

## Out of scope
Children, hospital days, persistence, REST, UI, multiple currencies.

## Open questions for the human
1. ~~Rounding: round only the final payout, or each part?~~ → answered, see Decision 1.
2. Does the co-pay cap count per policyholder per calendar year even if the deductible level changed mid-year? (Assume no mid-year change in MVP.)
3. `Money` accepts negative amounts (e.g. `-0.01`); `minus` may need them for intermediate results. A **bill** must be > 0 (negative cases above). Should `Money` itself forbid negatives, or only the calculator inputs? (Review of #2; current behaviour: negatives allowed.)
4. For the API slice: a maximum CHF amount / digit limit (`@Digits(integer=…, fraction=2)`)? Without it, inputs like `1E+100000000` reach `Money` and cost seconds of CPU. Decide in the REST spec.
