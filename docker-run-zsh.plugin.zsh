#!/usr/bin/env zsh
#
# docker-run-zsh - Zsh plugin for simplified Docker container management
#
# This plugin provides convenient functions to run Docker containers
# with automatic volume mounting and port forwarding.
#

# Helper function to show usage information
_docker_run_usage() {
  echo "Usage: rdk <image> [port]     - Run container with bash shell"
  echo "       rdksh <image> [port]   - Run container with sh shell"
  echo "       rdkd <image> [port]    - Run container in detached mode"
  echo ""
  echo "Options:"
  echo "  image    - Docker image name (required)"
  echo "  port     - Port to expose (optional)"
  echo ""
  echo "The current directory is automatically mounted at /src in the container."
}

# docker run bash
# Runs a Docker container interactively with bash shell
# Arguments:
#   $1 - Docker image name (required)
#   $2 - Port to expose (optional)
rdk() {
  local image="$1"
  local port="$2"

  # Validate required argument
  if [[ -z "${image}" ]]; then
    echo "Error: Image name is required" >&2
    _docker_run_usage
    return 1
  fi

  if [[ -n "${port}" ]]; then
    docker run --rm -it -v "${PWD}":/src:cached -p "${port}":"${port}" "${image}" bin/bash
  else
    docker run --rm -it -v "${PWD}":/src:cached "${image}" bin/bash
  fi
}

# docker run sh
# Runs a Docker container interactively with sh shell
# Arguments:
#   $1 - Docker image name (required)
#   $2 - Port to expose (optional)
rdksh() {
  local image="$1"
  local port="$2"

  # Validate required argument
  if [[ -z "${image}" ]]; then
    echo "Error: Image name is required" >&2
    _docker_run_usage
    return 1
  fi

  if [[ -n "${port}" ]]; then
    docker run --rm -it -v "${PWD}":/src:cached -p "${port}":"${port}" "${image}" bin/sh
  else
    docker run --rm -it -v "${PWD}":/src:cached "${image}" bin/sh
  fi
}

# docker run daemon (detached mode)
# Runs a Docker container in detached mode
# Arguments:
#   $1 - Docker image name (required)
#   $2 - Port to expose (optional)
rdkd() {
  local image="$1"
  local port="$2"

  # Validate required argument
  if [[ -z "${image}" ]]; then
    echo "Error: Image name is required" >&2
    _docker_run_usage
    return 1
  fi

  if [[ -n "${port}" ]]; then
    docker run --rm -d -v "${PWD}":/src:cached -p "${port}":"${port}" "${image}"
  else
    docker run --rm -d -v "${PWD}":/src:cached "${image}"
  fi
}
