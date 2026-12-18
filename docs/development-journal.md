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

## December 18, 2026 — The Goblin Survives the Blood Moon

### Two Very Different Stress Tests

Last night, a friend and I decided to put our horde base to the test. With a manually scheduled Blood Moon on in-game day 93, we finally had an excuse to see how Poor Life Choices would handle sustained combat with The Hollow.

The interesting part is that the evening had already provided another test without us realizing it. A new friend joined the server, several of us were playing in different parts of the world, and we experienced considerable lag.

When we examined the logs afterward, the two sessions told very different stories.

Both took place on 7 Days to Die V3.5 (b16), The Hollow v38.4.17c, and the same running dedicated server with a 10 GiB Docker memory limit.

### The Accidental Multiplayer Stress Test

The following times are Eastern Standard Time, spanning the evening of December 17 into the early morning of December 18.

| Time (Dec. 17) | Observed activity |
|---|---|
| 10:30 PM | A new player begins connecting while I am playing alone. |
| 10:31–10:35 PM | The server prepares and transmits approximately 61 MiB of world data to the new client. |
| 10:36–10:38 PM | Two friends enter the world, including the new player, bringing the active player count to three. |
| 10:51 PM | Server simulation FPS falls to a sampled low of 4.33. |
| 11:02 PM | The managed heap increases by nearly a gigabyte in 30 seconds. |
| 11:05 PM | A fourth player joins. |
| 11:18 PM | The container establishes a new lifetime memory high-water mark of 8.90 GiB. |
| 11:22–11:24 PM | Two players disconnect. |
| 11:30 PM | Physical memory usage drops substantially; one of the players reconnects. |

The new player's initial spawn was approximately 1.7 km from another player's position. Meanwhile, I was exploring a different area in the snow biome. Two other players were travelling together in a Hollow Hauler.

Before the new player's connection attempt, the game reported 646 chunk instances. That number rose to 1,148 shortly after he spawned and eventually reached 1,220. These are the game's instantiated chunk counts, not necessarily the number of unique terrain chunks currently visible to players.

What caught our attention was the following 30-second interval, which occurred while three players were active:

| Measurement | 11:02:10 PM | 11:02:40 PM |
|---|---:|---:|
| Managed heap | 3,381.1 MiB | 4,360.3 MiB |
| Process RSS | 6,543.9 MiB | 7,429.0 MiB |
| Chunk instances | 1,182 | 1,182 |
| Active enemies | 28 | 30 |
| World entities | 44 | 45 |

The estimated managed heap increased by 979.2 MiB, with a corresponding increase of 885.1 MiB in resident memory. Neither the sampled chunk count nor the active enemy count increased significantly.

The surrounding logs captured vehicle placement and movement, terrain alignment warnings, cache and sleeper activity, and a forage plant placement operation. We cannot attribute the allocation to any one of those activities. The log records events, not individual allocation stacks, and the measurements do not capture every change that occurred between samples.

By 11:18 PM, the container's lifetime memory peak had reached 8.90 GiB. The highest regularly sampled total during the evening was approximately 8.86 GiB. Neither value represents Docker's cache-adjusted memory display.

### The Blood Moon

A little later, my friend and I deliberately started a Blood Moon. Shortly beforehand, I had fought a 69-enemy Herd with the recently reduced herd-size setting of 50%. The Herd was broken after five minutes and 23 seconds, and the lowest sampled server FPS during it was 17.90.

The Blood Moon itself was another matter.

It started at 12:51:16 AM EST and ended at 1:11:01 AM, lasting nineteen minutes and forty-five seconds. The Hollow reported a combined party game stage of 371, a 2.04× wave multiplier, and a simultaneous Blood Moon enemy limit of 24 compared with the calculated vanilla limit of 16.

The attack came in three waves with changing attack fronts. The game recorded 488 main Blood Moon spawn entries (183, 186, and 119 per wave), evenly targeted between the two players. The mod's summary reported 487 spawns, a minor discrepancy that should be preserved rather than silently reconciled.

There were also 119 climbers dispatched in 35 groups by The Hollow's separate climber system.

Together, we recorded 576 player-credited entity kills during the Blood Moon and another 33 during the immediate morning cleanup, for 609 total. That included 94 spider zombies, 38 wererats, 21 skeletons, 19 special infected, 17 demons, and two legendary zombies. These are counts derived from kill records, not an exact total of spawned Blood Moon enemies; other systems also contributed enemies.

Both of us survived without dying.

So did the server.

### A Tale of Two Workloads

