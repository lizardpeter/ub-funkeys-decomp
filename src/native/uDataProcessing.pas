{ Commands from the movie. The class, unit and published method names are original: the name of a method is the name of the
  command. }
unit uDataProcessing;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, Classes, Variants, XmlNodes, WinFiles, Timers, Threads, uCommandParser, uConstances, uCrypt, uLogger, uDebugWindow,
  uUtils;

type
  TDataProcessing = class(TCommandParser)
  private
    FCrypt: TCrypt;                    // 0008
    FCheck, FCheckTrunk: TThread;      // 000C, 0010: TCheckUpdate
    FLoad, FLoadTrunk: TThread;        // 0014, 0018: TLoadUpdate
    FClosing: Boolean;                 // 001C
    procedure TerminateUpdate;
    procedure RequestUpdate(Which: Integer; const Kind: WideString);
    procedure UpdateTimer(Sender: TObject);
    procedure LogCommand(const Command: IXMLNode; Kind, Source: Byte);
    function DataFile(const Name, Section: WideString): WideString;
  public
    UpdateDelay: TTimer;               // 0004
    constructor Create;
    destructor Destroy; override;
  published
    procedure load(const Command, Answer: IXMLNode);
    procedure save(const Command, Answer: IXMLNode);
    procedure del_file(const Command, Answer: IXMLNode);
    procedure rename_file(const Command, Answer: IXMLNode);
    procedure createuser(const Command, Answer: IXMLNode);
    procedure radicaclose(const Command, Answer: IXMLNode);
    procedure radicarestart(const Command, Answer: IXMLNode);
    procedure checkupdate(const Command, Answer: IXMLNode);
    procedure terminatecheck(const Command, Answer: IXMLNode);
    procedure loadupdate(const Command, Answer: IXMLNode);
    procedure checktrunkupdate(const Command, Answer: IXMLNode);
    procedure terminateload(const Command, Answer: IXMLNode);
    procedure fullscreen(const Command, Answer: IXMLNode);
    procedure openurl(const Command, Answer: IXMLNode);
    procedure readytoreceive(const Command, Answer: IXMLNode);
    procedure as3_load(const Command, Answer: IXMLNode);
    procedure as3_close(const Command, Answer: IXMLNode);
    procedure as3_transit(const Command, Answer: IXMLNode);
    procedure as3_setcurrentid(const Command, Answer: IXMLNode);
  end;

implementation

uses
  uMainForm, uRadicaManager, uCheckUpdate, uLoadUpdate;

// 004C2794
constructor TDataProcessing.Create;
begin
  inherited Create;
  FCrypt := TCrypt.Create;
  UpdateDelay := TTimer.Create;
  UpdateDelay.Interval := 980;
  UpdateDelay.OnTimer := UpdateTimer;
  UpdateDelay.Enabled := True;
  FClosing := False;
end;

// 004C2818
destructor TDataProcessing.Destroy;
begin
  FClosing := True;
  FCrypt.Free;
  TerminateUpdate;
  inherited Destroy;
end;

// 004C2850
procedure TDataProcessing.TerminateUpdate;
begin
  FClosing := True;
  if FCheck <> nil then
    FCheck.Terminate;
  if FLoad <> nil then
    FLoad.Terminate;
  if FCheckTrunk <> nil then
    FCheckTrunk.Terminate;
  if FLoadTrunk <> nil then
    FLoadTrunk.Terminate;
end;

// 004C288C. One update runs at a time; a request for the game stops one for the trunk. What has to wait is started by
// UpdateTimer
procedure TDataProcessing.RequestUpdate(Which: Integer; const Kind: WideString);
var
  Free, Refused: Boolean;
  Reason: AnsiString;
