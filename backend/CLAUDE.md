# Backend rules (loaded when working in backend/)

Stack: Java 25 (Temurin), Spring Boot 4.2.x, Maven wrapper, PostgreSQL 18 + pgvector, Flyway, Spring Security 7 (OAuth2 resource server, lambda DSL), JUnit 6 + AssertJ, Testcontainers 2.x, ArchUnit, PIT.

## Package layout
`ch.klarclaim.<module>.domain` — pure Java, test-first (red `test:` commit before code). No Spring/JPA/Jackson imports.
`ch.klarclaim.<module>.application` — use cases (plain classes), port interfaces (`*Port`, `*Repository`).
`ch.klarclaim.<module>.adapter.in.web` — controllers + request/response records.
`ch.klarclaim.<module>.adapter.out.<tech>` — JPA entities + mappers, JDBC, Claude, embeddings.

## Rules
- JPA entities are NOT domain objects. Map at the adapter boundary.
- Money: `Money` value object (BigDecimal, CHF, `RoundingMode.HALF_UP` to 0.05). Never `double`/`float`.
- Time: inject `java.time.Clock`; never call `LocalDate.now()` without a clock.
- Errors: throw domain exceptions; translate to RFC 9457 `ProblemDetail` with a stable `code` in one `@RestControllerAdvice`.
- Security: `@PreAuthorize` on controllers; ownership and four-eyes checks inside application services (UI checks are UX only).
- Optimistic locking: `@Version` on claim; client sends `expectedVersion`; conflict → 409.
- Flyway: never edit an applied `V*.sql`. Two DB roles: `klarclaim_owner` (migrations), `klarclaim_app` (runtime; INSERT/SELECT only on `claim_event`).
- Integration tests: Testcontainers with real Postgres (no H2). Name `*IT.java`.
- Explain any annotation or Spring "magic" you introduce in one plain-English sentence in your summary.
