# Architecture and lifecycle

The template is a source artifact consumed by dotnet new. The template engine replaces the source name with the requested project name. Shell wrappers validate names, refuse existing output directories and invoke the same template engine. Generated code belongs to the consuming repository; changes to this platform do not silently mutate consumers.

## Contract

Inputs: service name matching letters, digits and dots, beginning with a letter. Output: independent ASP.NET Core project. The generated service exposes a liveness endpoint and logs a startup event. It does not yet offer readiness checks or authentication.

## Evolution

Version the template package using semantic versioning; record changes and migration instructions. Test generated output rather than only testing template sources. Maintain a compatibility matrix for SDK versions and supported operating systems. Keep credentials out of scaffolds. Future security defaults should include explicit configuration validation, dependency scanning and least-privilege workflows.

## Measurement

Measure time from a clean checkout to a successfully built and smoke-tested service, comparing a documented manual baseline with the template. Record SDK, OS, cache state, repetitions and exclusions. Do not equate scaffold time with full employee onboarding.
