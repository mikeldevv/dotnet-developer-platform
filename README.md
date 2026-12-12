# .NET Developer Platform

A small, opinionated developer enablement toolkit for creating consistent ASP.NET Core services. The goal is to reduce repetitive setup while keeping generated applications understandable and independently maintainable.

**Status:** starter template and local scaffolding workflow; execution evidence pending. Not an enterprise platform deployment.

## Design

```mermaid
flowchart LR
  D[Developer] --> T[dotnet new template]
  T --> S[Generated API]
  S --> B[Build and smoke checks]
  B --> R[Independent repository]
```

The template uses the built-in .NET template engine rather than a custom generator. It provides a health endpoint, structured logging through ILogger, configuration and standard SDK conventions. Generated services do not require this repository at runtime.

## Quick start

Requires .NET 10 SDK.

```sh
dotnet new install ./templates/service
dotnet new reliable-api -n Orders.Api -o ./generated/Orders.Api
dotnet build ./generated/Orders.Api
dotnet run --project ./generated/Orders.Api --urls http://localhost:5081
```

Visit http://localhost:5081/health. To remove the template, run dotnet new uninstall with the same installation path.

Alternatively run `bash scripts/bootstrap.sh Orders.Api` or `pwsh -File scripts/bootstrap.ps1 -Name Orders.Api` from the repository root.

## Engineering roadmap

| Capability | Status |
| --- | --- |
| .NET service template | Included |
| Bash and PowerShell scaffolding | Included |
| Build and endpoint smoke workflow | Included; execution pending |
| Container, test and security defaults | Planned |
| Observability and CI/CD templates | Planned |
| Template versioning and upgrade policy | Planned |

- [Architecture and lifecycle](docs/architecture.md)
- [ADR 001: use the .NET template engine](docs/adr/001-template-engine.md)
- [Development roadmap](docs/roadmap.md)

No onboarding time savings are claimed for this implementation; measurements will be published only after a repeatable study.
