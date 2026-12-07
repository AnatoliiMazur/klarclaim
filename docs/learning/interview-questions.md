# Interview questions about my own code

The `tutor` agent appends 5 questions after each slice. I answer them aloud in English (2-minute voice memo) before merging, and mark weak answers with ⚠️ to repeat in `/interview-drill`.

## Prepared in advance
- Why a modular monolith and not microservices?
- Why `BigDecimal` and not `double`? How do you round to 5 Rappen?
- How does the JWT from Keycloak reach Spring, and how are roles mapped?
- PKCE in a SPA vs the BFF pattern — trade-offs?
- Optimistic vs pessimistic locking — why optimistic here?
- How is the four-eyes rule enforced, and why also in the database?
- What happens if the Claude API is down or too expensive?
- How do you prevent prompt injection from retrieved documents?
- How do you know your RAG answers are good? How do you know the eval itself is right?
- What would change for a real Swiss insurer (data residency, FADP/nDSG, FINMA, on-prem LLM, Entra ID SSO, TARDOC tariffs)?

## 2026-12-08 — PR #2 Money follow-ups

1. **Why do you call `stripTrailingZeros()` before you check `scale()`?**
   `scale()` counts the digits after the point as they were written, so `"33.330"` has scale 3. But `33.330` is the same amount as `33.33`, so rejecting it would be wrong. `stripTrailingZeros()` removes the zeros that carry no value, and then I count the real decimals. This also matches Bean Validation `@Digits`, which ignores trailing zeros too.

2. **After the check you call `setScale(2)` with no rounding mode. Can it throw an `ArithmeticException`?**
   No. `setScale` without a rounding mode throws only if it must drop a non-zero digit. The check before it guarantees there are at most 2 real decimals, so going to scale 2 only adds or removes zeros. The order matters: if someone moved `setScale(2)` above the check, the constructor could fail with the wrong exception.

3. **What is the difference between `HALF_UP` and `HALF_EVEN`, and how does your test prove you use `HALF_UP`?**
   On an exact tie, `HALF_UP` always goes up; `HALF_EVEN` (banker's rounding) goes to the nearest even number. I round in steps of 5 Rappen, so 29.925 / 0.05 = 598.5: `HALF_UP` gives 599 (29.95), `HALF_EVEN` gives 598 (29.90). The old row 29.975 gives 599.5, and both modes round it to 600, so it could not tell them apart. A good test needs an input where the wrong implementation gives a different result.

4. **One test commit had a red test and a row that was already green. Is that still test-first?**
   Yes. The trailing-zeros test was red and drove the fix. The 29.925 row is a characterization test: it pins behaviour that already works, so a future change to `HALF_EVEN` fails the build. Without this row, nobody would notice if the rounding mode changed. I wrote the reason in the commit message so the reviewer knows the green row is on purpose.

5. **Why reject `"33.333"` instead of rounding it? Is this a security or safety question?**
   A medical bill never has fractions of a Rappen, so `33.333` is an input error. Silently rounding money hides bugs and can move money in the wrong direction without anyone noticing. `Money` is the last line of defence; the API and UI validate earlier, but the domain must stay correct even if they are bypassed. The test `33.3330` makes sure that stripping zeros does not open a hole for real fractions.
