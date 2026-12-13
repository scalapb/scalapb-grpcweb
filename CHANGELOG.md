# Changelog

## 0.8.0

- Build the generator and Scala.js runtime against ScalaPB 1.0.0. Regenerate your
  ScalaPB and gRPC-Web sources when upgrading from 0.7.x.
- Generate browser stubs for Protobuf Editions 2023, 2024, and 2026.
- Update the example to gRPC-Web 2.1.1 and a locked npm/Webpack build. Add
  `grpc-web` to the application's own JavaScript dependencies when upgrading.
- Update the Scala, Scala.js, and sbt builds and publish through Maven Central
  Portal after CI passes for the tagged commit.
