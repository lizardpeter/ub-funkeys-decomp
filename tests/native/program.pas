{ Runs reconstructed functions for tests/native/test_program.py. Usage: program <cases> <results> <empty folder>.
  A case is an operation byte, a number of texts and the texts (32-bit length, bytes); a result is a number of texts and the
  texts. Wide text is UTF-16. }
program ProgramTests;

{$MODE DELPHI}

uses
  SysUtils, Classes, BaseUnix, Sockets, CodePage, DelphiText, XmlNodes, Timers, Desktop, Web, Threads, uConstances, uLogger,
  uDebugWindow, uCrypt, uUtils, uLists, uSettings, uRadicaManager, uCheckUpdate, uLoadUpdate, uNetManagerThread,
  uMainForm, WinFiles;

type
  TParts = array[0..8] of Integer;

  TFakeWindow = class(TWindow)
    Parts: TParts;
    function GetPart(Part: Integer): Integer; override;
    procedure SetPart(Part, Value: Integer); override;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); override;
    destructor Destroy; override;
  end;

  TFakeForm = class(TMainForm)
    Parts: TParts;
    function GetPart(Part: Integer): Integer; override;
    procedure SetPart(Part, Value: Integer); override;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); override;
  end;

  TFakeFlash = class(TFlashPlayer)
    Number: Integer;
    function GetPart(Part: Integer): Integer; override;
    procedure SetPart(Part, Value: Integer); override;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); override;
    procedure SetVariable(const Name, Value: WideString); override;
    procedure LoadMovie(const FileName: WideString); override;
    procedure Play; override;
    procedure BringToFront; override;
    function CallFunction(const Request: WideString): WideString; override;
    destructor Destroy; override;
    procedure FreeInstance; override;
  end;

  TFakePage = class(TPageWindow)
    IsActive: Boolean;
    procedure Open(const Id, Url: AnsiString); override;
    function Active: Boolean; override;
    destructor Destroy; override;
  end;

  TFakeDebug = class(TDebugWindow)
    procedure Add(const Text: WideString; Kind, Source: Byte); override;
    destructor Destroy; override;
  end;

  { For everything but the tests of TLogger itself: only collects the texts }
  TPlainLog = class(TLogger)
    Text: WideString;
    constructor Create;
    destructor Destroy; override;
    procedure Write(const S: WideString); override;
  end;

  TFakeDesktop = class(TDesktop)
    Width, Height, Bits, Guids: Integer;
    procedure ShowMessage(const Text: AnsiString); override;
    procedure Terminate; override;
    procedure Update; override;
    function ExeName: AnsiString; override;
    function Parameter: AnsiString; override;
    function Now: TDateTime; override;
    function OsVersion(out Family, Major, Minor: Integer; out Service: AnsiString): Boolean; override;
    function ExeVersion(out A, B, C, D: Integer): Boolean; override;
    function HasFlashPlayer: Boolean; override;
    function NewGuid: AnsiString; override;
    function StartProgram(const CommandLine: AnsiString): Boolean; override;
    procedure Open(const Name, Folder: AnsiString); override;
    function ShowWindow(const ClassName, WindowName: AnsiString): Boolean; override;
    function QuitWindow(const ClassName, WindowName: AnsiString): Boolean; override;
    function ScreenWidth: Integer; override;
    function ScreenHeight: Integer; override;
    function AllScreensWidth: Integer; override;
    function AllScreensHeight: Integer; override;
    function ColorBits: Integer; override;
    procedure SetDisplayMode(AWidth, AHeight, ABits: Integer); override;
    function NewWindow: TWindow; override;
    function NewFlashPlayer(Parent: TWindow): TFlashPlayer; override;
    function NewPageWindow: TPageWindow; override;
    procedure KeepOnTop(Window: TWindow; Left, Top: Integer); override;
  end;

  { Pages: the address, and four characters before the data: a status, 'cut ' for a connection that breaks off after the
    data, or 'none' }
  TFakeWeb = class(TWeb)
    Names, Pages: array of AnsiString;
    Kind, Data: AnsiString;
    At, Opened, Reads: Integer;
    procedure Find(const Url: AnsiString);
    function Online: Boolean; override;
    function Start(const Agent: AnsiString; Timeout: Integer): Boolean; override;
    function Open(const Url: AnsiString): Boolean; override;
    function Status: AnsiString; override;
    function Read(var Buffer; Size: Integer; var Done: Integer): Boolean; override;
    procedure Close; override;
    function NewHttp: TIdHTTP; override;
  end;

  TFakeHttp = class(TIdHTTP)
    procedure DoRequest(Method: Byte; const Url: AnsiString; Source, Response: TStream); override;
    destructor Destroy; override;
    procedure FreeInstance; override;
  end;

