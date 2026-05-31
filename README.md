# openclaw_image

A thin wrapper around the official [OpenClaw](https://github.com/openclaw/openclaw) container image that adds an OpenSSH client (`openssh-client`), which the upstream image doesn't ship.

## Why

OpenClaw on Kubernetes runs as a non-root user on a read-only root filesystem, so packages can't be installed at runtime. Baking `ssh` into the image is the clean way to enable SSH-based workflows (e.g. Git over SSH).

## What it does

- installs `openssh-client`
- nothing else — same entrypoint and behaviour as upstream

## Build & tags

GitHub Actions builds on push, on a daily schedule, and via manual dispatch. It auto-detects the newest upstream release tag and publishes the matching image to GHCR:

```
ghcr.io/croneter/openclaw-ssh:<version>
ghcr.io/croneter/openclaw-ssh:latest
```

## Usage

Drop-in replacement for the upstream image `ghcr.io/openclaw/openclaw`:
```
image: ghcr.io/croneter/openclaw-ssh
```
