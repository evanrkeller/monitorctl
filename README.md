# monitorctl

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Lint](https://github.com/evanrkeller/monitorctl/actions/workflows/lint.yml/badge.svg)](https://github.com/evanrkeller/monitorctl/actions/workflows/lint.yml)
[![Changelog](https://github.com/evanrkeller/monitorctl/actions/workflows/changelog.yml/badge.svg)](https://github.com/evanrkeller/monitorctl/actions/workflows/changelog.yml)
[![GitHub Release](https://img.shields.io/github/v/release/evanrkeller/monitorctl)](https://github.com/evanrkeller/monitorctl/releases)

A simple command-line tool to control external monitors via DDC/CI on Linux.

Wraps [ddcutil](https://www.ddcutil.com/) into easy-to-remember commands for power, brightness, and color management.

## Install

Requires [ddcutil](https://www.ddcutil.com/) and access to I2C devices.

```bash
# Install ddcutil
sudo apt install ddcutil    # Debian/Ubuntu
sudo pacman -S ddcutil      # Arch
sudo dnf install ddcutil    # Fedora / AlmaLinux / RHEL

# Enable I2C
sudo modprobe i2c-dev
sudo usermod -aG i2c $USER  # then log out and back in

# Install monitorctl
git clone https://github.com/evanrkeller/monitorctl.git
cd monitorctl
sudo make install
```

To install to a different prefix:

```bash
sudo make install PREFIX=/usr
```

To uninstall:

```bash
sudo make uninstall
```

## Setup

Run `monitorctl init` to detect your monitor and create a config file:

```
$ monitorctl init
Detecting monitors...
Display 1
   I2C bus:  /dev/i2c-14
   ...
Found one monitor on bus 14.
Config written to ~/.config/monitorctl/config
```

The config file at `~/.config/monitorctl/config` stores your I2C bus number:

```
BUS=14
```

## Usage

```
monitorctl on       # Turn the monitor on
monitorctl off      # Turn the monitor off (standby)
monitorctl bright   # Set brightness to 75
monitorctl dim      # Set brightness to 0
monitorctl day      # Set color preset to daylight
monitorctl night    # Set warm color mode (reduced blue/green)
monitorctl status   # Show current monitor settings
```

Tab completion is available for bash and zsh (installed automatically by `make install`).

## Configuration

**Config file:** `~/.config/monitorctl/config`

| Variable | Description |
|----------|-------------|
| `BUS`    | I2C bus number for your monitor |

**Environment variables** (override config file):

| Variable | Description |
|----------|-------------|
| `MONITORCTL_BUS` | I2C bus number |
| `MONITORCTL_DDCUTIL` | Path to ddcutil binary |

## Man Page

```bash
man monitorctl
```

## Requirements

- Linux
- [ddcutil](https://www.ddcutil.com/) 1.0+
- A monitor that supports DDC/CI
- Access to I2C devices (`i2c-dev` module loaded, user in `i2c` group)

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## License

[MIT](LICENSE)
