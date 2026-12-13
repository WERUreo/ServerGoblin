# ServerGoblin Architecture

## Overview

ServerGoblin is designed around a separation of concerns, with core functionality remaining independent of any particular user interface, game server deployment mechanism, or external service.

The architecture favors simplicity, testability, maintainability, and incremental development over premature abstraction.

Initial development prioritizes read-only observability and diagnostics. Server management capabilities will be introduced after establishing a reliable foundation for understanding server behavior.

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

### Evidence Integrity

Original diagnostic evidence should be preserved independently of derived interpretations.

Verified findings, observed correlations, and unconfirmed hypotheses must remain distinguishable.

Missing or incomplete evidence must be represented explicitly rather than silently replaced with assumptions.

## Conceptual Architecture

The architecture consists of the following logical responsibilities. These boundaries do not necessarily represent separate processes, services, or Swift package targets.

### Data Collection and Source Adapters

Source adapters provide access to information from:

- Game server logs.
- Game and mod metadata.
- Server configuration files.
- Docker and Docker Compose.
- Prometheus telemetry.
- Operating system diagnostics.
- Game console interfaces, where appropriate.
- World metadata and spatial information.

Adapters should isolate source-specific behavior from the remainder of the application.

Initial development will focus on offline analysis of previously collected evidence before introducing continuous collection.

### Parsing and Normalization

Parsers transform source-specific information into structured domain models and events.

Parsing should account for game and overhaul versions, preserve source provenance, and handle malformed or unrecognized input without unnecessarily interrupting collection.

Authentication, session, and authorization events should retain operation context and outcomes. Log severity alone must not determine diagnostic severity; subsequent successful outcomes may clarify apparently severe messages.

Unrecognized information should remain available for future analysis where practical.

### Persistence and Evidence Storage

Persistent storage should support historical queries, incident reconstruction, collection checkpoints, and diagnostic analysis.

Health observations, dependency history, incident state, and notification state should persist across restarts and remain associated with their original runtime context.

Original evidence and normalized records serve different purposes and should be managed accordingly.

A lightweight relational database, such as SQLite, is a candidate for structured persistence. The database technology and supporting dependencies have not yet been selected.

Raw evidence may be retained separately in filesystem-based storage.

Retention policies should account for available storage, diagnostic usefulness, and privacy requirements.

### Application Services

Shared application services provide capabilities such as:

- Server discovery and multidimensional status queries.
- External dependency status and health history.
- Historical log searches.
- Configuration and version inventories.
- Performance history.
- Player session queries.
- Incident detection and reconstruction.
- Evidence correlation.
- Diagnostic report generation.
- Server management operations in later milestones.

Business logic should remain reusable across the CLI, future graphical interfaces, external integrations, and MCP tools.

### Presentation and Integration

Presentation and integration layers consume shared application services.

Potential consumers include:

- Command-line interfaces.
- Native SwiftUI interfaces.
- Web-based interfaces.
- MCP servers.
- Prometheus exporters.
- Discord notification integrations.
- Diagnostic report and evidence export tools.

These consumers should not independently implement core diagnostic or management logic.

## Domain Identity and Versioning

The following concepts must remain distinct:

| Concept | Responsibility |
|---|---|
| Logical server | Persistent identity of the managed game server |
| Deployment | A particular installation and configuration of a server |
| Container instance | Identity of an individual container |
| Runtime session | An individual execution of the game server process |
| World | Identity of the game world associated with events and sessions |

A container may contain multiple runtime sessions, and a deployment may contain multiple historical container instances.

Historical information must remain associated with its original context even after a container is removed or a deployment is updated.

Version information should distinguish:

- Base game version and build.
- Overhaul release version.
- Developer-provided release designation.
- Individual mod versions.
- Configuration compatibility.
- Parser version, where relevant.

Installed mods should support classification as overhaul components, supplemental mods, or unclassified components.

Classification must not be inferred solely from naming conventions.

## Continuous Collection

Continuous collection should operate independently of graphical interfaces and the lifecycle of the monitored game server.

The collector should remain capable of preserving evidence when the game server terminates unexpectedly.

Collection should account for:

- Log rotation, truncation, and replacement.
- Partial log records.
- Collection interruptions.
- Persistent checkpoints and resumable imports.
- Duplicate records and evaluation timestamps.
- Missing measurements and evidence gaps.
- Container replacement and runtime session boundaries.

Collection and diagnostic processing should impose minimal resource overhead on the monitored host. Resource consumption should be measured as these capabilities are introduced.

