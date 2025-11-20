; ------------------------------------
; MetaTube Installer Script (FINAL FIXED)
; ------------------------------------
[Languages]
Name: "chs"; MessagesFile: "compiler:Languages\ChineseSimplified.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"

[Setup]
AppName=MetaTube
AppVersion=1.3.2
AppPublisher=新疆萌森软件开发工作室
DefaultDirName={autopf}\metatube
DefaultGroupName=metatube
DisableProgramGroupPage=yes
OutputBaseFilename=metatube-setup
SetupIconFile=icon.ico
Compression=lzma
SolidCompression=yes
WizardStyle=modern
OutputDir=dist
UninstallDisplayName=MetaTube
UninstallDisplayIcon={app}\icon.ico
AppSupportURL=https://github.com/QYG2297248353/AMMDS-Docker
AppUpdatesURL=https://github.com/QYG2297248353/MataTube-Launcher
AppPublisherURL=https://github.com/metatube-community/

; 以管理员方式安装
PrivilegesRequired=admin

ArchitecturesInstallIn64BitMode=x64compatible

; ------------------------------------
; 安装前删除
; ------------------------------------
[InstallDelete]
Type: files; Name: "{localappdata}\IconCache.db"

; ------------------------------------
; 安装文件
; ------------------------------------
[Files]
Source: "dist\MetaTube-Launcher.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "dist\metatube.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "dist\icon.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "dist\logo.ico"; DestDir: "{app}"; Flags: ignoreversion

; ------------------------------------
; 用户可选功能
; ------------------------------------
[Tasks]
Name: "desktopicon"; Description: "创建桌面图标"; Flags: unchecked
Name: "startmenu"; Description: "创建开始菜单项"; Flags: unchecked


; ------------------------------------
; 快捷方式
; ------------------------------------
[Icons]
Name: "{group}\MetaTube"; Filename: "{app}\MetaTube-Launcher.exe"; IconFilename: "{app}\icon.ico"; Tasks: startmenu
Name: "{commondesktop}\MetaTube"; Filename: "{app}\MetaTube-Launcher.exe"; IconFilename: "{app}\logo.ico"; Tasks: desktopicon

; ------------------------------------
; 安装完成界面执行
; ------------------------------------
[Run]
Filename: "{app}\MetaTube-Launcher.exe"; Description: "启动 MetaTube"; Flags: nowait postinstall skipifsilent
Filename: "https://ammds.lifebus.top/"; Description: "打开官方文档"; Flags: shellexec postinstall skipifsilent


; ------------------------------------
; 卸载前强制停止
; ------------------------------------
[Code]
procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usUninstall then begin
    RegDeleteValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Run', 'MetaTube Launcher');
  end;
end;

[UninstallRun]
Filename: "{app}\MetaTube-Launcher.exe"; Parameters: "--uninstall"; Flags: runhidden waituntilterminated skipifdoesntexist; RunOnceId: stopApp
Filename: "cmd.exe"; Parameters: "/C taskkill /F /IM MetaTube-Launcher.exe"; Flags: runhidden; RunOnceId: killLauncher
Filename: "cmd.exe"; Parameters: "/C taskkill /F /IM metatube.exe"; Flags: runhidden; RunOnceId: killMetaTube
