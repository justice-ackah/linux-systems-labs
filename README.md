# Linux Systems Labs

Hands-on Ubuntu Linux administration labs and video walkthroughs covering file permissions, users and groups, processes, systemd, storage, networking, and shell scripting.

**Environment:** Ubuntu 24.04 (VMware) · Bash · GNU coreutils · GNOME Files

## Completed labs

| # | Lab | Topics | Evidence |
|---|---|---|---|
| 01 | [File Permissions & Access Control](01-file-permissions/) | symbolic + octal modes, `chmod`, `ls -l`, CLI + GUI reconciliation | [Video demo](https://rumble.com/v7kst1s-linux-file-permissions-management-and-access-control-cli-and-gui.html) · screenshots |

## Planned labs

| # | Lab | Status |
|---|---|---|
| 01 | File permissions & access control (CLI + GUI) | ✅ Complete |
| 02 | Users, groups, and sudo | Planned |
| 03 | Process management | Planned |
| 04 | systemd services and logs | Planned |
| 05 | Storage, mounts, and disk management | Planned |
| 06 | Networking basics (`ip`, `ss`, firewall) | Planned |
| 07 | Bash scripting | Planned |

## Repository structure

```text
linux-systems-labs/
├── 01-file-permissions/
│   ├── README.md
│   ├── commands.sh
│   └── screenshots/
└── scripts/
```

## How to reproduce

1. Ubuntu 24.04 VM (4 GB RAM minimum)
2. Follow each lab README in order
3. Verify results with `ls -l` and `stat -c '%A %a %n' <file>`

## Topics

`linux` · `ubuntu` · `bash` · `file-permissions` · `access-control` · `sysadmin`
