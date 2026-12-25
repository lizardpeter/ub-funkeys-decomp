{ Looks on the update server for new files, for the game or for the Funkey Trunk. The class and unit names are original,
  the others ours. The fast check compares only date and version of the two file lists; the full check compares every
  file. }
unit uCheckUpdate;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, Classes, Variants, md5, WinFiles, XmlNodes, Timers, Threads, uConstances, uCrypt, uLogger, uLists, uUtils,
  uRadicaManager;

type
  TCheckUpdate = class(TThread)
  private
    FList: TUpdateList;       // 0040
    FTrunk: Boolean;          // 0044
    FName: WideString;        // 0048: the name of the command
    FResult: Integer;         // 004C: 0 no new files, 1 error, 2 new files
    FReason: WideString;      // 0050
    FFast: Boolean;           // 0054
    FDone, FTotal: LongWord;  // 0060, 0064: files
    FProgress: WideString;    // 0068
    FAnswer: Boolean;         // 006C: tell the movie
    FAnswerResult: Integer;   // 0070
    FAnswerReason, FAnswerMore: WideString;  // 0074, 0078
    FNewState: Integer;       // 007C
    function DownloadList: Boolean;
    function Prepare: Boolean;
    function CompareFile(const Path, Hash, Crc: AnsiString): Integer;
    function CompareFiles: Boolean;
    procedure FullCheck;
    function CompareVersions: Boolean;
    procedure FastCheck;
    procedure ReportProgress(Sender: TObject);
    procedure SendProgress;
    procedure Finish;
    procedure Log(const Text: WideString);
  public
    ProgressDelay: TTimer;    // 005C
    constructor Create(const Kind: WideString; Trunk: Boolean);
    procedure Execute; override;
  end;

implementation

uses
  uMainForm;

{ Every message but two starts with the name of the command }
procedure TCheckUpdate.Log(const Text: WideString);
begin
  UpdateLog.Write(FName + Text);
end;

// 004BCBE8. Nothing ever frees these threads (B0023)
constructor TCheckUpdate.Create(const Kind: WideString; Trunk: Boolean);
begin
  inherited Create;  // suspended
  FTrunk := Trunk;
  if Trunk then
    FName := 'checktrunkupdate'
  else
    FName := 'checkupdate';
  if Trunk then
    FList := MainForm.TrunkList
  else
    FList := MainForm.UpdateList;
  FFast := False;
  if Kind = 'fast' then
    FFast := True;
  ProgressDelay := TTimer.Create;
  ProgressDelay.Enabled := False;
  ProgressDelay.Interval := 203;
  ProgressDelay.OnTimer := ReportProgress;
end;

// 004BCD54
function TCheckUpdate.DownloadList: Boolean;
begin
  Result := DownloadFile(FList.Url + FList.IndexFile, FList.Folder + FList.IndexFile, 1800000, UpdateLog, True);
end;

// 004BCDEC
function TCheckUpdate.Prepare: Boolean;
begin
  Result := False;
  Log(': preparation for check start');
  if not DirectoryExists(FList.Folder) and not CreateDir(FList.Folder) then
  begin
    FReason := 'Error occured when creating a folder for update process.';
    Log(': not create update dir: ' + FList.Folder);
    Log(': preparation for check end');
    Exit;
  end;
  Log(': preparation for check end');
  Log(': get store XML start');
  try
    if not DownloadList then
    begin
      FReason := 'Error occured when downloading the file list from the server.';
      Log(': not loaded');
      Log(': get store XML end');
      Exit;
    end;
    Log(': get store XML end');
  except
    on E: Exception do
    begin
      Log(': ' + E.Message);
      Log(': get store XML end');
      Exit;
    end;
  end;
  Result := True;
end;

// 004BD29C. 0: the file is missing or different, 1: it is the same, 2: error
function TCheckUpdate.CompareFile(const Path, Hash, Crc: AnsiString): Integer;
var
  FileName: WideString;
  FileCrc: LongWord;
  Digest: TMDDigest;
  Text: AnsiString;
  Data: TFileStream;
  Raw: AnsiString;
  I: Integer;
