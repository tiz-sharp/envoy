# Envoy fork: two fixes on the v1.40 releases

This branch only holds the fork's CI. The source is on the `fork/<tag>-ws` branches: an upstream release tag with
two fixes on top, both also proposed upstream:

- HTTP/1 (Balsa): free the header buffer when a message completes (envoyproxy/envoy#50530).
- WebSocket over HTTP/2 to the backend: synthesize `Sec-WebSocket-Accept` for the client's upgrade when the backend
  answers an extended CONNECT (envoyproxy/envoy#50531).

`.github/workflows/follow.yml` runs once a day. When upstream tags a newer v1.40 release, it puts the two fixes on it
as `fork/<tag>-ws`, builds the release binary in upstream's build container, runs the tests of the changed code, and
pushes upstream's distroless image of that tag with this binary to `ghcr.io/tiz-sharp/envoy:<tag>-ws-<sha8>`, then
opens an issue with the image digest and links to the release notes and security advisories. A run that fails, on a
conflict, the build or a test, is the other notice. When this branch has had no commit for 50 days the daily run adds
an empty one, so that GitHub does not turn the schedule off after 60 days without activity.

The fork goes away when upstream releases both fixes.