| Metric | Earlier multiplayer session | Blood Moon |
|---|---:|---:|
| Maximum active players | 4 | 2 |
| Peak sampled chunk instances | 1,220 | 917 |
| Peak sampled active enemies | 65 | 47 |
| Lowest sampled server FPS | 4.33 | 6.78 |
| Peak sampled managed heap | 4.59 GiB | 2.59 GiB |
| Peak sampled container memory | 8.86 GiB | 6.84 GiB |
| Memory-limit hits or OOM events | 0 | 0 |

The Blood Moon was certainly demanding. Average sampled server FPS fell from 19.10 in the ten minutes before the event to 9.50 during it, and the number of world entities rose as high as 189.

However, the instantiated chunk count remained at 917 throughout the event. The server returned to 19.49 FPS within one minute of the Blood Moon ending, and the enemy count reached zero shortly afterward.

Container memory rose from 6.41 GiB just before the event to a sampled peak of 6.84 GiB during it. By the time we collected the evidence, while both players were still online, it was 6.92 GiB, including approximately 1.30 GiB of filesystem cache. Docker Stats reported a cache-adjusted usage of 56.12% at capture time.

The combat workload degraded simulation performance, but it did not cause the same level of memory growth as the earlier distributed multiplayer session. The evidence is consistent with a heavier simulation workload during combat, although we have no continuous CPU measurements to establish the specific bottleneck.

### Operation RAM Forensics: The Memory That Wouldn't Leave

The earlier multiplayer session also reproduced something we have seen in previous investigations: managed heap usage can fall substantially without a corresponding immediate decrease in process RSS.

| Time (Dec. 17) | Managed heap | Process RSS |
|---|---:|---:|
| 11:22:32 PM | 4.44 GiB | 7.57 GiB |
| 11:23:04 PM | 2.15 GiB | 7.57 GiB |
| 11:25:12 PM | 2.06 GiB | 7.57 GiB |
| 11:30:24 PM | 2.58 GiB | 6.12 GiB |

After the first player disconnected, the managed heap fell by approximately 2.3 GiB between consecutive game telemetry samples. Resident memory remained essentially unchanged. Several minutes later, during a sequence that also included another disconnect and reconnect, the process's resident memory footprint decreased by approximately 1.45 GiB.

This distinction matters. The disappearance of managed allocations does not necessarily mean their backing pages have been returned to the operating system. Likewise, an elevated RSS measurement after a garbage collection does not by itself establish a memory leak.

We have not identified the precise mechanism behind the delayed reduction, but we now have another documented example of the behavior.

For this investigation, our independent memory collector provided approximately 30-second samples of process RSS, cgroup memory usage, anonymous memory, filesystem cache, memory pressure, and memory-limit events. It allowed us to correlate the operating system's view of the process with the game's own telemetry without instrumenting or modifying the game.

### What This Means for ServerGoblin

My working hypothesis is that distributed player activity, particularly exploration and movement through separate parts of the world, deserves at least as much attention as large combat encounters when investigating memory growth.

The comparison is not a controlled single-variable experiment. Player count, locations, travel, and gameplay activities differed, and memory behavior can depend on prior allocations. The results do not establish that a particular mod, vehicle, world-loading operation, or player caused the spike.

They do, however, provide a useful set of real-world requirements for ServerGoblin:

- Correlate game logs and operating-system telemetry on a common timeline, including across midnight, player sessions, and server restarts.
- Distinguish managed heap, process RSS, total cgroup memory, anonymous memory, filesystem cache, and cache-adjusted utilization rather than treating them as interchangeable.
- Distinguish a sampled maximum from a cumulative high-water mark.
- Record player counts, connect and disconnect events, and relevant spatial context alongside simulation FPS and entity counts.
- Identify abrupt changes in memory usage, correlate nearby events, and preserve the difference between observations and hypotheses.
- Track recovery as well as degradation, including cases where simulation performance recovers before physical memory usage.
- Generate human-readable incident and gameplay reports with exportable evidence, making it easier to compare workloads and build sanitized regression fixtures.

These are capabilities for the diagnostics roadmap, not features ServerGoblin has already implemented. For now, the evidence collection and analysis remain largely manual, and the original logs and player-identifying details remain private.

### Reflections

The original plan was to test a horde base. Instead, we ended up with two particularly useful performance investigations in one evening.

The results suggest that surviving hundreds of zombies in one place may be less demanding on memory than a group of friends simply playing the game in different places.

There is still plenty we do not know, and we will need more observations before making changes based on these findings. For now, I am leaving the server configuration alone while continuing to collect evidence.

Apparently, Poor Life Choices continues to live up to its name as a software requirements discovery platform.

And the Goblin has survived its first documented Blood Moon stress test.
