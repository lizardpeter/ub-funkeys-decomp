{ Downloads the files that uCheckUpdate has found. The class and unit names are original, the others ours.
  Each file is stored under a new GUID; Loaded.enc remembers which is which, so a broken download can go on later. Files
  for the Funkey Trunk are installed at once, those for the game by uRadicaManager at the next start. }
unit uLoadUpdate;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, Classes, Variants, WinFiles, XmlNodes, Timers, Threads, uConstances, uCrypt, uLogger, uLists, uUtils,
  uRadicaManager;

type
  TLoadUpdate = class(TThread)
  private
    FList: TUpdateList;       // 0040
    FResult: Integer;         // 0044
    FTrunk: Boolean;          // 004C
    FName: AnsiString;        // 0050
    FProgress: WideString;    // 0054
    FAnswer: Boolean;         // 0058: tell the movie
    FAnswerResult: Integer;   // 005C
    FAnswerReason, FAnswerMore: WideString;  // 0060, 0064
    FNewState: Integer;       // 0068
    FFile: AnsiString;        // 006C: the name of the file on its way
    function InstallTrunk: Boolean;
    procedure CheckLoaded;
    procedure SaveLoaded;
    function Download: Boolean;
    procedure ReportProgress(Sender: TObject);
    procedure SendProgress;
    procedure Finish;
    procedure Log(const Text: AnsiString);
  public
    ProgressDelay: TTimer;    // 0048
    constructor Create(Trunk: Boolean);
    procedure Execute; override;
  end;

implementation

uses
  uMainForm;

procedure TLoadUpdate.Log(const Text: AnsiString);
begin
  UpdateLog.Write(FName + Text);
end;

// 004BB150
constructor TLoadUpdate.Create(Trunk: Boolean);
begin
  inherited Create;  // suspended
  FTrunk := Trunk;
  if FTrunk then
    FName := 'loadtrunkupdate'
  else
    FName := 'loadupdate';
  if Trunk then
    FList := MainForm.TrunkList
  else
    FList := MainForm.UpdateList;
  FResult := 1;
  ProgressDelay := TTimer.Create;
  ProgressDelay.Enabled := False;
  ProgressDelay.Interval := 203;
  ProgressDelay.OnTimer := ReportProgress;
end;

// 004BB250. Nobody looks at the result (B0026)
function TLoadUpdate.InstallTrunk: Boolean;
var
  Good: Boolean;
  I: Integer;
  Item: PUpdateItem;
  Target: AnsiString;