begin
  if FClosing then
    Exit;
  Free := False;
  Refused := False;
  if CurrentUpdate = 0 then
    Free := True
  else if Updates[CurrentUpdate].State = ussRunning then
  begin
    if (CurrentUpdate in [urCheckTrunk, urLoadTrunk]) and (Which in [urCheck, urLoad]) then
    begin
      if CurrentUpdate = urCheckTrunk then
      begin
        Updates[urCheckTrunk].State := ussStopping;
        if FCheckTrunk <> nil then
          FCheckTrunk.Terminate;
      end;
      if CurrentUpdate = urLoadTrunk then
      begin
        Updates[urLoadTrunk].State := ussStopping;
        if FLoadTrunk <> nil then
          FLoadTrunk.Terminate;
      end;
      Updates[Which].State := ussWaiting;
      Updates[Which].Kind := Kind;
    end
    else if Which = CurrentUpdate then
    begin
      Refused := True;
      Reason := 'Sorry, this update process is allready running.';
    end
    else
    begin
      Updates[Which].State := ussWaiting;
      Updates[Which].Kind := Kind;
    end;
  end
  else if Updates[CurrentUpdate].State = ussStopping then
    if Which = CurrentUpdate then
    begin
      Refused := True;
      Reason := 'Sorry, update request is overfeed.';
    end
    else
    begin
      Updates[Which].State := ussWaiting;
      Updates[Which].Kind := Kind;
    end;
  if Free then
  begin
    CurrentUpdate := Which;
    Updates[Which].State := ussRunning;
    Updates[Which].Kind := Kind;
    case Which of
      urCheck:
        begin
          FCheck := TCheckUpdate.Create(Kind, False);
          FCheck.Resume;
        end;
      urLoad:
        begin
          FLoad := TLoadUpdate.Create(False);
          FLoad.Resume;
        end;
      urCheckTrunk:
        begin
          FCheckTrunk := TCheckUpdate.Create('', True);
          FCheckTrunk.Resume;
        end;
    end;
  end;
  if Refused then
    SendUpdateAnswer(Updates[Which].Name, 1, Reason, '');
end;

// 004C2C58. Nothing starts for the trunk while a downloaded update of the game waits for the next start
procedure TDataProcessing.UpdateTimer(Sender: TObject);
begin
  UpdateDelay.Enabled := False;
  if FClosing then
    Exit;
  if CurrentUpdate = 0 then
    if Updates[urCheck].State = ussWaiting then
    begin
      CurrentUpdate := urCheck;
      Updates[urCheck].State := ussRunning;
      FCheck := TCheckUpdate.Create(Updates[urCheck].Kind, False);
      FCheck.Resume;
    end
    else if Updates[urLoad].State = ussWaiting then
    begin
      CurrentUpdate := urLoad;
      Updates[urLoad].State := ussRunning;
      FLoad := TLoadUpdate.Create(False);
      FLoad.Resume;
    end
    else if Updates[urLoad].State <> ussDone then
      if Updates[urCheckTrunk].State in [ussWaiting, ussStopped] then
      begin
        CurrentUpdate := urCheckTrunk;
        Updates[urCheckTrunk].State := ussRunning;
        FCheckTrunk := TCheckUpdate.Create('', True);
        FCheckTrunk.Resume;
      end
      else if (Updates[urCheckTrunk].State = ussDone) or (Updates[urLoadTrunk].State = ussStopped) then
      begin
        CurrentUpdate := urLoadTrunk;
        Updates[urLoadTrunk].State := ussRunning;
        Updates[urCheckTrunk].State := ussNone;
        FLoadTrunk := TLoadUpdate.Create(True);
        FLoadTrunk.Resume;
      end;
  UpdateDelay.Enabled := not FClosing;
end;

