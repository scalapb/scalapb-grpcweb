# scalapb-grpc-web example

1. Run the server

   ```
   sbt server/run
   ```

2. Build the client js:

   ```
   sbt client/fastLinkJS
   npm ci
   npm run bundle -- --entry ./client/target/main/main.js --output-path "$PWD/client/target/bundle"
   ```

3. Start the envoy proxy server

   ```
   docker run --rm --network=host -v "$PWD/envoy.yaml:/etc/envoy/envoy.yaml:ro" envoyproxy/envoy:v1.39.3
   ```

4. Open the `index.html` file from this directory in your browser.

   **NOTE**: All the output goes into the Javascript console. It is expected for the
   page to be blank!

