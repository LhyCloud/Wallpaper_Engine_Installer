; 脚本由 Inno Setup 脚本向导 生成！
; 有关创建 Inno Setup 脚本文件的详细资料请查阅帮助文档！

#define MyAppName "Wallpaper Engine"
#define MyAppVersion "v2.6.21"
#define MyAppPublisher "Steam"
#define MyAppURL "https://steamcommunity.com/app/431960/workshop/"
#define MyAppExeName "launcher.exe"

[code]
; 注: 默认勾选同意
procedure InitializeWizard();
begin
WizardForm.LICENSEACCEPTEDRADIO.checked:= true;
end;

[Setup]
; 注: AppId的值为单独标识该应用程序。
; 不要为其他安装程序使用相同的AppId值。
; (若要生成新的 GUID，可在菜单中点击 "工具|生成 GUID"。)
AppId={{AB2BB201-6DA1-48D3-9CF5-84BE903B6791}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
;AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultGroupName={#MyAppName}
DefaultDirName={autopf}\{#MyAppName}
DisableProgramGroupPage=yes
LicenseFile=C:\Users\Administrator\Desktop\xieyi.txt
InfoBeforeFile=C:\Users\Administrator\Desktop\xieyi.txt
InfoAfterFile=C:\Users\Administrator\Desktop\xieyi.txt
; 以下行取消注释，以在非管理安装模式下运行（仅为当前用户安装）。
;PrivilegesRequired=lowest
OutputDir=C:\Users\Administrator\Desktop
OutputBaseFilename=Wallpaper_Engine_{#MyAppVersion}_Setup
SetupIconFile=C:\Users\Administrator\Desktop\111.ico
Compression=lzma
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "chinesesimp"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: checkablealone
Name: "createShortcut"; Description: "创建开始菜单快捷方式"; GroupDescription: "{cm:AdditionalIcons}"; Flags: checkablealone

[Files]
Source: "C:\Wallpaper Engine\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Wallpaper Engine\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

; 注意: 不要在任何共享系统文件上使用“Flags: ignoreversion”

[Icons]
;开始文件夹根目录Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}";Tasks: createShortcut
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{app}\unins000.exe" ;Tasks: createShortcut
Name: "{group}\Steam创意工坊"; Filename: "{#MyAppURL}";Tasks: createShortcut
Name: "{group}\Steam创意工坊壁纸下载站"; Filename: "http://steamworkshop.download/";Tasks: createShortcut
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent

