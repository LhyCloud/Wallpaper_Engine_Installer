#define MyAppName "Wallpaper Engine"
#define MyAppVersion "v2.8.42"
#define MyAppPublisher "Steam"
#define MyAppURL "https://steamcommunity.com/app/431960/workshop/"
#define MyAppExeName "launcher.exe"

[code]
// 注: 默认勾选同意。
procedure InitializeWizard();
begin
  WizardForm.LICENSEACCEPTEDRADIO.checked := true;
end;

[Setup]
AppId={{AB2BB201-6DA1-48D3-9CF5-84BE903B6791}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
AllowNoIcons=yes
LicenseFile=xieyi.txt
InfoBeforeFile=xieyi.txt
InfoAfterFile=xieyi.txt
OutputDir=.
OutputBaseFilename=Wallpaper_Engine_{#MyAppVersion}_Setup
SetupIconFile=wpe.ico
; 压缩方式: LZMA2（多线程）+ 固实，体积与 lzma 持平，编译更快
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "chinesesimp"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: checkablealone
Name: "createShortcut"; Description: "创建开始菜单快捷方式"; GroupDescription: "{cm:AdditionalIcons}"; Flags: checkablealone

[Files]
Source: "wallpaper_engine\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "wallpaper_engine\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

; 注意: 不要在任何共享系统文件上使用“Flags: ignoreversion”

; 保证本地壁纸目录存在（空目录不会被 [Files] 复制，所以单独建）
; 权限: WPE 把 config.json、projects 都放在安装目录里，所以整个安装目录对 Users 组放开修改（便携版做法）
[Dirs]
Name: "{app}"; Permissions: users-modify
Name: "{app}\projects\myprojects"; Permissions: users-modify

[Icons]
;开始文件夹根目录Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}";Tasks: createShortcut
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{app}\unins000.exe" ;Tasks: createShortcut
Name: "{group}\Steam创意工坊"; Filename: "{#MyAppURL}";Tasks: createShortcut
Name: "{group}\Steam创意工坊壁纸下载站"; Filename: "http://steamworkshop.download/";Tasks: createShortcut
Name: "{group}\安装包仓库"; Filename: "https://github.com/LhyCloud/Wallpaper_Engine_Installer";Tasks: createShortcut
; 指向本地壁纸目录的文件夹快捷方式
Name: "{group}\本地壁纸目录"; Filename: "{app}\projects\myprojects"; WorkingDir: "{app}\projects\myprojects"; Comment: "Wallpaper Engine 本地壁纸工程存放目录"; Tasks: createShortcut
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
; 文件复制完之后再把整棵目录树（含已复制的文件）的写权限放给 Users，确保非管理员运行也能保存配置/壁纸
Filename: "icacls.exe"; Parameters: """{app}"" /grant *S-1-1-0:(OI)(CI)M /T /C /Q"; StatusMsg: "正在设置安装目录写入权限…"; Flags: runhidden waituntilterminated
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
; 卸载时删除程序运行时生成的数据；最后一条 filesandordirs 删空 {app} 自身（Inno 只会在目录为空时删）
Type: filesandordirs; Name: "{app}\projects"
Type: filesandordirs; Name: "{app}\cache"
Type: filesandordirs; Name: "{app}\config.json"
Type: filesandordirs; Name: "{app}\anticrash"
Type: filesandordirs; Name: "{app}"
