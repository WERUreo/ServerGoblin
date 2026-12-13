# ServerGoblin Development Journal

## December 10, 2026 — A Goblin Is Born

### Project Origins

ServerGoblin originated from my experience setting up and maintaining a dedicated 7 Days to Die server running The Hollow overhaul.

Having never hosted a dedicated game server before, I quickly found myself working through challenges involving Linux server administration, Docker, networking, configuration management, performance monitoring, backups, and game and mod updates.

Throughout that process, ideas began to emerge for ways to simplify these tasks through software.

Today's successful server upgrade, affectionately referred to as Operation Butt Bonker, provided additional inspiration for features involving update management, file verification, backups, rollback capabilities, and troubleshooting.

### Planning and Discovery

Before beginning implementation, I worked with ChatGPT to identify potential features, establish initial development priorities, and discuss architectural considerations.

The initial development roadmap focuses on:

- Server discovery and observation.
- Server lifecycle management.
- Backup and recovery.
- Update management.

Additional ideas have been captured for future consideration, including Discord integration, Blood Moon Management, game-specific telemetry, and performance diagnostics.

ServerGoblin is intended primarily for personal use. While the architecture should accommodate future expansion, development will focus on solving existing problems rather than attempting to build a general-purpose game server management platform.

### Initial Project Setup

The project was initialized as a Swift package with three targets:

- `ServerGoblinCore`
- `ServerGoblinCLI`
- `ServerGoblinCoreTests`

The initial build and tests completed successfully, and the command-line executable was verified.

A local Git repository was initialized, and initial project documentation was established.

No external dependencies have been introduced at this stage.

### Architectural Decisions

Core functionality will remain independent of the presentation layer. The initial command-line interface will serve as a simple means of exercising functionality during development.

Development will emphasize separation of concerns, testability, production safety, observability, and incremental implementation.

Linux compatibility is a deployment objective, although it has not yet been verified.

### Reflections

One of the things I enjoy about software development is identifying opportunities to make complicated or repetitive tasks easier.

ServerGoblin is a particularly interesting opportunity because its requirements are emerging from firsthand experience rather than hypothetical use cases.

It also provides another opportunity to explore Swift outside of traditional iOS development while continuing to strengthen my skills and build my professional portfolio.

### Next Steps

- Establish the GitHub repository.
- Commit and publish the initial project structure.
- Organize the development backlog and milestones.
- Begin implementing read-only server discovery and observation.

## December 12, 2026 — The Goblin Becomes a Detective

### From Server Management to Server Diagnostics

ServerGoblin was originally conceived as a tool to simplify game server administration, particularly server lifecycle management, backups, and game and mod updates.

However, recent experiences with my dedicated server, Poor Life Choices, have significantly expanded my vision for the project.

The server experienced an out-of-memory termination while operating under an 8 GiB Docker memory limit. After investigating the incident, I increased the limit to 10 GiB and continued monitoring the server through my existing Prometheus, Grafana, and Discord integrations.

A subsequent memory warning provided an opportunity to investigate server behavior under memory pressure without an unexpected termination. The server eventually recovered without administrative intervention.

Working with ChatGPT, I began examining game logs, player activity, zombie populations, chunk loading, simulation performance, managed heap behavior, and container memory utilization.

The investigation involved repeatedly executing commands, collecting log excerpts, examining graphs, and attempting to correlate information from several independent sources.

At some point, I realized that much of what we were doing manually represented functionality that ServerGoblin itself could eventually provide.

### Understanding Before Managing

This experience prompted a reconsideration of the development roadmap.

Rather than immediately implementing server management operations, ServerGoblin will first focus on understanding server behavior through read-only observability and diagnostics.

The revised approach establishes two distinct development objectives:

- A read-only diagnostics MVP.
- A server management MVP built upon the diagnostic foundation.

Understanding the state and behavior of a server should help make subsequent administrative operations safer, more informed, and easier to troubleshoot.

### Preserving Real-World Evidence

Before beginning implementation, I worked with ChatGPT to preserve the available diagnostic evidence from both the original Hollow deployment and the current beta deployment.

The resulting private evidence archive includes:

- Game server logs.
- Docker container inspection data.
- Linux kernel diagnostics.
- Historical Prometheus telemetry.
- Server configuration files and available backups.
- Docker Compose definitions.
- Installed mod metadata.
- Investigation findings and documented limitations.

The collection contains 74 evidence files, including 20 Prometheus exports containing more than 45,000 evaluation samples across four historical container instances.

One particularly useful discovery was that historical Prometheus measurements remained available for the container involved in the OOM incident even though the container itself had been removed.

By correlating the kernel journal with historical Prometheus measurements, we were able to independently confirm the OOM termination and the affected container's configured memory limit.

The archive was documented, protected with restricted filesystem permissions, and verified using SHA-256 checksums. A second copy was transferred to my development machine and independently verified.

