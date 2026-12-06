# Windows Repair Toolkit

A lightweight Windows 10/11 troubleshooting and maintenance toolkit. Repairs common Windows system issues, restores network connectivity, and cleans temporary files using built-in Windows utilities.

---

## What This Is

Windows Repair Toolkit is a collection of `.cmd` scripts and Windows command-line utilities designed to simplify system troubleshooting, repair, and maintenance.

Whether you're dealing with network connectivity issues, corrupted Windows system files, or unnecessary temporary files, this toolkit brings essential Windows repair operations together in one simple, menu-driven interface.

This is not a debloating or aggressive optimization tool. It does not intentionally remove core Windows features, disable essential services, or make unnecessary system modifications. Every included operation is focused on troubleshooting, repairing, or maintaining Windows.

## What's Inside

- **Network Repair** — Utilities for resetting Winsock, restoring TCP/IP configuration, renewing IP addresses, and clearing the DNS resolver cache.
- **Windows Repair** — DISM and System File Checker (SFC) utilities for diagnosing and repairing Windows component store and system file corruption.
- **File Cleanup** — Removes temporary files from Windows and the current user's temporary directories.
- **Event Log Management** — Optional utility for clearing accessible Windows Event Logs when necessary.
- **Menu-Driven Interface** — A simple command-line interface with organized sections, administrator elevation, and confirmation prompts.

## Features

### Network Repair
- Reset Winsock Catalog
- Reset TCP/IP Stack
- Release Current IP Address
- Renew IP Address
- Flush DNS Cache
- Run All Network Repair Commands

### Windows Repair
- DISM Component Store Health Check
- DISM Component Store Scan
- DISM Restore Health
- System File Checker (`sfc /scannow`)
- Recommended DISM + SFC Repair Sequence

### File Cleanup & Maintenance
- Clean User Temporary Files
- Clean Windows Temporary Files
- Clean Both Temporary Directories
- Clear Accessible Windows Event Logs

## ⚠️ Before You Run Anything

These operations can make changes to your Windows installation and network configuration. Please review the following before using the toolkit:

- **Administrator Privileges:** The toolkit automatically requests administrator permissions when launched.
- **Network Resets:** Winsock and TCP/IP resets can temporarily interrupt network connectivity. A restart may be required.
- **IP Configuration:** Review custom static IP and DNS settings after performing network resets.
- **System Repairs:** DISM and SFC operations can take time. Do not close the command window while repairs are running.
- **Temporary Files:** Files currently in use may be skipped during cleanup.
- **Event Logs:** Clearing Windows Event Logs permanently removes diagnostic records that may be useful for investigating system errors, crashes, and other problems. Use this option only when necessary.

I recommend creating a System Restore Point before performing significant system maintenance.

## Installation

1. Clone or download this repository.
2. Extract the downloaded files if necessary.
3. Locate `Windows-Repair-Toolkit.cmd`.
4. Run the file.
5. Approve the Windows Administrator permission prompt.
6. Select the repair or maintenance operation from the menu.

No third-party software is required.

## Compatibility

- Windows 10
- Windows 11

Designed for standard Windows installations using built-in Windows command-line utilities.

## Roadmap

- [ ] Add automated diagnostic reports
- [ ] Implement detailed operation logging
- [ ] Expand Windows Update troubleshooting tools
- [ ] Add disk health and integrity checks
- [ ] Introduce additional network diagnostics
- [ ] Add individual undo or recovery options where technically possible
- [ ] Expand Windows system maintenance utilities

## Connect

- **Website:** [guns.lol/lanidrac](https://guns.lol/lanidrac)
- **Discord:** [discord.com/invite/97mRCyKzFc](https://discord.com/invite/97mRCyKzFc)
- **Instagram:** [@lanidrac.co](https://instagram.com/lanidrac.co/)
- **GitHub:** [@lowk-lan](https://github.com/lowk-lan)
- **Reddit:** [u/lowk-lan](https://reddit.com/user/lowk-lan/)

## Contributing

Suggestions, bug reports, and contributions are welcome.

Please test scripts before submitting changes and document any new commands or modifications. Contributions should prioritize system stability, reliability, and transparency.

## License

Licensed under the MIT License. See [LICENSE](LICENSE) for details.

## Disclaimer

This project is provided as-is, without warranty of any kind. The maintainer is not responsible for system damage, data loss, network interruptions, or other issues resulting from the use or misuse of these tools.

Always review scripts before executing them and maintain appropriate backups of important data.

---

**Windows Repair Toolkit**

*Simplifying Windows Troubleshooting, Repair & Maintenance.*