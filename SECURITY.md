# Security Policy — AccessLens (Binary Crafts Limited)

## Reporting a Vulnerability
Please report security vulnerabilities responsibly by emailing **support@binarycrafts.co.uk** with subject `[SECURITY] AccessLens`.

## Security Guarantees
- **Strictly read-only:** AccessLens never calls `SetAccessControl`, modifies NTFS DACLs, or writes to Active Directory.
- **Zero telemetry:** All scanning, group expansion, drift diffing, and offline ECDSA P-256 licence verification execute locally.
- **Code signing:** Every Windows executable (`AccessLens.Wpf.exe`, `accesslens.exe`) is Authenticode-signed and timestamped by **Binary Crafts Limited** via Microsoft Azure Artifact Signing.
- **Report safety:** HTML reports encode all paths/principals against XSS; CSV exports neutralize spreadsheet formula injection (`=`, `+`, `-`, `@`, leading whitespace/tabs).
