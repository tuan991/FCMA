; Compile with ISCC /DPayloadDir=... /DOutputPath=... installer.iss
; Add /DWindows10Preview for the Windows 10 22H2 compatibility preview.
#ifndef PayloadDir
  #error PayloadDir must point to the binary-only staging folder.
#endif

#define FCMAVersion "0.2.0"
#ifdef Windows10Preview
  #define FCMAMinVersion "10.0.19045"
  #define FCMASetupName "FCMA-Setup-Windows10-x64"
#else
  #define FCMAMinVersion "10.0.22000"
  #define FCMASetupName "FCMA-Setup-Windows11-x64"
#endif
#ifndef OutputPath
  #error OutputPath must point to the installer output folder.
#endif

[Setup]
AppId={{DE73CA1C-4691-44EF-AD7F-48F93DD0A357}
AppName=FCMA
AppVersion={#FCMAVersion}
#ifdef Windows10Preview
AppVerName=FCMA {#FCMAVersion} (Windows 10 Compatibility Preview)
#endif
AppPublisher=tuan991
AppPublisherURL=https://github.com/tuan991/FCMA
DefaultDirName={localappdata}\Programs\FCMA
DefaultGroupName=FCMA
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion={#FCMAMinVersion}
OutputDir={#OutputPath}
OutputBaseFilename={#FCMASetupName}
SetupIconFile=..\assets\fcma.ico
UninstallDisplayIcon={app}\fcma.exe
VersionInfoProductName=FCMA
VersionInfoDescription=FCMA Setup
LicenseFile={#PayloadDir}\LICENSE.txt
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
DisableWelcomePage=no
CloseApplications=yes
RestartApplications=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: desktopicon; Description: "Create a desktop shortcut"; Flags: unchecked

[Files]
Source: "{#PayloadDir}\fcma.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PayloadDir}\fcma-guard.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PayloadDir}\vcruntime140.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PayloadDir}\vcruntime140_1.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PayloadDir}\LICENSE.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PayloadDir}\THIRD-PARTY-LICENSES.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#PayloadDir}\fonts\*"; DestDir: "{app}\fonts"; Flags: ignoreversion
Source: "{#PayloadDir}\brand\fcma-liquid-glass.png"; DestDir: "{app}\brand"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\FCMA"; Filename: "{app}\fcma.exe"; Parameters: "--open-settings"; WorkingDir: "{app}"; IconFilename: "{app}\fcma.exe"; AppUserModelID: "tuan991.FCMA"
Name: "{autodesktop}\FCMA"; Filename: "{app}\fcma.exe"; Parameters: "--open-settings"; WorkingDir: "{app}"; IconFilename: "{app}\fcma.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\fcma.exe"; Description: "Open FCMA"; Flags: nowait postinstall skipifsilent
Filename: "{app}\fcma.exe"; WorkingDir: "{app}"; Flags: nowait skipifnotsilent; Check: IsFCMAUpdate

[Code]
function IsFCMAUpdate: Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 1 to ParamCount do
  begin
    if CompareText(ParamStr(I), '/FCMAUPDATE') = 0 then
    begin
      Result := True;
      Exit;
    end;
  end;
end;
