{ Games in ActionScript 3: each runs in a Flash Player control of its own on top of the main movie, because the main movie
  is ActionScript 2 and the two cannot talk to each other inside one player. The class and unit names are original, and so
  are the method names in error messages; the others are ours. }
unit uFlashManagerAS3;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, Classes, Variants, WinFiles, XmlNodes, Timers, Desktop, uConstances, uLogger, uDebugWindow, uUtils;

type
  TGame = record  // 0010 bytes
    Flash: TFlashPlayer;
    Id: Integer;
    Path: AnsiString;
    Loaded: Boolean;  // the game has reported as3_loaded
  end;

  TFlashAS3 = class(TObject)
  private
    FGames: array of TGame;  // 0004
    FShown: Integer;         // 000C: number of the game on the screen, from 1; 0 is the main movie
    FCount: Integer;         // 0010
    procedure WaitTimer(Sender: TObject);
    function IndexOf(Id: Integer): Integer;
    procedure Show(Number: Integer);
    procedure Error(const Text: WideString);
    procedure SendToMain(const Commands: WideString);
    procedure SendTo(Id: Integer; const Arguments: WideString);
    procedure ReportLoaded(Id: Integer; const Path: AnsiString; Code: Integer; const Reason: AnsiString);
    procedure FlashCallProc(const Request: WideString);
    procedure FSCommandProc(const Packet: WideString);
    procedure OnFlashCall(Sender: TObject; const Request: WideString);
    procedure OnFSCommand(Sender: TObject; const Command, Args: WideString);
  public
    WaitDelay: TTimer;       // 0008
    constructor Create;
    destructor Destroy; override;
    procedure Load(Id: Integer; const Path: AnsiString);
    procedure Close(Id, ShowId: Integer);
    procedure Transit(FromId, ToId: Integer; const Xml: WideString);
    procedure SetCurrentId(Id: Integer);
  end;

implementation

uses
  uMainForm;

const
  Prolog = '<?xml version="1.0" encoding="UTF-8"?>';

// 004B6528
constructor TFlashAS3.Create;
begin
  FCount := 0;
  FShown := 0;
  WaitDelay := TTimer.Create;
  WaitDelay.Enabled := False;
  WaitDelay.Interval := 10000;
  WaitDelay.OnTimer := WaitTimer;
end;

// 004B6598
destructor TFlashAS3.Destroy;
var
  I: Integer;
begin
  WaitDelay.Free;
  for I := 0 to High(FGames) do
    FGames[I].Flash.Free;
  SetLength(FGames, 0);
  inherited Destroy;
end;

// 004B6608
procedure TFlashAS3.WaitTimer(Sender: TObject);
begin
  if FCount > 0 then
    ReportLoaded(FGames[FCount - 1].Id, FGames[FCount - 1].Path, 4, 'Sorry, time out for "loaded" message.');
  DebugLog('Error: uFlashManager3::OnWaitTimer', dkError, dsProgram);
  WaitDelay.Enabled := False;
end;

// 004B66CC. A game that never reports loaded blocks every later one until it is closed (B0018)
procedure TFlashAS3.Load(Id: Integer; const Path: AnsiString);
var
  FileName: AnsiString;
  Flash: TFlashPlayer;
