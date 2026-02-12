# Contributing

Thanks for your interest in contributing to monitorctl.

## Reporting Issues

- Check existing issues before opening a new one
- Include your distro, ddcutil version, and monitor model
- Paste the output of `monitorctl status` and `ddcutil detect`

## Submitting Changes

1. Fork the repo
2. Create a branch (`git checkout -b my-change`)
3. Make your changes
4. Test on your own hardware
5. Submit a pull request

## Guidelines

- Keep it simple. monitorctl is a thin wrapper around ddcutil.
- One feature per PR
- Update the CHANGELOG for user-facing changes
- Use `shellcheck` to lint your changes

## Testing

There's no automated test suite since the tool requires physical monitor hardware. Test your changes against a real monitor before submitting.

## VCP Codes Reference

| Code | Feature |
|------|---------|
| `D6` | Power mode (0x01 = on, 0x04 = standby) |
| `10` | Brightness (0-100) |
| `0x14` | Color preset |
| `0x18` | Video gain green |
| `0x1A` | Video gain blue |

See the [ddcutil documentation](https://www.ddcutil.com/) and [MCCS spec](https://www.ddcutil.com/vcpinfo_output/) for more codes.
