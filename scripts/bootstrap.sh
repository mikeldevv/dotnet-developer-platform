#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
name="${1:?Usage: bootstrap.sh Service.Name}"
[[ "$name" =~ ^[A-Za-z][A-Za-z0-9]*(\.[A-Za-z][A-Za-z0-9]*)*$ ]] || { echo "Invalid name" >&2; exit 1; }
out="generated/$name"
[[ ! -e "$out" ]] || { echo "Output already exists" >&2; exit 1; }
dotnet new install ./templates/service
dotnet new reliable-api -n "$name" -o "$out"
dotnet build "$out"
