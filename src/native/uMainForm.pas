{ The game's window. It holds the Flash Player control with the main movie, starts MegaByte.exe for the hub, and receives
  its messages. The class, unit and event names are original, the others ours. }
unit uMainForm;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, Classes, IniFiles, WinFiles, Desktop, uConstances, uLogger, uDebugWindow, uSettings, uLists, uFlashManager,
  uFlashManagerAS3, uUtils, uRadicaManager;

type
  TPointerMessage = record  // TMsg, without the window and the time
    Message: LongWord;      // 0004
    WParam, LParam: LongWord;
    X, Y: Integer;          // 0014, 0018: the mouse on the screen
  end;

  TMainForm = class(TWindow)
  private
    FFigure: WideString;                // 0300: the last text from the hub
    FClassName, FWindowName, FExePath: AnsiString;  // 0310, 0314, 0318: of the hub program
    FOldWidth, FOldHeight, FOldBits: Integer;       // 031C, 0320, 0324
    FFullScreen: Boolean;               // 0328
    procedure ReadConfig;
    procedure StartMegaByte;
    procedure StopMegaByte;
    procedure StartUpdater;
    procedure SaveDisplayMode;
  public
    Page: TPageWindow;                  // 02FC: only while it is open
    UpdateList, TrunkList: TUpdateList; // 0304, 0308
    Settings: TSettings;                // 030C
    Flash: TFlashPlayer;                // 032C
    FlashManager: TFlashManager;        // 0330
    FlashAS3: TFlashAS3;                // 0334
    procedure FormCreate;
    procedure FormDestroy;
    procedure FormClose(var Action: Byte);
    procedure FlashContainerFSCommand(Sender: TObject; const Command, Args: WideString);
    procedure WMCopyData(Id: LongWord; const Data: AnsiString);
    procedure ApplicationEventsMessage(const Msg: TPointerMessage; var Handled: Boolean);
    procedure FullScreen;
    procedure Windowed;
    procedure Quit;
    procedure Restart;
    procedure OpenUrl(const Id: AnsiString; Width, Height: Integer; const Url: WideString);
  end;

const
  { What the hub program puts into dwData of its WM_COPYDATA messages }
  HubMessage = $0E321AB2;

var
  MainForm: TMainForm;  // 004CE214

implementation

const
  WM_KEYDOWN = $100;
  WM_LBUTTONDOWN = $201;
  WM_RBUTTONDOWN = $204;
  VK_APPS = $5D;

// 004C5E04
procedure TMainForm.FormCreate;
var
  Admin: AnsiString;
begin
  ClientWidth := 800;
  ClientHeight := 600;
  ExeBuild := GetExeBuild;
  FilesBuild := GetFilesBuild;
  if Administrator then
    Admin := 'Yes'
  else
    Admin := 'No';
  DebugLog('Application Build: ' + IntToStr(ExeBuild), dkNormal, dsProgram);
  DebugLog('Files Build: ' + FilesBuild, dkNormal, dsProgram);
  DebugLog('Your OS System: ' + OsName(Os), dkNormal, dsProgram);
  DebugLog('Is running as Administrator: ' + Admin, dkNormal, dsProgram);
  IsOnline;
  ReadConfig;
  Settings := TSettings.Create;
  Page := nil;
  UpdateList := TUpdateList.Create('update', Settings.Store, 'Store.xml');
  TrunkList := TUpdateList.Create('trunkupdate', Settings.TrunkStore, 'Trunk.xml');
  Flash := TheDesktop.NewFlashPlayer(Self);
  Flash.Visible := 1;
  Flash.Top := 0;
  Flash.Left := 0;
  Flash.Width := 800;
  Flash.Height := 600;
  Flash.OnFSCommand := FlashContainerFSCommand;
  FlashManager := TFlashManager.Create(Flash);
  FlashAS3 := TFlashAS3.Create;
  StartMegaByte;
end;

// 004C61B0
procedure TMainForm.FlashContainerFSCommand(Sender: TObject; const Command, Args: WideString);
begin
  if Command = 'SendMsg' then
  begin
    FlashLog.Write('Receive from Flash: command = ' + Command + ' with args = ' + Args);
    FlashManager.Receive(Args);
  end;
end;

// 004C62B0
procedure TMainForm.FormDestroy;
begin
  UpdateList.Free;
  TrunkList.Free;
  Settings.Free;
  Flash.Free;
  FlashManager.Free;
  FlashAS3.Free;
  if Page <> nil then
    Page.Free;
  if DebugWindow <> nil then
    DebugWindow.Free;
end;

// 004C631C. Whatever the message says, it means that the program could not be started
procedure TMainForm.StartMegaByte;
begin
  if not TheDesktop.StartProgram(FExePath) then
  begin
    TheDesktop.ShowMessage('The Funkey Hub does not seem to be connected. Please check and try again.');
    FlashLog.Write('MegaByte is not connected. Please check and try again.');
    TheDesktop.Terminate;
  end;
end;

// 004C6460
procedure TMainForm.StopMegaByte;
begin
  TheDesktop.QuitWindow(FClassName, FWindowName);
end;

// 004C6494. The window does not close by itself: the movie saves first and then sends <radicaclose/>
procedure TMainForm.FormClose(var Action: Byte);
begin
  Action := 0;  // caNone
  FlashManager.Send('<?xml version="1.0" encoding="UTF-8"?><commands><radicaclose /></commands>');
