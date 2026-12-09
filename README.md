# stress-K8s

Multi-distro container images (`Ubuntu`, `Debian`, `Alpine`) built with GNU [`stress`](https://github.com/resurrecting-open-source-projects/stress) (`1.0.7`) from source, paired with a Helm chart (`./stress-k8s`) supporting **Job**, **CronJob**, and **DaemonSet** workloads in Kubernetes.

---

## Features

- **Multi-Distro Parity:** Flat Dockerfiles (`Dockerfile.ubuntu`, `Dockerfile.debian`, `Dockerfile.alpine`) compiling upstream GNU `stress` `1.0.7` into `/usr/local/bin/stress` with `WORKDIR /usr`.
- **Unified Build & Push Workflow:** Single `Makefile` to build, shell into, tag, and push images for all supported distributions.
- **Included Helm Chart:** Parameterized Helm chart supporting three workload controllers:
  - `job` — One-shot timed stress runs that complete cleanly without restarting.
  - `cronjob` — Scheduled periodic stress runs with configurable concurrency and history limits.
  - `daemonset` — Continuous node-wide stress across matching cluster nodes.
- **Full `stress(1)` Flag Support:** Parameterized CPU, VM/memory, I/O, HDD, timeout, backoff, and verbosity flags via `values.yaml`.
- **Hardened Defaults:** Non-root container security context (`runAsNonRoot: true`, `runAsUser: 1000`, `drop: ["ALL"]`) and optional `ServiceAccount` creation.

---

## Docker Hub

Docker images for the Alpine/Debian/Ubuntu:

[lostcauze7/alpine-stress](https://hub.docker.com/repository/docker/lostcauze7/alpine-stress)

[lostcauze7/debian-stress](https://hub.docker.com/repository/docker/lostcauze7/debian-stress)

[lostcauze7/ubuntu-stress](https://hub.docker.com/repository/docker/lostcauze7/ubuntu-stress)

## Local Development

```bash
# Build a single distro (default: DISTRO=ubuntu)
make build
make build DISTRO=debian
make build DISTRO=alpine

# Build all three images
make build-all

# Open an interactive bash shell in a built image
make exec DISTRO=alpine

# Tag and push all images to Docker Hub (override DOCKER_USER if using your own account)
make push-all DOCKER_USER=lostcauze7