[Setup]
AppId={{8C2F1E5A-3B7D-4E2A-9F61-0A1B2C3D4E5F}
AppName=Firewall Orphan Cleaner
AppVersion=1.1
DefaultDirName={autopf}\Firewall Orphan Cleaner
DefaultGroupName=Firewall Orphan Cleaner
OutputDir=Output
OutputBaseFilename=FirewallOrphanCleaner-Setup
Compression=lzma
SolidCompression=yes
ArchitecturesInstallIn64BitMode=x64compatible
CloseApplications=yes

[Files]
Source: "FirewallOrphanCleaner.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\Firewall Orphan Cleaner"; Filename: "{app}\FirewallOrphanCleaner.exe"
Name: "{autodesktop}\Firewall Orphan Cleaner"; Filename: "{app}\FirewallOrphanCleaner.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional options:"