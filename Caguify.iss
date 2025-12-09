; ╭──────────────────────────────────────────────────────────╮
; │          Caguify Installer - Ultimate Edition           │
; ╰──────────────────────────────────────────────────────────╯

[Setup]
AppName=Caguify
AppVersion=1.0.0
AppPublisher=Syndicate Corp.
AppPublisherURL=https://www.draxar.com
VersionInfoVersion=1.0.0.0
VersionInfoDescription=Cague un fichier sur le web
;PrivilegesRequired=none
;PrivilegesRequiredOverridesAllowed=dialog
DefaultDirName={autopf}\Caguify
DefaultGroupName=Caguify
DisableProgramGroupPage=yes
DisableDirPage=no
OutputDir=.
OutputBaseFilename=Caguify_Installer
Compression=lzma2/ultra64
SolidCompression=yes
LZMAUseSeparateProcess=yes
WizardStyle=modern
SetupIconFile=caguify.ico

[Files]
Source: "Caguify.ps1"; DestDir: "{app}"; Flags: ignoreversion
Source: "caguify.ico"; DestDir: "{app}"; Flags: ignoreversion

[Registry]
; Right-click on EVERY file → "Caguify" at the top with cute icon
Root: HKCR; Subkey: "*\shell\Caguify"; ValueType: string; ValueName: "";        ValueData: "Caguify";                Flags: uninsdeletekey
Root: HKCR; Subkey: "*\shell\Caguify"; ValueType: string; ValueName: "Icon";     ValueData: """{app}\caguify.ico"",0"; Flags: uninsdeletevalue
Root: HKCR; Subkey: "*\shell\Caguify"; ValueType: string; ValueName: "Position"; ValueData: "Top";                    Flags: uninsdeletevalue

; The actual command (double quotes everywhere so paths with spaces don't cry)
Root: HKCR; Subkey: "*\shell\Caguify\command"; ValueType: string; ValueName: "";        ValueData: "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\Caguify.ps1"" ""%1"""; Flags: uninsdeletekey

; Bonus: hide PowerShell window completely (pure stealth)
Root: HKCR; Subkey: "*\shell\Caguify"; ValueType: string; ValueName: "HasLUAShield"; ValueData: ""; Flags: uninsdeletevalue

[Icons]
; Start menu shortcut (optional but cute)
Name: "{autoprograms}\Caguify"; Filename: "{app}\Caguify.ps1"; IconFilename: "{app}\caguify.ico"; WorkingDir: "{app}"; Comment: "Cague instantly"

[Run]
; Optional: open readme or scream "installed" after finish
; Filename: "{app}\Caguify.ps1"; Description: "Launch Caguify now"; Flags: nowait postinstall runasoriginaluser

[UninstallDelete]
; Nuke everything including possible leftover files
Type: filesandordirs; Name: "{app}"

[Code]
procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usUninstall then begin
    // Extra safety: delete the entire key tree even if something went wrong
    RegDeleteKeyIncludingSubkeys(HKCR, '*\shell\Caguify');
  end;
end;