// 004C3FC4
function TDataProcessing.DataFile(const Name, Section: WideString): WideString;
begin
  Result := WideString(AppPath + 'data' + '\') + Name;
  if Section <> '' then
    Result := Result + '\' + Section;
end;

// 004C2E7C. The logged text no longer holds the data: Add has moved it to the answer
procedure TDataProcessing.load(const Command, Answer: IXMLNode);
var
  Reply, Document: IXMLNode;
  FileName, Text: WideString;
begin
  Reply := Answer.AddChild('load');
  FileName := DataFile(Command.Attributes['name'], Command.Attributes['section'] + '.rdf');
  if FCrypt.LoadFromFile(FileName, Text) then
    try
      Document := NewXMLDocument('1.0');
      Document := LoadXMLData(Text);
      Reply.ChildNodes.Add(Document.ChildNodes.First);
      SetResult('0', '', Reply, Command);
      FlashLog.Write('File loaded successfuly.(load)');
      FlashLog.Write(Document.XML);
    except
      on E: Exception do
      begin
        FlashLog.Write('Exception(loadfromfile): ' + E.Message);
        SetResult('1', 'Error occured on file loading.', Reply, Command);
      end;
    end
  else
  begin
    FlashLog.Write('Error occured on file loading.(loadfromfile)');
    SetResult('1', '', Reply, Command);
  end;
end;

// 004C3280. The original also works out the name of an .xml file and does nothing with it
procedure TDataProcessing.save(const Command, Answer: IXMLNode);
var
  Reply: IXMLNode;
  Folder: AnsiString;
begin
  Reply := Answer.AddChild('save');
  if Command.ChildNodes.First = nil then
  begin
    SetResult('1', '', Reply, Command);
    Exit;
  end;
  Folder := 'data\' + Command.Attributes['name'];
  if Folder[Length(Folder)] <> '\' then
    Folder := Folder + '\';
  Folder := StringReplace(Folder, '/', '\', [rfReplaceAll]);
  MakeFolders(AppPath, Folder);
  if FCrypt.SaveToFile(DataFile(Command.Attributes['name'], Command.Attributes['section'] + '.rdf'),
    Command.ChildNodes.First.XML) then
  begin
    SetResult('0', '', Reply, Command);
    FlashLog.Write('File saved successfuly. (savetofile)');
  end
  else
  begin
    SetResult('1', '', Reply, Command);
    FlashLog.Write('Error occured on file saving. (savetofile)');
  end;
end;

// 004C372C
procedure TDataProcessing.del_file(const Command, Answer: IXMLNode);
var
  Reply: IXMLNode;
  FileName: AnsiString;
  Error: WideString;
begin
  Reply := Answer.AddChild('del_file');
  FileName := AppPath + '\' + Command.Attributes['path'];
  FileName := StringReplace(FileName, '/', '\', [rfReplaceAll]);
  if DeleteFileForSure(FileName) then
    SetResult('0', '', Reply, Command)
  else
  begin
    Error := Format('Error occured deleting file (%s)', [FileName]);
    SetResult('1', Error, Reply, Command);
    FlashLog.Write(Error);
  end;
end;

// 004C394C. The error text is the one for deleting (B0013)
procedure TDataProcessing.rename_file(const Command, Answer: IXMLNode);
var
  Reply: IXMLNode;
  FileName, NewName: AnsiString;
  Error: WideString;
begin
  Reply := Answer.AddChild('rename_file');
  FileName := AppPath + '\' + Command.Attributes['url'];
  FileName := StringReplace(FileName, '/', '\', [rfReplaceAll]);
  NewName := Command.Attributes['name'];
  if RenameFile(FileName, ExtractFilePath(FileName) + NewName) then
    SetResult('0', '', Reply, Command)
  else
  begin
    Error := Format('Error occured deleting file (%s)', [FileName]);
    SetResult('1', Error, Reply, Command);
    FlashLog.Write(Error);
    FlashLog.Write(Format('RenameFile() error. OldPath=%s; NewName=%s', [FileName, NewName]));
  end;
end;

// 004C3C50
procedure TDataProcessing.createuser(const Command, Answer: IXMLNode);
var
  Reply: IXMLNode;
  Folder: WideString;
begin
  Reply := Answer.AddChild('createuser');
  Folder := DataFile(Command.Attributes['name'], '');
  if DirectoryExists(Folder) then
  begin
    SetResult('1', 'Sorry, someone has already taken that name', Reply, Command);
    FlashLog.Write('Sorry, someone has already taken that name(createuser)');
  end
  else if CreateDir(Folder) then
  begin
    SetResult('0', '', Reply, Command);
    FlashLog.Write('User folder created successfuly.(createuser)');
  end
  else
  begin
    SetResult('1', 'Error occured creating user', Reply, Command);
    FlashLog.Write('Error occured creating user(createuser)');
  end;
end;

// 004C40A8
procedure TDataProcessing.radicaclose(const Command, Answer: IXMLNode);
begin
  MainForm.Quit;
end;

// 004C40DC
procedure TDataProcessing.radicarestart(const Command, Answer: IXMLNode);
begin
  MainForm.Restart;
end;

// 004C4110. type is 'fast' or something else
procedure TDataProcessing.checkupdate(const Command, Answer: IXMLNode);
var
  Kind: WideString;
begin
  Kind := Command.Attributes['type'];
  RequestUpdate(urCheck, Kind);
end;

// 004C41AC
procedure TDataProcessing.terminatecheck(const Command, Answer: IXMLNode);
begin
  if Updates[urCheck].State = ussRunning then
    Updates[urCheck].State := ussStopping;
  if Updates[urCheck].State = ussWaiting then
    Updates[urCheck].State := ussStopped;
  if FCheck <> nil then
    FCheck.Terminate;
end;

// 004C4214
procedure TDataProcessing.loadupdate(const Command, Answer: IXMLNode);
begin
  RequestUpdate(urLoad, '');
end;

// 004C4250
procedure TDataProcessing.checktrunkupdate(const Command, Answer: IXMLNode);
begin
  RequestUpdate(urCheckTrunk, '');
end;

// 004C428C
procedure TDataProcessing.terminateload(const Command, Answer: IXMLNode);
begin
  if Updates[urLoad].State = ussRunning then
    Updates[urLoad].State := ussStopping;
  if Updates[urLoad].State = ussWaiting then
    Updates[urLoad].State := ussStopped;
  if FLoad <> nil then
    FLoad.Terminate;
end;

// 004C4300
procedure TDataProcessing.fullscreen(const Command, Answer: IXMLNode);
var
  State: Integer;
begin
  State := Command.Attributes['state'];
  if State <> 0 then
    MainForm.FullScreen
  else
    MainForm.Windowed;
end;

// 004C4398
procedure TDataProcessing.openurl(const Command, Answer: IXMLNode);
var
  Url, Id: WideString;
  Width, Height: Integer;
begin
  Url := Command.Attributes['url'];
  Id := Command.Attributes['id'];
  Width := Command.Attributes['w'];
  Height := Command.Attributes['h'];
  MainForm.OpenUrl(Id, Width, Height, Url);
end;

// 004C44C8
procedure TDataProcessing.readytoreceive(const Command, Answer: IXMLNode);
begin
  MainForm.FlashManager.Ready;
end;

{ In each of the next four }
procedure TDataProcessing.LogCommand(const Command: IXMLNode; Kind, Source: Byte);
begin
  if DebugWindow <> nil then
    DebugWindow.Add('Main Flash recv: ' + Command.XML, Kind, Source);
end;

// 004C4504
procedure TDataProcessing.as3_load(const Command, Answer: IXMLNode);
var
  Id: Integer;
  Path: AnsiString;
begin
  Id := StrToInt(VarToStr(Command.Attributes['id']));
  Path := Command.Attributes['path'];
  LogCommand(Command, dkNormal, dsMain);
  MainForm.FlashAS3.Load(Id, Path);
end;

// 004C4658
procedure TDataProcessing.as3_close(const Command, Answer: IXMLNode);
var
  Id, ShowId: Integer;
begin
  Id := StrToInt(VarToStr(Command.Attributes['closeid']));
  ShowId := StrToInt(VarToStr(Command.Attributes['showid']));
  LogCommand(Command, dkNormal, dsMain);
  MainForm.FlashAS3.Close(Id, ShowId);
end;

// 004C47C0
procedure TDataProcessing.as3_transit(const Command, Answer: IXMLNode);
var
  Id: Integer;
  Xml: WideString;
begin
  Id := StrToInt(VarToStr(Command.Attributes['idto']));
  Xml := Command.Attributes['xml'];
  LogCommand(Command, dkNormal, dsToGame);
  MainForm.FlashAS3.Transit(0, Id, Xml);
end;

// 004C4918
procedure TDataProcessing.as3_setcurrentid(const Command, Answer: IXMLNode);
var
  Id: Integer;
begin
  Id := StrToInt(VarToStr(Command.Attributes['id']));
  LogCommand(Command, dkNormal, dsMain);
  MainForm.FlashAS3.SetCurrentId(Id);
end;

end.