begin
  Result := False;
  Good := True;
  try
    for I := 1 to FList.Count do
    begin
      Item := FList[I - 1];
      Target := StringReplace(Item.Path, '/', '\', [rfReplaceAll]);
      MakeFolders(AppPath, Target);
      Target := AppPath + Target;
      DeleteFileForSure(Target);
      if not CopyFile(FList.Folder + Item.Guid, Target, True) then
        Good := False;
    end;
    Result := Good;
  except
    on E: Exception do
      ;
  end;
end;

// 004BB390. Finds files of the list that an earlier download has left, and deletes the others
procedure TLoadUpdate.CheckLoaded;
var
  Text, Name, Value, Path, Crc, Guid, FileName: AnsiString;
  List, Node: IXMLNode;
  FileCrc: LongWord;
  Useless: Boolean;
  I, J: Integer;
  Item: PUpdateItem;
begin
  try
    if not LoadEncrypted(Text, FList.Folder + 'Loaded.enc') then
      Exit;
    List := LoadXMLData(Text).ChildNodes.FindNode('filelist');
    for I := 0 to List.ChildNodes.Count - 1 do
    begin
      Node := List.ChildNodes.Get(I);
      if LowerCase(AnsiString(Node.NodeName)) <> 'file' then
        Continue;
      Path := '';
      Crc := '';
      Guid := '';
      for J := 0 to Node.AttributeNodes.Count - 1 do
      begin
        Value := Trim(Node.AttributeNodes.Get(J).NodeName);
        Name := LowerCase(Value);
        Value := LowerCase(Trim(AnsiString(VarToStr(Node.Attributes[Value]))));
        if Name = 'path' then
          Path := Value;
        if Name = 'crc' then
          Crc := Value;
        if Name = 'guid' then
          Guid := Value;
      end;
      FileName := FList.Folder + Guid;
      Useless := True;
      if FileCrc32(FileName, FileCrc) and (Crc = IntToStr(Int64(FileCrc))) then
        for J := 1 to FList.Count do
        begin
          Item := FList[J - 1];
          if (AnsiCompareText(Item.Path, Path) = 0) and (Item.Crc = Crc) then
          begin
            Useless := False;
            Item.Guid := Guid;
            Item.Loaded := True;
            FList.Size := FList.Size - Item.Size;
            if AnsiCompareText(Item.Path, 'UBFunkeys.exe') = 0 then
              NewExeFile := Item.Guid;
          end;
        end;
      if Useless then
        DeleteFileForSure(FileName);
    end;
  except
    on E: Exception do
      ;
  end;
end;

// 004BB850. Also deletes the file that did not arrive completely
procedure TLoadUpdate.SaveLoaded;
var
  Text: AnsiString;
  I: Integer;
  Item: PUpdateItem;
begin
  try
    Text := '';
    for I := 1 to FList.Count do
    begin
      Item := FList[I - 1];
      if Item.Loaded then
        Text := Text + '  ' + Format('<%s %s="%s" %s="%s" %s="%s" %s="%d" />', ['file', 'path', Item.Path, 'crc', Item.Crc,
          'guid', Item.Guid, 'size', Item.Size]) + #13 + #10
      else if Item.Guid <> '' then
        DeleteFileForSure(FList.Folder + Item.Guid);
    end;
    if Text <> '' then
    begin
      Text := '<filelist>'#13#10 + Text + '</filelist>';
      DeleteFileForSure(FList.Folder + 'Loaded.enc');
      SaveEncrypted(Text, FList.Folder + 'Loaded.enc');
    end;
  except
    on E: Exception do
      ;
  end;
end;

// 004BBB18. Up to six tries for each file
function TLoadUpdate.Download: Boolean;
var
  I, Tries: Integer;
  Item: PUpdateItem;
  Path, Target: WideString;
  Good: Boolean;
begin
  Result := False;
  CheckLoaded;
  ProgressDelay.Enabled := True;
  for I := 0 to FList.Count - 1 do
  begin
    Tries := 0;
    Item := FList[I];
    if Item.Loaded then
      Continue;
    Path := Item.Path;
    FFile := ExtractFileName(StringReplace(Path, '/', '\', [rfReplaceAll]));
    Item.Guid := NewGuid;
    Target := FList.Folder + Item.Guid;
    UpdateLog.Write(WideString(FName + ': DownloadFile: src=') + Path + ';dest=' + Target);
    Good := DownloadFile(WideString(FList.Url) + Path, Target, 1800000, UpdateLog, True);
    while not Good do
    begin
      Inc(Tries);
      if Tries > 5 then
      begin
        Log(': DownloadFile: ERROR!');
        ProgressDelay.Enabled := False;
        Exit;
      end;
      Good := DownloadFile(WideString(FList.Url) + Path, Target, 1800000, UpdateLog, True);
      if Good then
        Item.Loaded := True
      else
      begin
        Log(': DownloadFile: TERMINATED!');
        if Terminated then
          Break;
      end;
    end;
    if Good then
    begin
      Log(': DownloadFile: success!');
      Item.Loaded := True;
      SaveLoaded;
      if AnsiCompareText(Item.Path, 'UBFunkeys.exe') = 0 then
        NewExeFile := Item.Guid;
    end;
    if Terminated then
    begin
      Log(': DownloadFile: TERMINATED!');
      Break;
    end;
  end;
  ProgressDelay.Enabled := False;
  Result := True;
end;

// 004BBF84
procedure TLoadUpdate.Execute;
begin
  try
    UpdateLog.Write('');
    UpdateLog.Write('-------------------------------------------------');
    Log(': start');
    if not IsOnline then
    begin
      Log(': not internet connection');
      Log(': end');
      FAnswerResult := 3;
      FAnswerReason := '';
      FAnswerMore := '';
      FAnswer := True;
      FNewState := ussNothing;
      Synchronize(Finish);
      Exit;
    end;
    ResetDownloadedBytes;
    if not Download then
    begin
      FAnswerResult := FResult;
      if FTrunk then
        FAnswerReason := 'Error occured on downloading files. (trunk update process)'
      else
        FAnswerReason := 'Error occured on downloading files.';
      FAnswerMore := '';
      FAnswer := True;
      FNewState := ussNothing;
      Synchronize(Finish);
      Log(': end');
      Exit;
    end;
    FResult := 0;
    if Terminated then
    begin
      SaveLoaded;
      FAnswer := False;
      FNewState := ussStopped;
      Synchronize(Finish);
      Log(': end');
      Exit;
    end;
    if FTrunk then
    begin
      InstallTrunk;
      DeleteFolder(FList.Folder, True, True, True);
    end;
    FAnswerResult := FResult;
    FAnswerReason := '';
    FAnswerMore := '';
    FAnswer := True;
    FNewState := ussDone;
    Synchronize(Finish);
    Log(': end');
  except
    FAnswerResult := FResult;
    FAnswerReason := '';
    FAnswerMore := '';
    FAnswer := True;
    FNewState := ussNothing;
    Synchronize(Finish);
    Log(': end');
  end;
end;

// 004BC4EC
procedure TLoadUpdate.ReportProgress(Sender: TObject);
var
  Percent, Prefix: AnsiString;
  Done: LongWord;
begin
  if Terminated then
    Exit;
  if FTrunk then
    Prefix := 'trunk';
  Done := DownloadedBytes;
  if FList.Size > 0 then
    FormatPercent(Done, LongWord(FList.Size), 2, '.', Percent)
  else
    Percent := '0';
  FProgress := WideFormat('%s<commands><%sprogress percent="%s" name="%s" /></commands>',
    ['<?xml version="1.0" encoding="UTF-8"?>', Prefix, Percent, FFile]);
  Synchronize(SendProgress);
end;

// 004BC6C8
procedure TLoadUpdate.SendProgress;
begin
  if Updates[CurrentUpdate].State = ussRunning then
    MainForm.FlashManager.Send(FProgress);
end;

// 004BC6FC
procedure TLoadUpdate.Finish;
var
  Name: WideString;
begin
  if FTrunk then
    Name := 'checktrunkupdate'
  else
    Name := 'loadupdate';
  if FAnswer then
    SendUpdateAnswer(Name, FAnswerResult, FAnswerReason, FAnswerMore);
  Updates[CurrentUpdate].State := FNewState;
  CurrentUpdate := 0;
end;

end.
