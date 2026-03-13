; OpenClaw Windows 安装脚本 (Inno Setup)
; 这是一个安装程序模板，会自动检测/安装Node.js并配置OpenClaw

[Setup]
AppName=OpenClaw
AppVersion=2026.3.8
AppPublisher=OpenClaw
DefaultDirName={autopf}\OpenClaw
DefaultGroupName=OpenClaw
OutputBaseFilename=OpenClaw-Setup
Compression=lzma2
SolidCompression=yes
PrivilegesRequired=admin

[Languages]
Name: "chinesesimplified"; MessagesFile: "compiler:Languages\ChineseSimplified.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"

[Files]
; 暂时不包含任何文件，安装过程会联网下载
Source: "install.bat"; DestDir: "{app}"; Flags: ignoreversion

[Run]
; 安装完成后自动运行配置
Filename: "{app}\install.bat"; StatusMsg: "正在安装 OpenClaw..."; Flags: waituntilterminated

[Code]
// 检测Node.js是否已安装
function IsNodeInstalled(): Boolean;
var
  ResultCode: Integer;
begin
  Result := Exec('node', '--version', '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
end;

// 下载并安装Node.js
procedure InstallNode();
var
  ResultCode: Integer;
begin
  // 这里可以添加自动下载安装Node.js的逻辑
  MsgBox('请先安装 Node.js 22+: https://nodejs.org/', mbInformation, MB_OK);
end;

procedure InitializeWizard();
begin
  // 可以在向导中显示一些说明
end;