const
  PartNames: array[0..8] of AnsiString = ('Visible', 'Top', 'Left', 'Width', 'Height', 'ClientWidth', 'ClientHeight',
    'OriginX', 'OriginY');

var
  Flags: AnsiString;  // every flag with a space on both sides
  Flashes: array of TFakeFlash;
  Queue: array of TThread;
  Running: TThread;
  StopAt, TickAt: Integer;
  Cases, Results: TFileStream;
  Input, Output: array of AnsiString;
  Root: AnsiString;

function Wide(const S: AnsiString): WideString;
begin
  SetLength(Result, Length(S) div 2);
  if Result <> '' then
    Move(S[1], Result[1], Length(Result) * 2);
end;

procedure Put(const S: AnsiString);
begin
  SetLength(Output, Length(Output) + 1);
  Output[High(Output)] := S;
end;

{ The test program's own folder is C:\Game\ to the outside }
procedure PutWide(S: WideString);
var
  Raw: AnsiString;
begin
  S := WideString(UnicodeStringReplace(S, AppPath, 'C:\Game\', [rfReplaceAll]));
  SetLength(Raw, Length(S) * 2);
  if S <> '' then
    Move(S[1], Raw[1], Length(Raw));
  Put(Raw);
end;

procedure PutText(const S: AnsiString);
begin
  Put(StringReplace(S, AppPath, 'C:\Game\', [rfReplaceAll]));
end;

function Flag(const Name: AnsiString): Boolean;
begin
  Result := Pos(' ' + Name + ' ', Flags) > 0;
end;

function Number(I: Integer): AnsiString;
begin
  Result := IntToStr(I);
end;

{ Windows. The size inside the borders is 6 and 28 smaller }

function PartOf(const Parts: TParts; Part: Integer): Integer;
begin
  case Part of
    5: Result := Parts[3] - 6;
    6: Result := Parts[4] - 28;
    7: Result := Parts[2] + 3;
    8: Result := Parts[1] + 25;
  else
    Result := Parts[Part];
  end;
end;

procedure SetPartOf(var Parts: TParts; const Name: AnsiString; Part, Value: Integer);
begin
  PutText(Name + ' ' + PartNames[Part] + ' ' + Number(Value));
  case Part of
    5: Parts[3] := Value + 6;
    6: Parts[4] := Value + 28;
  else
    Parts[Part] := Value;
  end;
end;

procedure SetBoundsOf(var Parts: TParts; const Name: AnsiString; ALeft, ATop, AWidth, AHeight: Integer);
begin
  PutText(Name + ' bounds ' + Number(ALeft) + ' ' + Number(ATop) + ' ' + Number(AWidth) + ' ' + Number(AHeight));
  Parts[2] := ALeft;
  Parts[1] := ATop;
  Parts[3] := AWidth;
  Parts[4] := AHeight;
end;

function TFakeWindow.GetPart(Part: Integer): Integer;
begin
  Result := PartOf(Parts, Part);
end;

procedure TFakeWindow.SetPart(Part, Value: Integer);
begin
  SetPartOf(Parts, 'window', Part, Value);
end;

procedure TFakeWindow.SetBounds(ALeft, ATop, AWidth, AHeight: Integer);
begin
  SetBoundsOf(Parts, 'window', ALeft, ATop, AWidth, AHeight);
end;

destructor TFakeWindow.Destroy;
begin
  PutText('window free');
  inherited Destroy;
end;

function TFakeForm.GetPart(Part: Integer): Integer;
begin
  Result := PartOf(Parts, Part);
end;

procedure TFakeForm.SetPart(Part, Value: Integer);
begin
  SetPartOf(Parts, 'form', Part, Value);
end;

procedure TFakeForm.SetBounds(ALeft, ATop, AWidth, AHeight: Integer);
begin
  SetBoundsOf(Parts, 'form', ALeft, ATop, AWidth, AHeight);
end;

function TFakeFlash.GetPart(Part: Integer): Integer;
begin
  Result := 0;
end;

procedure TFakeFlash.SetPart(Part, Value: Integer);
begin
  PutText('flash ' + IntToStr(Number) + ' ' + PartNames[Part] + ' ' + IntToStr(Value));
end;

procedure TFakeFlash.SetBounds(ALeft, ATop, AWidth, AHeight: Integer);
begin
end;

procedure TFakeFlash.SetVariable(const Name, Value: WideString);
begin
  PutWide('set ' + Name);
  PutWide(Value);
end;

procedure TFakeFlash.LoadMovie(const FileName: WideString);
begin
  PutWide('movie ' + FileName);
  if (Pos(WideString('bad'), FileName) > 0) or Flag('badscreen') then
    raise Exception.Create('no such movie');
end;

procedure TFakeFlash.Play;
begin
  PutText('flash ' + IntToStr(Number) + ' play');
end;

procedure TFakeFlash.BringToFront;
begin
  PutText('flash ' + IntToStr(Number) + ' front');
end;

function TFakeFlash.CallFunction(const Request: WideString): WideString;
begin
  PutText('flash ' + IntToStr(Number) + ' call');
  PutWide(Request);
  if Pos(WideString('boom'), Request) > 0 then
    raise Exception.Create('the game does not answer');
end;

destructor TFakeFlash.Destroy;
begin
  PutText('flash ' + IntToStr(Number) + ' free');
  Flashes[Number - 1] := nil;
  inherited Destroy;
end;

{ Keeps the memory, because the program frees one twice after closing the first of three games (B0017) }
procedure TFakeFlash.FreeInstance;
begin
end;

procedure TFakePage.Open(const Id, Url: AnsiString);
begin
  PutText('page ' + Id + ' ' + Url);
end;

function TFakePage.Active: Boolean;
begin
  Result := IsActive;
end;

destructor TFakePage.Destroy;
begin
  PutText('page free');
  inherited Destroy;
end;

procedure TFakeDebug.Add(const Text: WideString; Kind, Source: Byte);
begin
  PutText('debug ' + IntToStr(Kind) + ' ' + IntToStr(Source));
  PutWide(Text);
end;

destructor TFakeDebug.Destroy;
begin
  PutText('debug free');
  inherited Destroy;
end;

{ The rest of Windows }

procedure TFakeDesktop.ShowMessage(const Text: AnsiString);
begin
  PutText('message ' + Text);
end;

procedure TFakeDesktop.Terminate;
begin
  PutText('terminate');
end;

procedure TFakeDesktop.Update;
begin
  PutText('update');
end;

function TFakeDesktop.ExeName: AnsiString;
begin
  Result := AppPath + uConstances.ExeName;
end;

function TFakeDesktop.Parameter: AnsiString;
begin
  Result := '';
  if Flag('log') then
    Result := Input[0];
end;

function TFakeDesktop.Now: TDateTime;
begin
  Result := EncodeDate(2009, 8, 20) + EncodeTime(9, 5, 7, 42);
end;

function TFakeDesktop.OsVersion(out Family, Major, Minor: Integer; out Service: AnsiString): Boolean;
begin
  Family := StrToInt(Input[0]);
  Major := StrToInt(Input[1]);
  Minor := StrToInt(Input[2]);
  Service := Input[3];
  Result := Family <> 9;
end;

function TFakeDesktop.ShowWindow(const ClassName, WindowName: AnsiString): Boolean;
begin
  Result := not Flag('nohub');
  if Result then
    PutText('show ' + ClassName + ' ' + WindowName);
end;

constructor TPlainLog.Create;
begin
end;

destructor TPlainLog.Destroy;
begin
end;

procedure TPlainLog.Write(const S: WideString);
begin
  Text := Text + S + #13#10;
end;

function TFakeDesktop.ExeVersion(out A, B, C, D: Integer): Boolean;
begin
  A := 1;
  B := 0;
  C := 7;
  D := 95;
  Result := not Flag('noversion');
end;

function TFakeDesktop.HasFlashPlayer: Boolean;
begin
  Result := not Flag('noflash');
end;

function TFakeDesktop.NewGuid: AnsiString;
begin
  Inc(Guids);
  Result := Format('{%.8d-0000-0000-0000-000000000000}', [Guids]);
end;

function TFakeDesktop.StartProgram(const CommandLine: AnsiString): Boolean;
begin
  PutText('start ' + CommandLine);
  Result := Pos('missing', CommandLine) = 0;
end;

procedure TFakeDesktop.Open(const Name, Folder: AnsiString);
begin
  PutText('open ' + Name + ' in ' + Folder);
end;

function TFakeDesktop.QuitWindow(const ClassName, WindowName: AnsiString): Boolean;
begin
  Result := not Flag('nohub');
  if Result then
    PutText('quit ' + ClassName + ' ' + WindowName);
end;

function TFakeDesktop.ScreenWidth: Integer;
begin
  Result := Width;
end;

function TFakeDesktop.ScreenHeight: Integer;
begin
  Result := Height;
end;

function TFakeDesktop.AllScreensWidth: Integer;
begin
  Result := Width + 1;
end;

function TFakeDesktop.AllScreensHeight: Integer;
begin
  Result := Height;
end;

function TFakeDesktop.ColorBits: Integer;
begin
  Result := Bits;
end;

procedure TFakeDesktop.SetDisplayMode(AWidth, AHeight, ABits: Integer);
begin
  PutText('mode ' + Number(AWidth) + ' ' + Number(AHeight) + ' ' + Number(ABits));
  Width := AWidth;
  Height := AHeight;
  Bits := ABits;
end;

function TFakeDesktop.NewWindow: TWindow;
begin
  PutText('window new');
  Result := TFakeWindow.Create;
end;

function TFakeDesktop.NewFlashPlayer(Parent: TWindow): TFlashPlayer;
var
  F: TFakeFlash;
begin
  F := TFakeFlash.Create;
  SetLength(Flashes, Length(Flashes) + 1);
  Flashes[High(Flashes)] := F;
  F.Number := Length(Flashes);
  if Parent is TMainForm then
    PutText('flash ' + Number(F.Number) + ' in form')
  else
    PutText('flash ' + Number(F.Number) + ' in window');
  Result := F;
end;

function TFakeDesktop.NewPageWindow: TPageWindow;
begin
  Result := TFakePage.Create;
end;

procedure TFakeDesktop.KeepOnTop(Window: TWindow; Left, Top: Integer);
begin
  PutText('top ' + Number(Left) + ' ' + Number(Top) + ' ' + Number(Window.Width) + ' ' + Number(Window.Height));
end;

{ The internet }

function TFakeWeb.Online: Boolean;
begin
  Result := not Flag('offline');
end;

function TFakeWeb.Start(const Agent: AnsiString; Timeout: Integer): Boolean;
begin
  Result := not Flag('noweb');
  if Result then
    PutText('web ' + Agent + ' ' + Number(Timeout));
end;

procedure TFakeWeb.Find(const Url: AnsiString);
var
  I, J: Integer;
begin
  Kind := '404 ';
  Data := '';
  At := 1;
  for I := 0 to High(Names) do
    if Names[I] = Url then
    begin
      Kind := Copy(Pages[I], 1, 4);
      Data := Copy(Pages[I], 5, MaxInt);
      for J := I + 1 to High(Names) do
        if Names[J] = Url then
          Names[I] := '';  // the next time it is the next page with this address
      Break;
    end;
end;

function TFakeWeb.Open(const Url: AnsiString): Boolean;
begin
  PutText('get ' + Url);
  Inc(Opened);
  if (Opened = StopAt) and (Running <> nil) then
    Running.Terminate;
  Find(Url);
  Result := Kind <> 'none';
end;

function TFakeWeb.Status: AnsiString;
begin
  Result := Trim(Kind);
  if Result = 'cut' then
    Result := '200';
  if Result = 'huh' then
    Result := '';
end;

function TFakeWeb.Read(var Buffer; Size: Integer; var Done: Integer): Boolean;
begin
  Done := Length(Data) - At + 1;
  if Done > Size then
    Done := Size;
  Result := (Done > 0) or (Kind <> 'cut ');
  if Done > 0 then
    Move(Data[At], Buffer, Done);
  Inc(At, Done);
  Inc(Reads);
  if (Reads = TickAt) and (Running is TLoadUpdate) and TLoadUpdate(Running).ProgressDelay.Enabled then
    TLoadUpdate(Running).ProgressDelay.OnTimer(nil);
end;

procedure TFakeWeb.Close;
begin
end;

function TFakeWeb.NewHttp: TIdHTTP;
begin
  PutText('http new');
  Result := TFakeHttp.Create;
end;

{ A page that is 'cut ' takes too long: the timer of the thread goes off }
procedure TFakeHttp.DoRequest(Method: Byte; const Url: AnsiString; Source, Response: TStream);
var
  Web: TFakeWeb;
  Sent: AnsiString;
begin
  PutText('http ' + Number(Method) + ' ' + Url);
  PutText(BoolToStr(BasicAuthentication, '1', '0') + ' ' + Username + ' ' + Password + ' ' + ContentType);
  SetLength(Sent, Source.Size - Source.Position);
  if Sent <> '' then
    Source.Read(Sent[1], Length(Sent));
  Put(Sent);
  Web := TFakeWeb(TheWeb);
  Web.Find(Url);
  if (Web.Kind = 'cut ') and (Running is TNetManagerThread) then
    TNetManagerThread(Running).TimeLimit.OnTimer(nil);
  if Web.Kind <> '200 ' then
    raise Exception.Create('HTTP error');
  if Web.Data <> '' then
    Response.Write(Web.Data[1], Length(Web.Data));
end;

destructor TFakeHttp.Destroy;
begin
  PutText('http free');
  inherited Destroy;
end;

{ Keeps the memory, because a time out frees it during DoRequest }
procedure TFakeHttp.FreeInstance;
begin
end;

procedure StartThread(Thread: TThread);
begin
  PutText('thread');
  SetLength(Queue, Length(Queue) + 1);
  Queue[High(Queue)] := Thread;
end;

procedure Clear(const Folder: AnsiString);
var
  F: SysUtils.TSearchRec;
begin
  if SysUtils.FindFirst(Folder + '/*', faAnyFile, F) = 0 then
    repeat
      if F.Name[1] <> '.' then
        if F.Attr and faDirectory <> 0 then
        begin
          Clear(Folder + '/' + F.Name);
          SysUtils.RemoveDir(Folder + '/' + F.Name);
        end
        else
          SysUtils.DeleteFile(Folder + '/' + F.Name);
    until SysUtils.FindNext(F) <> 0;
  SysUtils.FindClose(F);
end;

procedure WriteFile(const Name, Data: AnsiString);
var
  Address: record
    sun_family: Word;
    sun_path: array[0..107] of AnsiChar;
  end;
  Socket: Integer;
  F: TFileStream;
begin
  if Pos('locked', Name) > 0 then  // a file that another program keeps open: this one is there but cannot be opened
  begin
    Address.sun_family := AF_UNIX;
    Address.sun_path := LocalPath(Name);
    Socket := FpSocket(AF_UNIX, SOCK_STREAM, 0);
    FpBind(Socket, @Address, SizeOf(Address));
    FpClose(Socket);
    Exit;
  end;
  F := TFileStream.Create(LocalPath(AppPath + Name), fmCreate);
  if Data <> '' then
    F.Write(Data[1], Length(Data));
  F.Free;
end;

function ReadFile(const Name: AnsiString): AnsiString;
var
  F: TFileStream;
begin
  Result := '';
  if Pos('locked', Name) > 0 then
    Exit;
  F := TFileStream.Create(LocalPath(AppPath + Name), fmOpenRead);
  SetLength(Result, F.Size);
  if Result <> '' then
    F.Read(Result[1], F.Size);
  F.Free;
end;

procedure PutFiles(const Folder: AnsiString);
var
  F: SysUtils.TSearchRec;
  Names: TStringList;
  I: Integer;
begin
  Names := TStringList.Create;
  Names.CaseSensitive := True;
  Names.UseLocale := False;
  if SysUtils.FindFirst(LocalPath(AppPath + Folder) + '*', faAnyFile, F) = 0 then
    repeat
      if F.Name[1] <> '.' then
        if F.Attr and faDirectory <> 0 then
          Names.Add(F.Name + '\')
        else
          Names.Add(F.Name);
    until SysUtils.FindNext(F) <> 0;
  SysUtils.FindClose(F);
  Names.Sort;
  for I := 0 to Names.Count - 1 do
  begin
    Put('file ' + Folder + Names[I]);
    if Names[I][Length(Names[I])] = '\' then
      PutFiles(Folder + Names[I])
    else
      Put(ReadFile(Folder + Names[I]));
  end;
  Names.Free;
end;

{ Files first: name, data; a name that ends with a backslash is a folder and has no data, one that starts with ! is a flag.
  An empty name ends the list }
function Files: Integer;
var
  Web: TFakeWeb;
begin
  Result := 0;
  Web := TFakeWeb(TheWeb);
  while Input[Result] <> '' do
    if Input[Result][1] = '!' then
    begin
      Flags := Flags + Copy(Input[Result], 2, MaxInt) + ' ';
      Inc(Result);
    end
    else if Copy(Input[Result], 1, 5) = 'http:' then
    begin
      SetLength(Web.Names, Length(Web.Names) + 1);
      SetLength(Web.Pages, Length(Web.Names));
      Web.Names[High(Web.Names)] := Input[Result];
      Web.Pages[High(Web.Names)] := Input[Result + 1];
      Inc(Result, 2);
    end
    else if Input[Result][Length(Input[Result])] = '\' then
    begin
      ForceDirectories(LocalPath(AppPath + Input[Result]));
      Inc(Result);
    end
    else
    begin
      WriteFile(Input[Result], Input[Result + 1]);
      Inc(Result, 2);
    end;
  Inc(Result);
end;

{ The parts of an event, which stand between zero bytes }
function Part(const S: AnsiString; Index: Integer): AnsiString;
begin
  Result := S + #0;
  while Index > 0 do
  begin
    if Pos(#0, Result) = 0 then
      Exit('');
    Delete(Result, 1, Pos(#0, Result));
    Dec(Index);
  end;
  if Pos(#0, Result) > 0 then
    Result := Copy(Result, 1, Pos(#0, Result) - 1);
end;

function IntPart(const S: AnsiString; Index: Integer): Integer;
begin
  Result := StrToIntDef(Part(S, Index), 0);
end;

procedure PutTimer(Timer: TTimer);
begin
  PutText('timer ' + BoolToStr(Timer.Enabled, '1', '0') + ' ' + Number(Timer.Interval));
end;

{ Then events: a letter and what belongs to it, as listed in test_program.py }
procedure Session;
var
  Form: TFakeForm;
  Busy: TObject;
  Flash: TFakeFlash;
  Page: TFakePage;
  S: AnsiString;
  Msg: TPointerMessage;
  Handled: Boolean;
  Action: Byte;
  I, J: Integer;
begin
  I := Files;
  Os := 7;
  Administrator := Flag('admin');
  IdleKeys := 5;
  PageWait := 6;
  CurrentUpdate := 0;
  NewExeFile := '';
  FillChar(Updates, SizeOf(Updates), 0);
  ResetDownloadedBytes;
  if Flag('debug') then
    DebugWindow := TFakeDebug.Create
  else
    DebugWindow := nil;
  Form := TFakeForm.Create;
  Form.Parts[1] := 50;
  Form.Parts[2] := 100;
  MainForm := Form;
  Form.FormCreate;
  Busy := TObject.Create;
  for I := I to High(Input) do
  begin
    S := Copy(Input[I], 2, MaxInt);
    case Input[I][1] of
      'R': Form.FlashManager.Receive(Wide(S));
      'T': if Form.FlashManager.SendDelay.Enabled then Form.FlashManager.SendDelay.OnTimer(nil);
      'A': if Form.FlashManager.AnswerDelay.Enabled then Form.FlashManager.AnswerDelay.OnTimer(nil);
      'Y': Form.FlashManager.Ready;
      'N': Form.FlashManager.NetThread := TNetManagerThread(Busy);
      'W': if Form.FlashAS3.WaitDelay.Enabled then Form.FlashAS3.WaitDelay.OnTimer(nil);
      'U': if Form.FlashManager.Commands.UpdateDelay.Enabled then Form.FlashManager.Commands.UpdateDelay.OnTimer(nil);
      'C', 'F':
        begin
          J := Ord(S[1]) - Ord('0');
          Delete(S, 1, 1);
          if (J <= Length(Flashes)) and (Flashes[J - 1] <> nil) then
          begin
            Flash := Flashes[J - 1];
            if Input[I][1] = 'C' then
              Flash.OnFlashCall(Flash, Wide(S))
            else
              Flash.OnFSCommand(Flash, Part(S, 0), Wide(Copy(S, Pos(#0, S) + 1, MaxInt)));
          end;
        end;
      'H': Form.WMCopyData(HubMessage, S);
      'h': Form.WMCopyData(1, S);
      'Q':
        begin
          Action := 2;
          Form.FormClose(Action);
          PutText('action ' + Number(Action));
        end;
      'M':
        begin
          Msg.Message := IntPart(S, 0);
          Msg.WParam := IntPart(S, 1);
          Msg.LParam := IntPart(S, 2);
          Msg.X := IntPart(S, 3);
          Msg.Y := IntPart(S, 4);
          Handled := False;
          Form.ApplicationEventsMessage(Msg, Handled);
          PutText('handled ' + BoolToStr(Handled, '1', '0') + ' ' + Number(IdleKeys) + ' ' + Number(PageWait));
        end;
      'I':
        begin
          Page := TFakePage.Create;
          Page.IsActive := S = '1';
          Form.Page := Page;
        end;
      'X':
        if Length(Queue) > 0 then
        begin
          Running := Queue[0];
          Queue := Copy(Queue, 1, MaxInt);
          StopAt := IntPart(S, 0) + TFakeWeb(TheWeb).Opened;
          TickAt := IntPart(S, 1) + TFakeWeb(TheWeb).Reads;
          Running.Execute;
        end;
      'P':  // a progress report of the last thread, as if it still ran
        if (Running <> nil) and not (Running is TNetManagerThread) then
        begin
          CurrentUpdate := 1;
          Updates[1].State := IntPart(S, 0);
          if Running is TCheckUpdate then
            TCheckUpdate(Running).ProgressDelay.OnTimer(nil)
          else
            TLoadUpdate(Running).ProgressDelay.OnTimer(nil);
          CurrentUpdate := 0;
          Updates[1].State := 0;
        end;
    end;
  end;
  while Form.FlashManager.SendDelay.Enabled or Form.FlashManager.AnswerDelay.Enabled do
    if Form.FlashManager.SendDelay.Enabled then
      Form.FlashManager.SendDelay.OnTimer(nil)
    else
      Form.FlashManager.AnswerDelay.OnTimer(nil);
  for I := 1 to 4 do
    PutText(Updates[I].Kind + ' ' + Number(Updates[I].State));
  PutText(Number(CurrentUpdate) + ' ' + NewExeFile);
  PutTimer(Form.FlashManager.SendDelay);
  PutTimer(Form.FlashManager.AnswerDelay);
  PutTimer(Form.FlashAS3.WaitDelay);
  PutTimer(Form.FlashManager.Commands.UpdateDelay);
  if Running is TCheckUpdate then
    PutTimer(TCheckUpdate(Running).ProgressDelay);
  if Running is TLoadUpdate then
    PutTimer(TLoadUpdate(Running).ProgressDelay);
  if Running is TNetManagerThread then
    PutTimer(TNetManagerThread(Running).TimeLimit);
  Form.FormDestroy;
  Busy.Free;
  PutWide(TPlainLog(FlashLog).Text);
  PutWide(TPlainLog(UpdateLog).Text);
  PutWide(TPlainLog(NetLog).Text);
  PutFiles('');
end;

procedure Run(Op: Byte);
var
  Crc: LongWord;
  S: AnsiString;
  W: WideString;
  Node: IXMLNode;
  Settings: TSettings;
  List: TUpdateList;
  Data: TMemoryStream;
  Log: TLogger;
  I: Integer;
begin
  case Op of
    0:
      begin
        WriteFile('f', Input[0]);
        Put(BoolToStr(FileCrc32(AppPath + 'f', Crc), '1', '0'));
        Put(IntToStr(Crc));
      end;
    1:
      begin
        S := Input[0];
        SaveEncrypted(S, AppPath + 'f');
        Put(S);
        Put(ReadFile('f'));
      end;
    2:
      begin
        WriteFile('f', Input[0]);
        S := '';
        Put(BoolToStr(LoadEncrypted(S, AppPath + 'f'), '1', '0'));
        Put(S);
      end;
    3:
      begin
        W := Wide(Input[0]);
        Put(BoolToStr(ReplaceFirst(W, Wide(Input[1]), Wide(Input[2])), '1', '0'));
        PutWide(W);
      end;
    4:
      begin
        FormatPercent(StrToInt64(Input[0]), StrToInt64(Input[1]), StrToInt(Input[2]), Input[3][1], S);
        Put(S);
      end;
    5:
      begin
        S := '';
        UrlEncode(Input[0], S);
        Put(S);
      end;
    6: Put(Base64ForUrl(Input[0]));
    7:
      begin
        Put(BoolToStr(SaveBase64File(Input[0], AppPath + Input[1]), '1', '0'));
        PutWide(TPlainLog(FlashLog).Text);
        PutFiles('');
      end;
    8:
      begin
        WriteFile('f', Input[0]);
        S := '';
        Put(BoolToStr(LoadBase64File(AppPath + Input[1], S), '1', '0'));
        Put(S);
        PutWide(TPlainLog(FlashLog).Text);
      end;
    9:
      begin
        Node := LoadXMLData(Wide(Input[0])).ChildNodes.First;
        PutWide(OpenTag(Node, Input[1] = '1', Input[2], Wide(Input[3])));
        PutWide(CloseTag(Node, Input[1] = '1'));
        PutWide(CDataElement(Node));
      end;
    10:
      begin
        Files;
        Settings := TSettings.Create;
        Put(Settings.Host);
        Put(Settings.Host1);
        Put(Settings.Store);
        Put(Settings.TrunkStore);
        Settings.Free;
        PutWide(TPlainLog(FlashLog).Text);
      end;
    11: Session;
    12:
      begin
        List := TUpdateList.Create(Input[0], Input[2], Input[1]);
        PutText(List.Folder);
        Put(List.IndexFile);
        Put(List.Url);
        List.Free;
      end;
    17:  // the parameter of the program, then texts; an empty one is a tick of the timer
      begin
        Flags := ' log ';
        for I := 1 to 2 do
        begin
          Log := TLogger.Create('test.log');
          PutText('timer ' + BoolToStr(Log.SaveDelay.Enabled, '1', '0') + ' ' + Number(Log.SaveDelay.Interval));
          for S in Copy(Input, 1, MaxInt) do
            if S = '' then
              Log.SaveDelay.OnTimer(nil)
            else
              Log.Write(Wide(S));
          Log.Free;
        end;
        PutFiles('');
      end;
    18: Put(Number(GetOs));
    19:
      begin
        Files;
        Put(BoolToStr(IsOnlyInstance, '1', '0'));
      end;
    16:
      begin
        Data := TMemoryStream.Create;
        Data.Write(PAnsiChar(Input[0])^, Length(Input[0]));
        Data.Position := 0;
        Put(BoolToStr(IsUtf8(Data), '1', '0'));
        Data.Free;
      end;
    15:
      begin
        Files;
        if Flag('updating') then
          ExeName := 'UBFunkeys_Update.exe';
        Put(BoolToStr(HasNeededFiles, '1', '0'));
        Put(BoolToStr(PrepareStart, '1', '0'));
        PutFiles('');
      end;
    13: Put(OsName(StrToInt(Input[0])));
    14:
      try
        PutWide(LoadXMLData(Wide(Input[0])).XML);
      except
        PutWide('error');
      end;
  end;
end;

var
  Op: Byte;
  I: Integer;
  N, Size: LongWord;
begin
  UseWindows1252;
  Cases := TFileStream.Create(ParamStr(1), fmOpenRead);
  Results := TFileStream.Create(ParamStr(2), fmCreate);
  Root := ParamStr(3);
  ChDir(Root);
  Started := StartThread;
  AppPath := StringReplace(Root, '/', '\', [rfReplaceAll]) + '\';
  while Cases.Read(Op, 1) = 1 do
  begin
    Cases.Read(N, 4);
    SetLength(Input, N);
    for I := 0 to N - 1 do
    begin
      Cases.Read(Size, 4);
      SetLength(Input[I], Size);
      if Size > 0 then
        Cases.Read(Input[I][1], Size);
    end;
    Output := nil;
    Clear(Root);
    SysUtils.DeleteFile(Root + '/../Config.ini');
    FlashLog := TPlainLog.Create;
    UpdateLog := TPlainLog.Create;
    NetLog := TPlainLog.Create;
    TheDesktop := TFakeDesktop.Create;
    TFakeDesktop(TheDesktop).Width := 1280;
    TFakeDesktop(TheDesktop).Height := 1024;
    TFakeDesktop(TheDesktop).Bits := 32;
    TheWeb := TFakeWeb.Create;
    ExeName := 'UBFunkeys.exe';
    Flags := ' ';
    Flashes := nil;
    Queue := nil;
    Running := nil;
    try
      Run(Op);
    except
      Put('not handled');
    end;
    TheWeb.Free;
    TheDesktop.Free;
    NetLog.Free;
    UpdateLog.Free;
    FlashLog.Free;
    N := Length(Output);
    Results.Write(N, 4);
    for I := 0 to N - 1 do
    begin
      Size := Length(Output[I]);
      Results.Write(Size, 4);
      if Size > 0 then
        Results.Write(Output[I][1], Size);
    end;
  end;
  Clear(Root);
  Cases.Free;
  Results.Free;
end.
