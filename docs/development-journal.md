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