# GraalVM Community 25 Innovation 6 (GraalVM 25.6.5.1 on JDK 25.0.5.1) for Pterodactyl.
# Base: the official GraalVM Community JDK image.
FROM ghcr.io/graalvm/jdk-community:25i6

LABEL org.opencontainers.image.title="GraalVM Community 25i6 for Pterodactyl" \
      org.opencontainers.image.description="Official GraalVM Community JDK 25i6 with the container user and startup script Pterodactyl Wings expects." \
      org.opencontainers.image.source="https://github.com/TheBlockCorp/ptero-images"

# Small set of tools Minecraft servers and plugins commonly shell out to.
RUN microdnf install -y --nodocs --setopt=install_weak_deps=0 \
        ca-certificates curl fontconfig freetype gzip iproute tar tzdata unzip \
    && microdnf clean all

ENV LANG=C.UTF-8 LC_ALL=C.UTF-8

RUN useradd --home-dir /home/container --create-home container

USER container
ENV USER=container HOME=/home/container
WORKDIR /home/container

COPY --chmod=755 entrypoint.sh /entrypoint.sh
CMD ["/bin/bash", "/entrypoint.sh"]
