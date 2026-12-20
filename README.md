# ptero-images

Docker images for Pterodactyl game servers.

| Image | Java |
| --- | --- |
| `ghcr.io/theblockcorp/ptero-images:graalvm_25i6` | GraalVM Community 25 Innovation 6 (GraalVM 25.6.5.1, JDK 25.0.5.1) |

Each image is the official GraalVM Community JDK image plus the `container` user and the
startup script Pterodactyl Wings expects. Use it as the server's Docker image in the panel; the
startup command stays a normal `java ... -jar {{SERVER_JARFILE}}` line.

Images are built by GitHub Actions on every change under `graalvm/`.
