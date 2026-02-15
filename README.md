# docker-run-zsh

A Zsh plugin for simplified Docker container management with automatic volume mounting and port forwarding.

<img src="./demo.gif" alt="docker-run-zsh demo" align="right" width="400">

## Features

- Run Docker containers interactively with bash or sh shell
- Run containers in detached (daemon) mode
- Automatic volume mounting (current directory mounted at `/src`)
- Easy port forwarding with single argument
- Automatic container cleanup with `--rm` flag

## Usage

### Run Interactive Container with Bash

```shell
rdk <image-name> [port]
```

Example:
```shell
rdk ubuntu:latest
rdk node:18 3000
```

### Run Interactive Container with sh

```shell
rdksh <image-name> [port]
```

Example:
```shell
rdksh alpine:latest
rdksh nginx:alpine 8080
```

### Run Container in Detached Mode

```shell
rdkd <image-name> [port]
```

Example:
```shell
rdkd redis:latest 6379
rdkd postgres:15 5432
```

### Options

| Argument | Description          | Required |
| -------- | -------------------- | -------- |
| image    | Docker image name    | Yes      |
| port     | Port to expose       | No       |

**Note:** The current directory is automatically mounted at `/src` in the container.

## Installation

### Oh My Zsh

1. Clone the plugin into Oh My Zsh's custom plugins directory:

```shell
git clone https://github.com/AungMyoKyaw/docker-run-zsh ~/.oh-my-zsh/custom/plugins/docker-run-zsh
```

2. Add the plugin to your `.zshrc` plugins list:

```shell
plugins=(... docker-run-zsh)
```

3. Reload your shell configuration:

```shell
source ~/.zshrc
```

### Antigen

Add to your `.zshrc`:

```shell
antigen bundle AungMyoKyaw/docker-run-zsh
```

### Antibody

Add to your `.zsh_plugins.txt`:

```shell
AungMyoKyaw/docker-run-zsh
```

Then reload:

```shell
antibody bundle < ~/.zsh_plugins.txt > ~/.zsh_plugins.sh
antibody update
source ~/.zshrc
```

### Manual Installation

Add the following to your `.zshrc`:

```shell
source /path/to/docker-run-zsh/docker-run-zsh.plugin.zsh
```

## Requirements

- [Docker](https://www.docker.com/)
- [Zsh](http://www.zsh.org/)

## License

MIT License - see [LICENSE](LICENSE) for details.

Copyright (c) 2020 [Aung Myo Kyaw](https://github.com/AungMyoKyaw)
