# Angular Engineering Standards

**Owner:** Senior Angular Developer
**Status:** Draft — capture existing team conventions before adding new rules

Use **MUST** for rules, **SHOULD** for recommendations. For each rule that can be automated, add the enforcement mechanism.

## Project structure

- TODO: feature folder layout, shared/core modules or standalone components.

## Components

- TODO: standalone components, change detection strategy, signals usage, smart vs presentational components.

## State and data access

- TODO: services, HTTP interceptors, state management approach.
- API clients SHOULD be generated from OpenAPI contracts where practical.

## Styling and accessibility

- TODO: styling approach, design system, accessibility requirements (WCAG level).

## Security

- No secrets in front-end code; rely on Angular sanitization; avoid `bypassSecurityTrust*` unless reviewed.

## Testing

- Unit tests for components and services; end-to-end tests with Playwright (see [testing standards](testing-standards.md)).

## Enforcement

| Rule | Mechanism |
|---|---|
| Angular standards | ESLint (angular-eslint) |
| Formatting | Prettier (TODO: confirm) |