begin
  Result := 1;
  Log(': CheckChangesFile start: ' + Path);
  try
    FileName := AppPath + Path;
    if not FileExists(FileName) then
    begin
      Log(': CheckChangesFile end');
      Log(': file not exist');
      Result := 0;
      Exit;
    end;
    if Crc <> '' then
    begin
      if not FileCrc32(FileName, FileCrc) then
      begin
        Log(': CheckChangesFile end');
        Result := 2;
        Exit;
      end;
      if Crc <> IntToStr(Int64(FileCrc)) then
      begin
        Log(': incorrect CRC');
        Result := 0;
      end;
      Log(': CheckChangesFile end');
      Exit;
    end;
    if Pos(ExeName, Path) > 0 then
    begin
      // For the exe the hash is a build number, compared as text (B0024)
      if IntToStr(ExeBuild) < Hash then
        Result := 0;
      Exit;
    end;
    Data := TFileStream.Create(LocalPath(FileName), fmOpenRead);
    try
      SetLength(Raw, Data.Size);
      if Raw <> '' then
        Data.Read(Raw[1], Length(Raw));
    finally
      Data.Free;
    end;
    Digest := MD5String(Raw);
    Text := '';
    for I := 0 to 15 do
      Text := Text + IntToHex(Digest[I], 1);
    if Hash <> Text then
      Result := 0;
  except
    on E: Exception do
    begin
      Log(': ' + E.Message);
      Log(': CheckChangesFile end');
      Result := 2;
    end;
  end;
end;

// 004BD710
function TCheckUpdate.CompareFiles: Boolean;
var
  Document, Root, Node: IXMLNode;
  Path, FileName: WideString;
  Name, Value, Hash, Crc: AnsiString;
  Size: LongWord;
  I, J, Compared: Integer;
  Item: PUpdateItem;
