---
paths:
  - "backend/src/main/java/**/adapter/in/web/**/*.java"
---

# REST API conventions (loaded only when editing controllers)

- Base path `/api`. JSON. Resource nouns in plural (`/api/claims/{id}`), actions as sub-resources (`POST /api/claims/{id}/decision`).
- Request/response bodies are Java `record`s in the same package as the controller; validate with Bean Validation (`@Valid`, `@NotNull`, `@Positive`, `@Size`).
- Create → `201 Created` + `Location` header. Invalid input → 400. Not found or not yours → 404 (do not leak existence). Forbidden by role or four-eyes → 403. Version conflict or invalid transition → 409.
- Errors are RFC 9457 `ProblemDetail` with a stable `code` property (e.g. `CLAIM_VERSION_CONFLICT`, `FOUR_EYES_REQUIRED`) that the UI translates.
- Every endpoint has `@PreAuthorize` with an explicit role. Ownership is checked in the application service, not only in the controller.
- Pagination: `?page=0&size=20`, response includes `totalElements`.
- Keep controllers thin: map → call one use case → map. No business logic, no JPA here.
- Document with springdoc annotations only where the defaults are unclear; the generated OpenAPI drives the Angular client.
