{ Messages between the main movie and the program. The class and unit names are original, the others ours. }
unit uFlashManager;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, Classes, Timers, Desktop, XmlNodes, uConstances, uDataProcessing, uDebugWindow, uLogger,
  uNetManagerThread;

type
  TFlashManager = class(TObject)
  private
    FFlash: TFlashPlayer;                    // 0010
    FLoaded: Boolean;                        // 000C: the movie has reported <loaded>
    FEarly: array[1..50] of WideString;      // 0014: messages from before that
    FEarlyCount: Integer;                    // 00DC
    FWaiting: Boolean;                       // 00E0: the movie has not asked for the next message yet
    FQueue: array of WideString;             // 00E4: a TWideStringList
    procedure SendTimer(Sender: TObject);
    procedure AnswerTimer(Sender: TObject);
    procedure SendEarly;
    procedure SendNext;
    procedure LoadMain;
  public
    SendDelay, AnswerDelay: TTimer;          // 0004, 0008
    Commands: TDataProcessing;               // 00F0
    OnAnswer: TAnswerEvent;                  // 00E8: Send
    NetThread: TNetManagerThread;            // 00F4
    constructor Create(Flash: TFlashPlayer);
    destructor Destroy; override;
    procedure Receive(const Packet: WideString);
    procedure Send(const Text: WideString);
    procedure Ready;
  end;

implementation

const
  Prolog = '<?xml version="1.0" encoding="UTF-8"?>';

// 004C4B20
constructor TFlashManager.Create(Flash: TFlashPlayer);
begin
  inherited Create;
  NetThread := nil;
  FEarlyCount := 1;
  FEarly[FEarlyCount] := Format('%s<version exebuild="%d" filesbuild="%s" />', [Prolog, ExeBuild, FilesBuild]);
  SendDelay := TTimer.Create;
  SendDelay.Enabled := False;
  SendDelay.Interval := 99;
  SendDelay.OnTimer := SendTimer;
  AnswerDelay := TTimer.Create;
  AnswerDelay.Enabled := False;
  AnswerDelay.Interval := 10001;
  AnswerDelay.OnTimer := AnswerTimer;
  FLoaded := False;
  Commands := TDataProcessing.Create;
  FFlash := Flash;
  LoadMain;
  OnAnswer := Send;
end;

// 004C57FC
destructor TFlashManager.Destroy;
begin
  FreeAndNil(Commands);
  SendDelay.Free;
  AnswerDelay.Free;
  inherited Destroy;
end;

// 004C4D10, 004C5860
procedure TFlashManager.LoadMain;
begin
  FFlash.LoadMovie(AppPath + 'Main.swf');
  FFlash.Play;
  FWaiting := False;
end;

// 004C4D98. Packets from the movie, and 'ID:' with 16 digits from the hub
procedure TFlashManager.Receive(const Packet: WideString);
var
  Document, Answer: IXMLNode;
  Text: WideString;
  I: Integer;
begin
  if Packet = '' then
  begin
    FlashLog.Write('Flash packet is empty');
    Exit;
  end;
  if Pos(WideString('<loaded'), Packet) > 0 then
  begin
    if not FLoaded then
    begin
      FLoaded := True;
      FlashLog.Write('Flash load packet: ' + Packet);
      SendEarly;
    end;
    Exit;
  end;
  if not FLoaded then
  begin
    if FEarlyCount < 50 then  // B0002
    begin
      Inc(FEarlyCount);
      FEarly[FEarlyCount] := Packet;  // B0010: kept as it came, also a hub packet that is not XML yet
    end;
    Exit;
  end;
  if Pos(WideString('ID:'), Packet) = 1 then
  begin
    SendEarly;  // B0009: again with every figure
    Send(Prolog + '<commands><bitybyte id="' + Copy(Packet, 4, 16) + '"/></commands>');
    Exit;
  end;
  try
    Document := LoadXMLData(Packet);
    Answer := LoadXMLData(Prolog + '<commands/>');
  except
    on E: Exception do
      FlashLog.Write('Exception: ' + E.Message);
  end;
  try
    // After an error above, Document is nil and this raises an access violation, which is logged too
    if Document.ChildNodes[1].NodeName = 'netcommands' then
      if NetThread = nil then
        NetThread := TNetManagerThread.Create(Packet, OnAnswer)
      else
      begin
        Text := '<error result="10">';
        if Document.ChildNodes[1].HasChildNodes then
          for I := 0 to Document.ChildNodes[1].ChildNodes.Count - 1 do
            Text := Text + Document.ChildNodes[1].ChildNodes[I].XML;
        Text := Prolog + '<netcommands>' + Text + '</error></netcommands>';
        FlashLog.Write('NetMgr: previous netcommand is not completed');
        DebugLog('NetMgr: previous netcommand is not completed', dkError, dsServer);
        Send(Text);
      end;
    if Document.ChildNodes[1].NodeName = 'commands' then
    begin
      Commands.Execute(Document.ChildNodes[1], Answer.ChildNodes[1]);
      if (Answer.ChildNodes[1].NodeName = 'commands') and (Answer.ChildNodes[1].ChildNodes.Count <> 0) then
        Send(Answer.XML);
    end;
  except
    on E: Exception do
      FlashLog.Write('Exception: ' + E.Message);
  end;
end;

// 004C58C4
procedure TFlashManager.SendEarly;
var
  I: Integer;
begin
  for I := 1 to FEarlyCount do
    Send(FEarly[I]);
end;

// 004C592C
procedure TFlashManager.Send(const Text: WideString);
begin
  SetLength(FQueue, Length(FQueue) + 1);
  FQueue[High(FQueue)] := Text;
  SendDelay.Enabled := True;
end;

// 004C5988. One message at a time: the movie takes it from the variable `msg` and then sends <readytoreceive/>
procedure TFlashManager.SendNext;
var
  Text: WideString;
  I: Integer;
begin
  if FWaiting or (Length(FQueue) = 0) then
    Exit;
  Text := FQueue[0];
  for I := 1 to High(FQueue) do
    FQueue[I - 1] := FQueue[I];
  SetLength(FQueue, High(FQueue));
  FFlash.SetVariable('msg', Text);
  FlashLog.Write('Send to Flash: ' + Text);
  FWaiting := True;
  AnswerDelay.Enabled := True;
end;

// 004C5914
procedure TFlashManager.SendTimer(Sender: TObject);
begin
  SendDelay.Enabled := False;
  SendNext;
end;

// 004C58EC: the movie has not answered for ten seconds; go on without it
procedure TFlashManager.AnswerTimer(Sender: TObject);
begin
  Ready;
end;

// 004C58F4
procedure TFlashManager.Ready;
begin
  FWaiting := False;
  AnswerDelay.Enabled := False;
  SendNext;
end;

end.
