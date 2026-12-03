# Converting Instructions into Enforceable Rules

| AI instruction | Enforcement mechanism | Implemented in | Status |
|---|---|---|---|
| Respect module boundaries | NetArchTest or ArchUnitNET | [architecture-tests](architecture-tests/) | Starter |
| Follow .NET coding standards | Roslyn analyzers, `.editorconfig` | Project build | TODO |
| Follow Angular standards | ESLint | Project lint step | TODO |
| Prevent cross-tenant access | Integration tests | Project test suite | TODO |
| Do not commit credentials | Secret scanning | Git platform / pipeline | TODO |
| Preserve API compatibility | Contract and compatibility tests | Pipeline | TODO |
| Avoid insecure dependencies | Dependency scanning | Pipeline | TODO |
| Do not bypass reviews | Git branch protection | Git platform | TODO |
| Verify business behaviour | Acceptance and regression tests | Pipeline | TODO |

When adding a rule to a standard or `AGENTS.md`, add a row here and point to how it is enforced — or state why it cannot be automated.