The exact collector deployment model remains to be determined.

## Diagnostic Data Model

Normalized diagnostic records should retain sufficient context to support historical analysis and reproducibility.

Relevant context may include:

- Logical server, deployment, container, and runtime session identities.
- Event timestamps and collection timestamps.
- In-game time, where applicable.
- Game and overhaul versions.
- Event categories and structured payloads.
- Dependency, subsystem, operation, outcome, error code, correlation identifier, and affected capability, where applicable.
- Source identifiers and original record locations.
- Parser versions.
- World identities and spatial coordinates.

Timestamp semantics and measurement units must remain explicit.

Game-managed heap measurements, process resident memory, container resident memory, container working set, and configured memory limits must not be treated as interchangeable measurements.

Cumulative counters must be distinguished from calculated rates.

## Monitoring and Telemetry

ServerGoblin should complement existing infrastructure monitoring rather than duplicate it unnecessarily.

Prometheus and Grafana will continue to provide infrastructure telemetry, dashboards, and alerting.

ServerGoblin will focus on game-specific diagnostics and correlations that are difficult to obtain from infrastructure metrics alone.

Capabilities should include historical telemetry retrieval, log-derived game metrics, and selected diagnostic context associated with incidents.

Historical queries should be bounded and partitioned when necessary. Missing data and duplicate timestamps must be handled explicitly.

Game-specific metrics may be exposed to Prometheus where appropriate.

## Application Health Assessment

Health assessments must distinguish infrastructure availability, container and process execution, game application functionality, external dependency functionality, and player accessibility. A running process does not establish application readiness or player accessibility.

Each dimension should retain supporting evidence, observation timestamps, freshness, affected capabilities, and uncertainty. Assessments should distinguish healthy, starting, degraded, unavailable, offline, and unknown conditions where applicable. Exact state representations remain an implementation decision. Missing or stale evidence must not imply healthy operation.

### External Dependencies

External services such as Epic Online Services and Steam should be assessed independently. Observations should distinguish authentication, token renewal, session registration, and authorization operations, retaining outcomes, error codes, HTTP status, and correlation identifiers where available.

Expected periodic successes and missing expected events should inform degradation detection. Expectations must be configurable and account for collection gaps and runtime boundaries.

Locally observed dependency failures must remain distinct from independently verified provider-wide service status.

## Incident Detection and Correlation

Incident analysis should combine relevant evidence from game logs, resource measurements, container lifecycle information, operating system diagnostics, and player activity.

The application should distinguish planned operations from unexpected terminations wherever the available evidence permits.

A single exit code or resource measurement should not automatically establish an incident's underlying cause.

Diagnostic findings should retain references to supporting evidence.

Temporal correlation should be presented as correlation rather than proof of causation.

Incomplete incident histories should remain identifiable as incomplete.

Incident detection must include application degradation as well as crashes and resource exhaustion. Repeated related failures should contribute to an existing incident rather than create independent incidents for every error.

Incident histories should distinguish initial observed failure, detection, persistent degradation, confirmed player impact, remediation attempts, and verified recovery. Not every incident will include every stage. Transient failures should be distinguishable from persistent degradation, and player impact must not be inferred solely from dependency errors.

Recovery requires positive evidence of restored affected functionality. A restart, silence in logs, or a collection interruption is not sufficient evidence of recovery. Incident state and evidence must survive collector and game server restarts.

### Alerting

Alerting should support configurable thresholds, deduplication, escalation, cooldowns, reminders, and verified recovery notifications. Existing Prometheus, Grafana, and Discord notification infrastructure should be reused where practical. Exported metric labels must have bounded cardinality and exclude sensitive identifiers.

Detection and notification must remain separate from remediation. Automatic restarts or other remediation require an explicitly authorized administrator policy; authentication controls must not be bypassed.

### Operational Readiness and Recovery

Later server management workflows should verify application readiness and affected functionality after administrative operations, including updates and rollback. Authentication, application readiness, and player accessibility should be assessed separately. Verification must distinguish success, failure, and insufficient evidence, and must not trigger uncontrolled remediation loops.

Read-only recovery observation belongs to continuous observability; administrative recovery workflows belong to later management milestones.

## Visualization and Spatial Analysis

Diagnostic visualization should consume normalized datasets provided by shared application services.

The read-only diagnostics MVP should include:

