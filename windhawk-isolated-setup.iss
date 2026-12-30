; Inno Setup script for Windhawk Isolated.
;
; Produces windhawk-isolated-setup.exe: a per-session isolated portable
; install of Windhawk whose engine DLLs are replaced with the CI-built ones.
;
; The file tree under staging/ is prepared by the CI job:
;   * official Windhawk portable (ramensoftware/windhawk 2.0.0-beta.1,
;     extracted from windhawk_setup.exe with /S /PORTABLE /LANG=1033 /D=<dir>)
;   * engine DLLs overwritten with CI-built windhawk-win32.dll / windhawk-x64.dll /
;     windhawk-arm64.dll into Engine/<ver>/<32|64|arm64>/windhawk.dll

#define MyAppName "Windhawk Isolated"
#define MyAppVersion "2.0.0-beta.1"
#define MyAppPublisher "EggY0lk"
#define MyAppURL "https://github.com/EggY0lk/windhawk"
#define MyAppExe "windhawk.exe"

[Setup]
AppId={1F3A2B4C-5D6E-4F80-9A1B-2C3D4E5F6A7B}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName={localappdata}\WindhawkPortable
DefaultGroupName={#MyAppName}
AllowNoIcons=yes
PrivilegesRequired=lowest
CreateUninstaller=yes
ChangesEnvironment=no
Compression=lzma
SolidCompression=yes
OutputDir=output
OutputBaseFileName=windhawk-isolated-setup

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Files]
Source: "staging\*"; DestDir: "{app}"; Flags: recursesubdirs createallsubdirs
Source: "LICENSE"; DestDir: "{app}"

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExe}"
Name: "{group}\Uninstall {#MyAppName}"; Filename: "{uninstallexe}"

[UninstallDelete]
Type: filesandordirs; Name: "{app}"
