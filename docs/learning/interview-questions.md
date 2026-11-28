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
