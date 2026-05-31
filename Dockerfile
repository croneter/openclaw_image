ARG BASE_VERSION=2026.5.28
FROM ghcr.io/openclaw/openclaw:${BASE_VERSION}
USER root
RUN apt-get update \
  && apt-get install -y --no-install-recommends openssh-client \
  && rm -rf /var/lib/apt/lists/*; \
USER node