end;

// 004C6544. The hub program sends the same figure again and again
procedure TMainForm.WMCopyData(Id: LongWord; const Data: AnsiString);
var
  Text: WideString;
begin
  if Id = HubMessage then
  begin
    Text := Data;
    DebugLog('BityByte recv: ' + Text, dkNormal, dsHub);
    if FFigure <> Text then
      FlashManager.Receive('ID:' + Text);
    FFigure := Text;
  end;
  // then the message goes on to TForm
end;

// 004C6680. After an error the program goes on until Windows delivers the end message
procedure TMainForm.ReadConfig;
var
  Name, Client: AnsiString;
  Config: TIniFile;
begin
  Name := '..\Config.ini';
  if not FileExists(Name) then
  begin
    FlashLog.Write('Error occured on loading configuration file.');
    TheDesktop.ShowMessage('Error occured processing the configuration file.');
    TheDesktop.Terminate;
  end;
  Config := TIniFile.Create(LocalPath(Name));
  Client := Config.ReadString('Common', 'ClientType', '');
  if Client = '' then
  begin
    FlashLog.Write('Error occured on processing configuration file.');
    TheDesktop.ShowMessage('Error occured processing the configuration file.');
    TheDesktop.Terminate;
  end;
  FClassName := Config.ReadString(Client, 'ClassName', '');
  FWindowName := Config.ReadString(Client, 'WindowName', '');
  FExePath := Config.ReadString(Client, 'ExePath', '');
  if (FClassName = '') or (FWindowName = '') or (FExePath = '') then
  begin
    FlashLog.Write('Error occured on processing parameters of configuration file.');
    TheDesktop.ShowMessage('Error occured processing the configuration file.');
    TheDesktop.Terminate;
  end;
end;

// 004C69F8. Keeps Flash Player's own menu away and tells the movie about right clicks
procedure TMainForm.ApplicationEventsMessage(const Msg: TPointerMessage; var Handled: Boolean);
begin
  if Msg.Message = WM_KEYDOWN then
  begin
    if Msg.WParam = VK_APPS then
    begin
      Handled := True;
      Exit;
    end;
    if (Msg.WParam = 0) and (Msg.LParam = 0) then
      IdleKeys := 0;
  end;
  case Msg.Message of
    $204..$206, $A4..$A6:  // everything of the right mouse button
      begin
        if Msg.Message = WM_RBUTTONDOWN then
          FlashManager.Send('<?xml version="1.0" encoding="UTF-8"?><commands><rightclick x="' +
            IntToStr(Msg.X - MainForm.OriginX) + '" y="' + IntToStr(Msg.Y - MainForm.OriginY) + '"/></commands>');
        Handled := True;
      end;
  end;
  if (Msg.Message = WM_LBUTTONDOWN) or (Msg.Message = WM_RBUTTONDOWN) then
    if (Page <> nil) and Page.Active then
      PageWait := 0;
end;

// 004C6BF4. See uRadicaManager for what the copy does
procedure TMainForm.StartUpdater;
var
  Updater: AnsiString;
begin
  Updater := AppPath + 'UBFunkeys_Update.exe';
  if (NewExeFile <> '') and FileExists(AppPath + 'update' + '\' + NewExeFile) then
    CopyFile(AppPath + 'update' + '\' + NewExeFile, Updater, True)
  else
    CopyFile(TheDesktop.ExeName, Updater, True);
  if FileExists(Updater) then
  begin
    TheDesktop.Open(Updater, AppPath);
    Sleep(0);
    TheDesktop.Terminate;
  end;
end;

// 004C6DDC. Switches the screen to 800 x 600 and moves the borders of the window outside it
procedure TMainForm.FullScreen;
begin
  if not FFullScreen then
    SaveDisplayMode;
  TheDesktop.SetDisplayMode(800, 600, FOldBits);
  SetBounds(Left - OriginX, Top - OriginY, (Width - ClientWidth) + TheDesktop.ScreenWidth,
    (Height - ClientHeight) + TheDesktop.ScreenHeight);
  FFullScreen := True;
end;

// 004C6EC8
procedure TMainForm.Windowed;
begin
  if not FFullScreen then
    Exit;
  TheDesktop.SetDisplayMode(FOldWidth, FOldHeight, FOldBits);
  MainForm.Left := TheDesktop.AllScreensWidth div 2 - MainForm.Width div 2;
  MainForm.Top := TheDesktop.AllScreensHeight div 2 - MainForm.Height div 2;
  FFullScreen := False;
end;

// 004C6F88
procedure TMainForm.SaveDisplayMode;
begin
  FOldBits := TheDesktop.ColorBits;
  FOldWidth := TheDesktop.ScreenWidth;
  FOldHeight := TheDesktop.ScreenHeight;
end;

// 004C7058
procedure TMainForm.Quit;
begin
  if Updates[urLoad].State = ussDone then
    StartUpdater;
  StopMegaByte;
  Windowed;
  TheDesktop.Terminate;
end;

// 004C70CC. The same: nothing starts the game again
procedure TMainForm.Restart;
begin
  Quit;
end;

// 004C70D4. The size is not used
procedure TMainForm.OpenUrl(const Id: AnsiString; Width, Height: Integer; const Url: WideString);
begin
  if Page <> nil then
    Exit;
  Page := TheDesktop.NewPageWindow;
  Page.Open(Id, Url);
  Page.Free;
  Page := nil;
end;

end.
