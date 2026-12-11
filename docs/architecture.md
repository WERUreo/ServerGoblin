# ServerGoblin Architecture

## Overview

ServerGoblin is designed around a separation of concerns, with core functionality remaining independent of any particular user interface, game server deployment mechanism, or external service.

The architecture favors simplicity, testability, maintainability, and incremental development over premature abstraction.

## Architectural Principles

### Separation of Concerns

Data collection, parsing, business logic, persistence, external integrations, and presentation should remain distinct responsibilities.

User interfaces consume the capabilities provided by the underlying application rather than implementing business logic themselves.

### UI Independence

Core functionality must be usable without a graphical interface.

The initial command-line interface will provide a simple means of exercising and validating functionality. Future interfaces should be able to reuse existing functionality without requiring significant changes to the core library.

### Testability

Components should be designed to support independent testing.

Protocols, dependency injection, and test fixtures should be introduced where appropriate to isolate external dependencies and provide predictable test environments.

Automated tests must not depend on access to a live production game server.

### Incremental Development

Development should begin with the simplest implementation that satisfies current requirements.

Additional abstractions, dependencies, and modules should be introduced when justified by actual requirements rather than anticipated future needs.

### Extensibility

Game-specific, overhaul-specific, and infrastructure-specific behavior should be isolated from general server management functionality where practical.

ServerGoblin is not intended to be a general-purpose game server management platform. Extensibility should support maintainability and potential future needs without unnecessarily increasing current complexity.

### Production Safety

Operations that modify a game server must prioritize data integrity, verification, and recoverability.

Potentially destructive operations should require appropriate validation and administrator approval.

Experimental functionality must be validated in a disposable test environment before being used against a production server.

### Observability and Diagnostics

ServerGoblin should provide meaningful insight into its own behavior as well as the behavior of the servers it manages.

Operations should expose appropriate status information, progress, errors, and diagnostic context.

Diagnostic information should be accessible independently of the graphical interface and must not expose sensitive information.

### Version Awareness

Game versions, overhaul versions, installed mods, and configuration compatibility must be considered when implementing game-specific functionality.

Behavior verified against one version must not automatically be assumed to apply to other versions.

## Initial Package Structure

ServerGoblin is organized as a Swift package containing the following targets:

| Target | Responsibility |
|---|---|
| ServerGoblinCore | Reusable domain models, business logic, and supporting functionality |
| ServerGoblinCLI | Command-line interface and application entry point |
| ServerGoblinCoreTests | Automated tests for core functionality |

Both the CLI and test targets depend on ServerGoblinCore. The core library does not depend on either target.

## Technology

- Swift
- Swift Package Manager
- Swift Testing

Initial development takes place on macOS, with Linux compatibility as a deployment objective.

Additional technologies and dependencies will be evaluated and introduced as requirements emerge.

## Future Architectural Considerations

Potential future components include:

- Application and API services
- Web-based management interface
- Native SwiftUI interfaces
- Game-specific adapters
- Docker integration
- Monitoring and telemetry integration
- External notification services

These represent potential directions rather than committed architectural requirements.

## Architectural Decision Records

Significant architectural decisions should be documented with their context, rationale, alternatives considered, and consequences as the project evolves.