- Correlated performance graphs.
- Incident and application health timelines.
- Error frequency graphs grouped by subsystem and error type, with time filtering and alignment to incident and player activity.
- Player activity overlays.
- Basic coordinate-based event visualization.

Reliability measurements may include time to detection, notification, remediation, and verified recovery, recurrence, and player impact duration when sufficient evidence exists. Unknown boundaries must remain explicit.

Graphs should preserve measurement units, timestamp alignment, and missing-data semantics.

Spatial records should retain world identity and coordinate conventions.

Advanced spatial analysis, POI association, heatmaps, event playback, and potential MapGoblin integration may be introduced later.

MapGoblin and ServerGoblin remain independent projects. Shared libraries should be introduced only when justified by demonstrated reuse.

## Diagnostic Exports

ServerGoblin should support both human-readable diagnostic reports and structured evidence exports.

Exports should provide relevant diagnostic context, source provenance, timestamps, version information, and known limitations.

Incident exports should include relevant health transitions, dependency observations, escalation history, and recovery evidence, with uncertainty and evidence gaps documented.

Sensitive information must be identified and redacted before evidence is shared externally.

Export capabilities should remain available through the CLI independently of future graphical interfaces.

## MCP Integration

A read-only Model Context Protocol integration is planned for AI-assisted diagnostics.

MCP tools should consume the same application services used by other interfaces.

Potential capabilities include multidimensional server status, dependency status, historical log searches, performance history, player sessions, generalized incident history with filters, incident reports, incident comparisons, and operation history.

MCP access must be authenticated, explicitly scoped, auditable, and bounded.

The integration must not provide unrestricted access to shell commands, filesystems, Docker operations, game console commands, credentials, or server management operations.

Read-only restrictions should be enforced by the underlying service and permission boundaries, not solely by tool descriptions.

Diagnostic content received from external sources must be treated as untrusted data.

Connectivity, transport, authentication, and deployment mechanisms require further investigation.

## Testing and Evidence Handling

Swift Testing will be used for automated testing.

Tests should cover parsing, version compatibility, malformed input, collection resilience, persistence, correlation, spatial data, and security boundaries as these capabilities are introduced.

Real-world diagnostic evidence should inform development and test fixture design.

Original production evidence must remain private and outside the public repository.

Sanitized derivatives and synthetic fixtures may be committed to the repository when appropriate.

Fixtures should preserve relevant behavior, expected results, version context, and documented limitations without exposing sensitive server or player information.

Application health regression fixtures should include sanitized INC-003 evidence covering successful periodic renewals, token renewal failure, recurring authentication errors, rejected player access despite successful Steam authentication, graceful restart, contextual error messages followed by successful login, registration, authorization, and player spawn. Synthetic cases should cover transient failures, no player activity, healthy public provider status with local failure, unsuccessful restart, verified recovery, evidence gaps, duplicate and out-of-order events, and consistent redaction.

Integration tests should use isolated or disposable environments.

## Initial Package Structure

ServerGoblin is organized as a Swift package containing the following targets:

| Target | Responsibility |
|---|---|
| ServerGoblinCore | Reusable domain models, business logic, and supporting functionality |
| ServerGoblinCLI | Command-line interface and application entry point |
| ServerGoblinCoreTests | Automated tests for core functionality |

Both the CLI and test targets depend on ServerGoblinCore. The core library does not depend on either target.

Additional targets may be introduced when justified by actual implementation requirements.

## Technology

- Swift
- Swift Package Manager
- Swift Testing

Initial development takes place on macOS, with Linux compatibility as a deployment objective.

Additional technologies and dependencies will be evaluated and introduced as requirements emerge.

## Architectural Evolution

Architecture will evolve alongside the development roadmap.

- M0 establishes the project foundation.
- M1 introduces discovery and offline analysis, health domain models, and authentication event parsing.
- M2 introduces continuous observability and persistent history, dependency tracking, persistent degradation detection, and alerting.
- M3 introduces incident diagnostics and visualization, health timelines, reliability analysis, and evidence exports.
- M4 introduces server lifecycle and recovery operations, including readiness and functional recovery verification.
- M5 introduces update management, including post-update health verification and rollback.

The read-only diagnostics MVP concludes with M3. The initial server management MVP concludes with M5.

Technical investigations, including MCP connectivity research, may occur earlier when they inform architectural decisions.

## Architectural Decision Records

Significant architectural decisions should be documented with their context, rationale, alternatives considered, and consequences as the project evolves.

Proposed technologies and implementation approaches must remain distinguishable from accepted architectural decisions.
