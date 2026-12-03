# Architecture Tests

Turn "respect module boundaries" from an instruction into a failing test.

- [ArchitectureTests.cs](ArchitectureTests.cs) — NetArchTest starter (xUnit). Replace namespaces with the project's.
- Alternative: ArchUnitNET for richer rules.

Add to a test project:

```bash
dotnet add package NetArchTest.Rules
```

Document each rule in the project's `docs/engineering/architecture.md` under *Module boundaries*.
