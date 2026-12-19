; Inno Setup script, built by the CI workflow (see .github/workflows/build.yml)
[Setup]
AppId={{8E4F1A93-27C6-4B5D-9A0E-D36B71F2C845}
AppName=TheG7
AppVersion=0.1.0
AppPublisher=uFx
DefaultDirName={autopf}\TheG7
DisableProgramGroupPage=yes
SourceDir=..
OutputDir=installer\Output
OutputBaseFilename=TheG7-Setup
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin

[Types]
Name: "full"; Description: "Full installation"
Name: "custom"; Description: "Custom installation"; Flags: iscustom

[Components]
Name: "vst3"; Description: "VST3 plugin"; Types: full custom; Flags: fixed
Name: "standalone"; Description: "Standalone application"; Types: full

[Files]
Source: "dist\VST3\TheG7.vst3\*"; DestDir: "{commoncf64}\VST3\TheG7.vst3"; Flags: recursesubdirs createallsubdirs ignoreversion; Components: vst3
Source: "dist\Standalone\TheG7.exe"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist; Components: standalone

[Icons]
Name: "{autoprograms}\TheG7"; Filename: "{app}\TheG7.exe"; Components: standalone
