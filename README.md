# ServerGoblin

A personal game server observability, diagnostics, and management tool written in Swift, initially focused on a dedicated 7 Days to Die server running The Hollow overhaul.

## Motivation

ServerGoblin grew out of my first experience hosting and maintaining a dedicated game server. What started as an effort to provide a shared world for friends quickly introduced me to the challenges of server administration, configuration management, monitoring, backups, and game and mod updates.

As I worked through these challenges, ideas for simplifying the process naturally started to emerge.

Investigating server performance issues and an out-of-memory crash also highlighted the difficulty of manually correlating game logs, container metrics, operating system diagnostics, and player activity. Understanding what happened often required gathering information from several independent sources.

A subsequent authentication failure involving Epic Online Services revealed another important challenge: a game server can remain operational at the infrastructure level while players are unable to connect. Detecting this kind of application-level degradation requires more than traditional infrastructure monitoring.

The natural progression to doing hard things is to create something to make the hard things easier.

ServerGoblin is my attempt to do exactly that.

## Project Goals

- Simplify routine game server administration.
- Provide meaningful insight into server health, performance, and activity.
- Preserve historical diagnostic information across server restarts, updates, and container replacements.
- Correlate information from multiple sources to assist with troubleshooting.
- Make backups, updates, and recovery safer and easier to manage.
- Reduce repetitive manual tasks.
- Build a reliable, testable foundation that is independent of any particular user interface.

## Project Scope

ServerGoblin is primarily a personal project designed around the needs of my own game server and homelab environment.

There are currently no plans to develop it into a commercial product or compete with existing game server management platforms. However, architectural decisions will favor maintainability and extensibility so that the project can evolve naturally if my needs change.

Development will initially focus on read-only observability and diagnostics before introducing capabilities that modify server state.

## Planned Capabilities

### Observability and Diagnostics

- Server discovery and version-aware configuration and mod inventories.
- Historical and continuous game log collection.
- Server health and performance monitoring.
- Multidimensional application health and player accessibility monitoring.
- External dependency and authentication monitoring.
- Persistent application degradation detection.
- Incident escalation, notification deduplication, and recovery tracking.
- Application health timelines and error frequency graphs.
- Player activity and session tracking.
- Crash and out-of-memory incident detection.
- Correlation of game events, system diagnostics, and resource utilization.
- Performance graphs and incident timelines.
- Basic spatial visualization of game events.
- Human-readable diagnostic reports and structured evidence exports.
- Integration with existing Prometheus and Grafana monitoring infrastructure.

### Server Management

- Server startup, graceful shutdown, and restart operations.
- Application readiness and functional recovery verification following server operations.
- Backup creation, verification, and recovery.
- Game and mod update planning and verification.
- Rollback and recovery workflows.
- Discord notifications for server operations.

### Future Exploration

- Read-only Model Context Protocol (MCP) integration for AI-assisted diagnostics.
- Additional graphical and web-based interfaces.
- Advanced spatial analysis and potential integration with MapGoblin.
- Player and configuration management.
- Blood Moon scheduling and management.

These capabilities represent the project's intended direction rather than currently implemented functionality.

## Why Swift?

Swift is the language I know best and enjoy working with. As an iOS engineer, I also want to continue exploring what Swift can accomplish beyond traditional Apple platform development.

Like my other personal development projects, ServerGoblin provides an opportunity to keep my technical skills sharp, explore new technologies, reinforce software engineering fundamentals, and build a portfolio of work that reflects my experience and interests as I work toward returning to professional Swift development.

## Architecture

ServerGoblin follows a separation-of-concerns approach, keeping core functionality independent of its presentation layer.

Initial development will focus on a reusable Swift library and a command-line interface, with Linux and macOS compatibility as development objectives.

Evidence collection, parsing, persistence, diagnostic analysis, and server operations will be separated from presentation and integration layers. Continuous collection should operate independently of any graphical interface and the lifecycle of the monitored game server.

Existing infrastructure monitoring tools will be complemented rather than replaced by ServerGoblin's game-specific diagnostic capabilities.

Additional interfaces and integrations may be introduced as the project matures.

## Development Roadmap

| Milestone | Focus |
|---|---|
| M0 | Project Foundation |
| M1 | Discovery and Offline Analysis |
| M2 | Continuous Observability |
| M3 | Incident Diagnostics |
| M4 | Server Lifecycle and Recovery |
| M5 | Update Management |

Completion of M3 will establish the initial read-only diagnostics MVP.

Completion of M5 will establish the initial server management MVP.

Technical investigations into future integrations may occur earlier when they inform architectural decisions.

## Development Principles

- Prioritize observation and understanding before automation.
- Distinguish a running server from a healthy, accessible service.
- Evaluate application errors in the context of their operations and outcomes.
- Require positive evidence of recovery rather than relying on the absence of errors.
- Require explicit administrator approval for automated remediation policies.
- Distinguish verified findings from correlations and hypotheses.
- Preserve evidence and its source provenance.
- Treat game, overhaul, and mod versions as important diagnostic context.
- Protect sensitive server and player information.
- Use sanitized real-world evidence and synthetic fixtures for automated testing.
- Avoid requiring access to production infrastructure for automated tests.
- Introduce dependencies and architectural complexity only when justified.
- Develop incrementally, with an emphasis on reliability, maintainability, and understanding.

## Development Status

ServerGoblin is in the early stages of development.

Initial project scaffolding and diagnostic evidence preservation have been completed. The planned observability, diagnostics, and management capabilities are not yet implemented.

Features, milestones, and technical investigations will be tracked through GitHub Issues.

Development progress and architectural decisions will be documented in the following:

- [Development Journal](docs/development-journal.md)
- [Architecture](docs/architecture.md)

## Use of AI in Development

ChatGPT is used as a collaborative development partner throughout this project, assisting with brainstorming, technical research, architectural discussions, implementation guidance, testing strategies, and documentation.

Development is approached incrementally, with an emphasis on understanding the code, evaluating design decisions, and verifying functionality rather than simply generating a finished application.
