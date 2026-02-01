# auto-backup
A Debian package for automated backup scheduling on Linux systems.

## Overview
This project demonstrates:
- Bash CLI tool development for Linux
- Debian package creation (`.deb`)
- Cron job automation
- Configuration-driven backup scheduling
- Standard man page documentation

## Project Structure

```
auto-backup/
├── src/ # Source files
│ ├── auto-backup # Main executable
│ ├── auto-backup-lib.sh # Shared library
│ └── auto-backup.conf # Configuration file
├── man/
│ └── man1/
│   └── auto-backup.1 # Man page
├── debian/ # Debian packaging
│ ├── control
│ ├── changelog
│ ├── rules
│ ├── install
│ ├── copyright
│ └── source/format
├── scripts/
│ ├── build-deb.sh # Build Debian package
│ └── test.sh # Test script
├── Makefile
├── LICENSE
├── README.md # This file
└── Report.md # Project's report (Persian)
```


## Commands
| Command                     | Description                                  |
|-----------------------------|----------------------------------------------|
| `auto-backup`               | Run manual backup (default)                  |
| `auto-backup --help`        | Show help menu                               |
| `auto-backup --version`     | Show version                                 |
| `auto-backup --setup-cron`  | Configure daily backup at 2 AM (cron)        |

## Files Installed
| File                     | Location                          | Permission | Type     |
|--------------------------|-----------------------------------|------------|----------|
| `auto-backup`            | `/usr/bin/auto-backup`            | 755        | Executable |
| `auto-backup.1`          | `/usr/share/man/man1/auto-backup.1` | 644        | Man page |
| `auto-backup.conf`       | `/etc/auto-backup.conf`           | 644        | Config   |

## Requirements
```bash
# Debian/Ubuntu
sudo apt install build-essential debhelper devscripts
```

## Build

```bash
# Make scripts executable
chmod +x scripts/*.sh

# Build Debian package
make package
```

Output: auto-backup_1.0.0_all.deb in project root 

## Install

### Debian/Ubuntu
```bash
sudo dpkg -i auto-backup_1.0.0_all.deb
```

## Usage

```bash
# Run manual backup
auto-backup

# Configure daily backup at 2 AM
auto-backup --setup-cron

# View help
auto-backup --help
```

## Configuration
Edit /etc/auto-backup.conf to customize:
```bash
# Source directory to backup
SOURCE_DIR="/home/user/data"

# Backup destination
DEST_DIR="/var/backups"
```

## Uninstall

### Debian/Ubuntu
```bash
sudo dpkg -r auto-backup
```

## Documentation

| File | Language | Description |
|------|----------|-------------|
| `README.md` | English | Project overview |

## File Permissions Explained

- **755 (rwxr-xr-x)**: Executable files - can be run directly
- **644 (rw-r--r--)**: Non-executable files - libraries, configs, docs

## License

MIT License - See [LICENSE](LICENSE) file.

## Author

Hani Anvari, Saeed Razzaghi, MohammadReza Ganji, Navid Bagherian
