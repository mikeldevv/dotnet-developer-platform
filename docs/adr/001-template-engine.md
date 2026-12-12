# ADR 001 — Use the .NET template engine

Status: accepted.

Context: service creation requires repeatable naming, files and setup without a bespoke code generator.

Decision: use dotnet new with a checked-in template.json and thin Bash/PowerShell wrappers. Keep generated services standalone.

Alternatives: copy-paste scripts (fragile substitution); a custom generator (greater maintenance burden).

Consequences: requires a compatible SDK; template packaging and upgrade policies remain future work. Test generation for representative names on supported operating systems.