Original evidence will remain private. Sanitized derivatives will be used to develop automated test fixtures where appropriate.

### Architectural Discoveries

The investigation and evidence preservation process revealed several requirements that might otherwise have been overlooked.

ServerGoblin must distinguish between a logical game server, a deployment, a container instance, and an individual game runtime session. These identities are related but are not interchangeable.

Version tracking must also distinguish between the base game, the overhaul, individual mods, and developer-provided release designations. Installed mods may be independent supplemental mods rather than components of the active overhaul.

Continuous evidence collection should operate independently of the monitored game server so that diagnostic information can survive unexpected terminations and container replacements.

Diagnostic analysis must also distinguish between confirmed findings, observed correlations, and unconfirmed hypotheses. The presence of a correlation does not necessarily establish causation.

These requirements have been incorporated into the project's architectural direction.

### Visualization and AI-Assisted Diagnostics

One of the most compelling aspects of the investigation was seeing performance measurements presented visually.

Correlated graphs made relationships between server activity, resource consumption, and performance much easier to understand than isolated log entries or numerical measurements.

Performance graphs, incident timelines, player activity overlays, and basic spatial visualization will therefore be included in the read-only diagnostics MVP.

The investigation also reinforced my interest in providing a read-only Model Context Protocol (MCP) integration. Eventually, I would like to be able to ask an AI assistant questions about my server's behavior without manually collecting and transferring the relevant diagnostic information.

This integration will require careful consideration of authentication, permissions, privacy, and infrastructure connectivity.

The possibility of combining spatial diagnostic information with capabilities developed in MapGoblin is another particularly interesting direction for future exploration.

### Revised Development Roadmap

The project roadmap has been reorganized into six milestones:

| Milestone | Focus |
|---|---|
| M0 | Project Foundation |
| M1 | Discovery and Offline Analysis |
| M2 | Continuous Observability |
| M3 | Incident Diagnostics |
| M4 | Server Lifecycle and Recovery |
| M5 | Update Management |

M3 will establish the read-only diagnostics MVP, while M5 will establish the initial server management MVP.

The project README and architecture document have been updated to reflect this direction.

### Reflections

One of the things I find particularly rewarding about this project is how naturally its requirements are emerging from my own experiences.

I originally wanted to make administering a game server easier. I am now equally interested in making its behavior easier to understand.

The manual investigation was valuable not only because it helped me understand what was happening on the server, but because it demonstrated the kinds of questions ServerGoblin should eventually be able to answer.

Having real diagnostic evidence available before implementation begins also provides an opportunity to develop and test functionality against actual server behavior rather than relying exclusively on hypothetical examples.

What started as a tool to make server administration easier is becoming something considerably more interesting.

The Goblin has become a detective.

### Next Steps

- Establish GitHub milestones, labels, and feature epics.
- Populate the development backlog.
- Configure the GitHub project board.
- Complete the project foundation milestone.
- Begin implementing server discovery and offline diagnostic analysis.
- Develop sanitized test fixtures from the preserved diagnostic evidence.

## December 13, 2026 — The Goblin Learns That Running Isn't Healthy

Just when I thought I had a better understanding of what constitutes a healthy game server, Poor Life Choices provided another learning opportunity.

On December 12, the server experienced an Epic Online Services authentication renewal failure. Despite the game server process continuing to run and the infrastructure monitoring reporting no alerts, players were eventually unable to connect.

The initial authentication failure was followed by approximately four hours and forty minutes of recurring authentication errors. A graceful shutdown and restart restored authentication, server registration, and player connectivity.

This incident exposed a significant limitation of relying solely on infrastructure monitoring: a running server is not necessarily a functioning server.

As a result, the scope of ServerGoblin's observability capabilities has expanded to include several independent dimensions of server health:

- Infrastructure availability.
- Container and process health.
- Game application functionality.
- External dependency health.
- Player accessibility.

We also identified requirements for detecting persistent application degradation, correlating authentication failures with player impact, avoiding repetitive incident notifications, and requiring positive evidence of recovery.

The incident was documented as INC-003. Original diagnostic evidence was preserved privately, bringing the evidence archive to 78 files, with checksum-verified copies on both the server and my Mac.

This evidence will eventually contribute to sanitized regression test fixtures, allowing ServerGoblin to be tested against actual failure scenarios without requiring access to a production server.

The README and architecture documentation have been updated to reflect these requirements. The existing milestone structure and MVP boundaries remain unchanged.

One of the interesting aspects of developing ServerGoblin is that its requirements are emerging from actual server administration experiences rather than hypothetical scenarios. Every new incident provides another opportunity to understand what the application needs to do and, just as importantly, what assumptions it should avoid making.

Apparently, Poor Life Choices is also a software requirements discovery platform.
