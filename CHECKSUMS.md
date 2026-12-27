# SHA256 Checksums - Firewall Orphan Cleaner

## Version 1.1.0 (December 27, 2026)

### Files

| File | Size | SHA256 |
|------|------|--------|
| FirewallOrphanCleaner.exe | 51.50 KB | 53ba03da3530c456333b68bdfc99fdc45e010a47d368d53ca43c86bcc7d07f69 |

### How to Verify

PowerShell:
```powershell
$actual = (Get-FileHash '.\FirewallOrphanCleaner.exe' -Algorithm SHA256).Hash.ToLower()
Write-Host "SHA256: $actual"
```

---

**المطور:** Mohamed Basel  
**الإصدار:** 1.1.0.0  
**التاريخ:** December 27, 2026
