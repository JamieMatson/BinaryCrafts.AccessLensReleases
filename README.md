# BinaryCrafts AccessLens — Public Releases & Issue Tracker

**AccessLens** is a strictly read-only, Authenticode-signed Windows NTFS & Active Directory permissions auditor built by **Binary Crafts Limited** (`https://accesslens.binarycrafts.co.uk/`).

This public repository hosts release metadata, SHA-256 checksums, automation examples, EULA, and community issue tracking (source code is proprietary).

## Official Signed Downloads (`v1.0.0`)
- Website & Downloads: https://accesslens.binarycrafts.co.uk/#download
- Standalone Windows x64 ZIP (bundled .NET 10): https://accesslens.binarycrafts.co.uk/releases/AccessLens-1.0.0-win-x64-standalone.zip
- Lightweight Windows x64 ZIP (requires .NET 10 Desktop Runtime): https://accesslens.binarycrafts.co.uk/releases/AccessLens-1.0.0-win-x64-lightweight.zip
- Published SHA-256 Checksums: https://accesslens.binarycrafts.co.uk/releases/SHA256SUMS.txt

## Verify Signature & Checksum (PowerShell)
```powershell
Get-FileHash .\AccessLens-1.0.0-win-x64-standalone.zip -Algorithm SHA256
Get-AuthenticodeSignature .\AccessLens.Wpf.exe, .\accesslens.exe
```

## 10-Second Demo (Zero Setup)
```powershell
.\accesslens.exe --demo --out-html demo-audit.html
```

## Verified CLI Reference
```powershell
.\accesslens.exe scan --path "\\FS01\Shares" --depth 8 --out-json today.accesslens.json --out-html audit.html --fail-on-risk high
.\accesslens.exe diff --baseline baseline.accesslens.json --current today.accesslens.json --out-html drift.html --fail-on-drift
.\accesslens.exe lookup --snapshot today.accesslens.json --principal "CORP\jsmith" --out-csv jsmith-access.csv
.\accesslens.exe license --status --json
.\accesslens.exe update-check --json
```

## Support
Email: `support@binarycrafts.co.uk`