begin
  FileName := AppPath + StringReplace(Path, '/', '\', [rfReplaceAll]);
  if (FCount > 0) and not FGames[FCount - 1].Loaded then
    ReportLoaded(Id, Path, 1, 'Sorry, previous game is not loaded.')
  else if IndexOf(Id) >= 0 then
    ReportLoaded(Id, Path, 2, 'Sorry, game Id allready exist.')
  else if not FileExists(FileName) then
    ReportLoaded(Id, Path, 3, 'Sorry, file not exist.')
  else
    try
      SetLength(FGames, FCount + 1);
      FGames[FCount].Id := Id;
      FGames[FCount].Path := Path;
      FGames[FCount].Loaded := False;
      FGames[FCount].Flash := TheDesktop.NewFlashPlayer(MainForm);
      Flash := FGames[FCount].Flash;
      Flash.Visible := 1;
      Flash.Top := 0;
      Flash.Left := 0;
      Flash.Width := 800;
      Flash.Height := 600;
      Flash.OnFlashCall := OnFlashCall;
      Flash.OnFSCommand := OnFSCommand;
      Flash.LoadMovie(FileName);
      Flash.Play;
      FGames[FCount].Flash.BringToFront;
      Inc(FCount);
      Show(FCount);
      WaitDelay.Enabled := True;
    except
      on E: Exception do
      begin
        Error('TFlashAS3.Run_AS3 exception: ' + E.Message);
        ReportLoaded(Id, Path, 10, E.Message);
        FGames[FCount].Flash.Free;
        SetLength(FGames, FCount);
      end;
    end;
end;

// 004B6AB8. The loop copies the same entry again and again instead of moving all later ones down (B0017)
procedure TFlashAS3.Close(Id, ShowId: Integer);
var
  Index, I: Integer;
begin
  Index := IndexOf(Id);
  if Index >= 0 then
  begin
    if not FGames[Index].Loaded then
      WaitDelay.Enabled := False;
    if FGames[Index].Flash <> nil then
      FGames[Index].Flash.Free;
    for I := Index + 1 to High(FGames) do
      FGames[Index] := FGames[Index + 1];
    Dec(FCount);
    SetLength(FGames, FCount);
    if (ShowId = 0) or (FCount = 0) then
      Show(0)
    else
    begin
      Index := IndexOf(ShowId);
      if Index < 0 then
        Show(FCount)
      else
        Show(Index + 1);
    end;
  end
  else
    Error('ERROR: (TFlashAS3.Close_AS3) check closeid');
  SendToMain(WideFormat('<as3_closed closeid="%d" />', [Id]));
end;

// 004B6CA0
procedure TFlashAS3.Transit(FromId, ToId: Integer; const Xml: WideString);
begin
  SendTo(ToId, WideFormat('<string>as3_transit</string><string>%d</string><string>%s</string>', [FromId, Xml]));
end;

// 004B6DB8
procedure TFlashAS3.SetCurrentId(Id: Integer);
var
  Index: Integer;
begin
  if Id = 0 then
  begin
    Show(0);
    Exit;
  end;
  Index := IndexOf(Id);
  if Index < 0 then
    Error('ERROR: (TFlashAS3.SetCurrentId_AS3) check id')
  else
    Show(Index + 1);
end;

// 004B6E50
function TFlashAS3.IndexOf(Id: Integer): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to High(FGames) do
    if FGames[I].Id = Id then
    begin
      Result := I;
      Exit;
    end;
end;

// 004B6E88
procedure TFlashAS3.SendToMain(const Commands: WideString);
var
  Text: WideString;
begin
  Text := Prolog + '<commands>' + Commands + '</commands>';
  DebugLog('Send to main Flash: ' + Text, dkSent, dsToMain);
  MainForm.FlashManager.Send(Text);
end;

// 004B6FD0
procedure TFlashAS3.SendTo(Id: Integer; const Arguments: WideString);
var
  Index: Integer;
  Request: WideString;
  Entry: AnsiString;
begin
  Index := IndexOf(Id);
  if (Index < 0) or (Index > FCount - 1) then
  begin
    Error('ERROR: (TFlashAS3.SendToAS3) check IdTo');
    Exit;
  end;
  try
    Request := WideFormat('<invoke name="WrapperCall" returntype="xml"><arguments>%s</arguments></invoke>', [Arguments]);
    Entry := Format('Send to AS3: (id=%d) %s', [Id, Request]);
    FlashLog.Write(Entry);
    DebugLog(Entry, dkSent, dsToGame);
    FGames[Index].Flash.CallFunction(Request);
  except
    on E: Exception do
      Error('EXCEPTION: (TFlashAS3.SendToAS3) ' + E.Message);
  end;
end;

// 004B72A8
procedure TFlashAS3.ReportLoaded(Id: Integer; const Path: AnsiString; Code: Integer; const Reason: AnsiString);
var
  Text: WideString;
  Kind: Byte;
begin
  Text := WideFormat(Prolog + '<commands><as3_loaded id="%d" path="%s" result="%d" err="%s" /></commands>',
    [Id, Path, Code, Reason]);
  if Code = 0 then
    Kind := dkSent
  else
    Kind := dkError;
  DebugLog('Send to main Flash: ' + Text, Kind, dsToMain);
  MainForm.FlashManager.Send(Text);
end;

// 004B74AC. A call of a game through ExternalInterface
procedure TFlashAS3.FlashCallProc(const Request: WideString);
var
  Root: IXMLNode;
  Name, Xml: WideString;
  FromId, ToId: Integer;
begin
  try
    Root := LoadXMLData(Request).DocumentElement;
    if Root.NodeName = 'invoke' then
    begin
      Name := Root.Attributes['name'];
      if Name = 'as3_loaded' then
      begin
        if (FCount > 0) and not FGames[FCount - 1].Loaded then
        begin
          WaitDelay.Enabled := False;
          FGames[FCount - 1].Loaded := True;
          ReportLoaded(FGames[FCount - 1].Id, FGames[FCount - 1].Path, 0, '');
        end;
      end
      else if Name = 'as3_transit' then
      begin
        FromId := StrToInt(Root.ChildNodes['arguments'].ChildNodes[0].Text);
        ToId := StrToInt(Root.ChildNodes['arguments'].ChildNodes[1].Text);
        Xml := Root.ChildNodes['arguments'].ChildNodes[2].Text;
        if IndexOf(FromId) < 0 then
          Error('ERROR: (TFlashAS3.FlashCallProc) check idfrom')
        else if ToId = 0 then
          SendToMain(WideFormat('<as3_transit idfrom="%d" xml="%s" />', [FromId, Xml]))
        else
          Transit(FromId, ToId, Xml);
      end;
    end;
  except
    on E: Exception do
      Error('EXCEPTION: (TFlashAS3.FlashCallProc exception) ' + E.Message);
  end;
end;

// 004B7A94. A packet from a game's fscommand
procedure TFlashAS3.FSCommandProc(const Packet: WideString);
var
  Node: IXMLNode;
  Name, Data, FileName, Reason: AnsiString;
  FromId, Code: Integer;
begin
  try
    Node := LoadXMLData(Packet).ChildNodes[1];
    if Node.NodeName = 'commands' then
    begin
      Node := Node.ChildNodes[0];
      Name := Node.NodeName;
      if Name = 'save_jpeg' then
      begin
        FromId := Node.Attributes['idfrom'];
        Data := Node.Attributes['str'];
        FileName := Node.Attributes['name'];
        FileName := StringReplace(FileName, '/', '\', [rfReplaceAll]);
        if SaveBase64File(Data, FileName) then  // B0019: any path
          Code := 0
        else
        begin
          Reason := 'Error occured when saving the JPEG file.';
          Code := 1;
        end;
        SendTo(FromId, WideFormat('<string>save_jpeg</string><string>%d</string><string>%s</string>', [Code, Reason]));
      end
      else if Name = 'as3_transit' then
        if IndexOf(Node.Attributes['idfrom']) < 0 then
          Error('ERROR: (TFlashAS3.FSCommandProc) check idfrom')
        else
          SendToMain(Node.XML);
    end;
  except
    on E: Exception do
      Error('EXCEPTION: (TFlashAS3.FSCommandProc exception) ' + E.Message);
  end;
end;

// 004B7FD8
procedure TFlashAS3.OnFlashCall(Sender: TObject; const Request: WideString);
begin
  FlashLog.Write('Receive from Flash_AS3 (FlashCall): ' + Request);
  DebugLog('Flash_AS3 (FlashCall): ' + Request, dkNormal, dsMain);
  FlashCallProc(Request);
end;

// 004B80E4
procedure TFlashAS3.OnFSCommand(Sender: TObject; const Command, Args: WideString);
begin
  if Command <> 'SendMsg' then
    Exit;
  FlashLog.Write('Receive from Flash_AS3 (FSCommand): ' + Args);
  DebugLog('Flash_AS3 (FSCommand): ' + Args, dkNormal, dsGameCommand);
  FSCommandProc(Args);
end;

// 004B8218
procedure TFlashAS3.Show(Number: Integer);
var
  I: Integer;
begin
  for I := 1 to FCount do
    if I <> Number then
      FGames[I - 1].Flash.Visible := 0;
  if Number > 0 then
  begin
    MainForm.Flash.Visible := 0;
    FGames[Number - 1].Flash.Visible := 1;
  end
  else
    MainForm.Flash.Visible := 1;
  FShown := Number;
end;

// 004B8290
procedure TFlashAS3.Error(const Text: WideString);
begin
  FlashLog.Write(Text);
  DebugLog(Text, dkError, dsGameError);
end;

end.
