#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."

# Use a private version so the example exercises the artifacts from this checkout.
version="0.0.0-local-$(git rev-parse --short=12 HEAD)-SNAPSHOT"
sbt "set ThisBuild / version := \"$version\"" codeGen/publishLocal \
  protocGenScalaGrpcWeb/publishLocal '++2.13.18 grpcweb/publishLocal'

cd example
sbt "-Dscalapb.grpcweb.version=$version" server/compile client/fastLinkJS
npm ci
npm run bundle -- --entry ./client/target/main/main.js --output-path "$PWD/client/target/bundle"
