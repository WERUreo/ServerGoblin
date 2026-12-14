# Testing and Fixture Conventions

## Testing framework

Use Swift Testing (`import Testing`, `@Test`, `#expect`, and `#require`). Develop tests alongside implementation, favoring test-first development where practical. Run `swift test` before completing implementation issues. Maintain macOS and Linux compatibility and record any platform verification limitations.

## Directory organization

Organize tests by corresponding core functionality. Add directories as needed rather than creating empty scaffolding.

```text
Tests/
  ServerGoblinCoreTests/
    Discovery/
    Observability/
    Health/
    Fixtures/
      Synthetic/
      Sanitized/
```

Declare fixture resources in Package.swift when needed and resolve them through Bundle.module rather than machine-specific paths.

## Test fixtures

- Synthetic fixtures cover controlled inputs, edge cases, and failure scenarios.
- Sanitized fixtures support regression tests based on actual server evidence.
- Private originals remain outside the public repository and are never committed.

Document fixture provenance, relevant software versions, sanitization, expected results, and known limitations. Remove secrets and identifying information while preserving relationships needed for assertions. Keep expected results independent of the implementation under test.

## Test reliability

Automated tests must not require a production game server, live Docker, Prometheus, Discord, Steam or EOS services, machine-specific paths, real credentials or player identities, or uncontrolled timing or execution order. Use isolated inputs and controlled substitutes where appropriate.

## Definition of done

An implementation issue is complete when its acceptance criteria are satisfied, relevant automated tests pass, applicable documentation is updated, and known limitations are recorded.

No additional testing framework, CI pipeline, or fixture-generation infrastructure is required at this stage.
