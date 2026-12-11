# ServerGoblin

A personal game server management tool written in Swift, initially focused on managing a dedicated 7 Days to Die server running The Hollow overhaul.

## Motivation

ServerGoblin grew out of my first experience hosting and maintaining a dedicated game server. What started as an effort to provide a shared world for friends quickly introduced me to the challenges of server administration, configuration management, monitoring, backups, and game and mod updates.

As I worked through these challenges, ideas for simplifying the process naturally started to emerge.

The natural progression to doing hard things is to create something to make the hard things easier.

ServerGoblin is my attempt to do exactly that.

## Project Goals

- Simplify routine game server administration.
- Provide meaningful insight into server health, performance, and activity.
- Make backups, updates, and recovery safer and easier to manage.
- Reduce repetitive manual tasks.
- Build a reliable, testable foundation that is independent of any particular user interface.

## Project Scope

ServerGoblin is primarily a personal project designed around the needs of my own game server and homelab environment.

There are currently no plans to develop it into a commercial product or compete with existing game server management platforms. However, architectural decisions will favor maintainability and extensibility so that the project can evolve naturally if my needs change.

## Why Swift?

Swift is the language I know best and enjoy working with. As an iOS engineer, I also want to continue exploring what Swift can accomplish beyond traditional Apple platform development.

Like my other personal development projects, ServerGoblin provides an opportunity to keep my technical skills sharp, explore new technologies, reinforce software engineering fundamentals, and build a portfolio of work that reflects my experience and interests as I work toward returning to professional Swift development.

## Architecture

ServerGoblin follows a separation-of-concerns approach, keeping core functionality independent of its presentation layer.

Initial development will focus on a reusable Swift library and a minimal command-line interface. Additional interfaces may be introduced as the project matures.

## Development Status

ServerGoblin is in the early stages of development.

Features, milestones, and technical investigations will be tracked through GitHub Issues.

Development progress and architectural decisions will be documented in the following:

- [Development Journal](docs/development-journal.md)
- [Architecture](docs/architecture.md)

## Use of AI in Development

ChatGPT is used as a collaborative development partner throughout this project, assisting with brainstorming, technical research, architectural discussions, implementation guidance, testing strategies, and documentation.

Development is approached incrementally, with an emphasis on understanding the code, evaluating design decisions, and verifying functionality rather than simply generating a finished application.