begin
  Log(': CheckUpdate start');
  try
    FList.Clear;
    if FileExists(AppPath + 'Store.xml') then
    begin
      Document := NewXMLDocument('1.0');
      Document.LoadFromFile(AppPath + 'Store.xml');
      if Document.ChildNodes[0].HasAttribute('extversion') then
        FList.CurVersion := Document.ChildNodes[0].Attributes['extversion'];
    end;
    Document := NewXMLDocument('1.0');
    Document.LoadFromFile(FList.Folder + FList.IndexFile);
    Root := Document.ChildNodes[0];
    FList.Version := Root.Attributes['date'] + '_' + Root.Attributes['version'];
    if Root.HasAttribute('extversion') then
      FList.ExtVersion := Root.Attributes['extversion'];
    if Root.HasAttribute('extname') then
      FList.ExtName := Root.Attributes['extname'];
    FDone := 0;
    FTotal := Root.ChildNodes.Count;
    ProgressDelay.Enabled := not FTrunk;
    for I := 0 to Root.ChildNodes.Count - 1 do
    begin
      Node := Root.ChildNodes[I];
      Path := '';
      Hash := '';
      Crc := '';
      Size := 0;
      for J := 0 to Node.AttributeNodes.Count - 1 do
      begin
        Value := Trim(Node.AttributeNodes.Get(J).NodeName);
        Name := LowerCase(Value);
        Value := Trim(AnsiString(VarToStr(Node.Attributes[Value])));
        if Name = 'path' then
          Path := Value;
        if Name = 'hash' then
          Hash := Value;
        if Name = 'size' then
          Size := StrToInt(Value);
        if Name = 'crc' then
          Crc := Value;
      end;
      FileName := StringReplace(Path, '/', '\', [rfReplaceAll]);
      Compared := CompareFile(FileName, Hash, Crc);
      if Compared = 2 then
        Break;  // B0025: files after this one are not looked at, and the result is not an error
      if Compared = 0 then
      begin
        New(Item);
        Item.Path := Path;
        Item.Hash := Hash;
        Item.Crc := Crc;
        Item.Size := Size;
        Item.Guid := '';
        Item.Loaded := False;
        FList.Add(Item);
        FList.Size := FList.Size + Size;
      end;
      Inc(FDone);
      if Terminated then
        Break;
    end;
    Result := True;
  finally
    ProgressDelay.Enabled := False;
    Log(': CheckUpdate end');
  end;
end;

// 004BE008
procedure TCheckUpdate.FullCheck;
begin
  FResult := 1;
  FReason := 'Error occured on checking new version.';
  DeleteFileForSure(FList.Folder + 'Store.xml');
  DeleteFileForSure(FList.Folder + 'Store.xml.bak');
  if not Prepare then
    Exit;
  try
    if not CompareFiles then
      FReason := 'Error occured  when configuring file list.'
    else if not Terminated then
      if FList.Count > 0 then
      begin
        FResult := 2;
        FReason := 'New files have been found on the server. Downloading...';
      end
      else
      begin
        FResult := 0;
        FReason := 'New files have not been found on the server, the game is loading.';
      end;
  except
  end;
end;

// 004BE2F8. Only for the game: the names of folder and file are fixed
function TCheckUpdate.CompareVersions: Boolean;
var
  Mine: AnsiString;
  Theirs, Ours: IXMLNode;
begin
  Result := False;
  try
    Mine := AppPath + 'Store.xml';
    if not FileExists(Mine) then
    begin
      Log(': file not exists (' + WideString(Mine) + ')');
      Exit;
    end;
    Theirs := NewXMLDocument('1.0');
    Theirs.LoadFromFile(AppPath + 'update' + '\' + 'Store.xml');
    Ours := NewXMLDocument('1.0');
    Ours.LoadFromFile(Mine);
    FList.Version := Theirs.ChildNodes[0].Attributes['date'] + '_' + Theirs.ChildNodes[0].Attributes['version'];
    if (Theirs.ChildNodes[0].Attributes['date'] = Ours.ChildNodes[0].Attributes['date']) and
      (Theirs.ChildNodes[0].Attributes['version'] = Ours.ChildNodes[0].Attributes['version']) then
    begin
      FResult := 0;
      Log(': not find new files');
    end
    else
    begin
      Log(': find new files');
      FResult := 2;
    end;
  except
    on E: Exception do
    begin
      Log(': Exception: ' + E.Message);
      Exit;
    end;
  end;
  Result := True;
end;

// 004BE960
procedure TCheckUpdate.FastCheck;
begin
  Log(': DoFastCheckUpdate');
  FResult := 1;
  FReason := 'Error occured on checking new version.';
  if Prepare and CompareVersions and not Terminated then
    case FResult of
      0: FReason := 'New files have not been found on the server, the game is loading.';
      2: FReason := 'New files have been found on the server. Downloading...';
    end;
end;

// 004BEB8C
procedure TCheckUpdate.Execute;
var
  Kind: AnsiString;
begin
  if FFast then
    Kind := '(FAST)'
  else
    Kind := '(FULL)';
  UpdateLog.Write('');
  UpdateLog.Write('-------------------------------------------------');
  Log(': start ' + Kind);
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
  FList.Clear;
  FList.Size := 0;
  if FFast then
    FastCheck;
  if FTrunk or not FFast or (FResult <> 0) then
    FullCheck;
  if FTrunk then
  begin
    DeleteFileForSure(FList.Folder + 'Trunk.xml');
    DeleteFileForSure(AppPath + 'Trunk.xml');
    if FResult = 0 then
      DeleteFolder(FList.Folder, True, True, True);
    FAnswer := False;
    if FResult = 2 then
      FNewState := ussDone
    else if not Terminated then
    begin
      FAnswerResult := FResult;
      FAnswerReason := FReason;
      FAnswerMore := '';
      FAnswer := True;
      FNewState := ussNothing;
    end
    else
      FNewState := ussStopped;
    Synchronize(Finish);
    Log(': end');
  end
  else if not Terminated then
  begin
    if FResult = 0 then
      CopyFile(FList.Folder + 'Store.xml', AppPath + 'Store.xml', True);  // B0020
    FAnswerResult := FResult;
    FAnswerReason := FReason;
    FAnswerMore := '';
    if FResult = 2 then
      FAnswerMore := WideFormat('version="%s" size="%d" curversion="%s" extversion="%s" extname="%s"',
        [FList.Version, FList.Size, FList.CurVersion, FList.ExtVersion, FList.ExtName]);
    if FResult = 0 then
      FNewState := ussNothing
    else
      FNewState := ussDone;
    FAnswer := True;
    Synchronize(Finish);
    Log(': end');
  end
  else
  begin
    Log(': end');
    FAnswer := False;
    FNewState := ussStopped;
    Synchronize(Finish);
  end;
end;

// 004BF0E8
procedure TCheckUpdate.ReportProgress(Sender: TObject);
var
  Percent: AnsiString;
begin
  if Terminated or FTrunk then
    Exit;
  if Integer(FTotal) > 0 then
    FormatPercent(FDone, FTotal, 2, '.', Percent)
  else
    Percent := '0';
  FProgress := WideFormat('%s<commands><progress percent="%s" /></commands>',
    ['<?xml version="1.0" encoding="UTF-8"?>', Percent]);
  Synchronize(SendProgress);
end;

// 004BF250
procedure TCheckUpdate.SendProgress;
begin
  if Updates[CurrentUpdate].State = ussRunning then
    MainForm.FlashManager.Send(FProgress);
end;

// 004BF284
procedure TCheckUpdate.Finish;
begin
  if FAnswer then
    SendUpdateAnswer(FName, FAnswerResult, FAnswerReason, FAnswerMore);
  Updates[CurrentUpdate].State := FNewState;
  CurrentUpdate := 0;
end;

end.
