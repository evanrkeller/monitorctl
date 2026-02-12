# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [1.0.2] - 2026-02-12

### Added

- Crontab examples for scheduling on/off and brightness
- Sunrise/sunset scheduling guide using sunwait

## [1.0.1] - 2026-02-12

### Fixed

- Quote variable in `init` to prevent globbing when displaying bus numbers

## [1.0.0] - 2026-02-12

### Added

- `on` / `off` commands for monitor power control
- `bright` / `dim` commands for brightness control
- `day` / `night` commands for color mode switching
- `status` command to show current monitor settings
- `init` command for interactive setup and bus detection
- Config file support at `~/.config/monitorctl/config`
- Environment variable overrides (`MONITORCTL_BUS`, `MONITORCTL_DDCUTIL`)
- Auto-detection of ddcutil binary
- Retry logic for power-on command
