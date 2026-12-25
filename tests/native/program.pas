{ Runs reconstructed functions for tests/native/test_program.py. Usage: program <cases> <results> <empty folder>.
  A case is an operation byte, a number of texts and the texts (32-bit length, bytes); a result is a number of texts and the
  texts. Wide text is UTF-16. }
program ProgramTests;

{$MODE DELPHI}

uses
  SysUtils, Classes, CodePage, WinFiles, XmlNodes, Timers, uConstances, uLogger, uCrypt, uUtils, uLists, uSettings,
  uDataProcessing, uFlashManager;

type
  TFakeFlash = class(TFlashPlayer)
    procedure SetVariable(const Name, Value: WideString); override;
    procedure LoadMovie(const FileName: WideString); override;
  end;

var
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

procedure TFakeFlash.SetVariable(const Name, Value: WideString);
begin
  PutWide('set ' + Name);
  PutWide(Value);
end;

procedure TFakeFlash.LoadMovie(const FileName: WideString);
begin
  PutWide('movie ' + FileName);
end;

procedure Clear(const Folder: AnsiString);
var
  F: TSearchRec;
begin
  if FindFirst(Folder + '/*', faAnyFile, F) = 0 then
    repeat
      if F.Name[1] <> '.' then
        if F.Attr and faDirectory <> 0 then
        begin
          Clear(Folder + '/' + F.Name);
          RemoveDir(Folder + '/' + F.Name);
        end
        else
          SysUtils.DeleteFile(Folder + '/' + F.Name);
    until FindNext(F) <> 0;
  SysUtils.FindClose(F);
end;

procedure WriteFile(const Name, Data: AnsiString);
var
  F: TFileStream;
begin
  F := TFileStream.Create(LocalPath(AppPath + Name), fmCreate);
  if Data <> '' then
    F.Write(Data[1], Length(Data));
  F.Free;
end;

function ReadFile(const Name: AnsiString): AnsiString;
var
  F: TFileStream;
begin
  F := TFileStream.Create(LocalPath(AppPath + Name), fmOpenRead);
  SetLength(Result, F.Size);
  if Result <> '' then
    F.Read(Result[1], F.Size);
  F.Free;
end;

procedure PutFiles(const Folder: AnsiString);
var
  F: TSearchRec;
  Names: TStringList;
  I: Integer;
begin
  Names := TStringList.Create;
  Names.CaseSensitive := True;
  Names.UseLocale := False;
  if FindFirst(LocalPath(AppPath + Folder) + '*', faAnyFile, F) = 0 then
    repeat
      if F.Name[1] <> '.' then
        if F.Attr and faDirectory <> 0 then
          Names.Add(F.Name + '\')
        else
          Names.Add(F.Name);
    until FindNext(F) <> 0;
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

{ Files first: name, data; a name that ends with a backslash is a folder and has no data. An empty name ends the list }
function Files: Integer;
begin
  Result := 0;
  while Input[Result] <> '' do
    if Input[Result][Length(Input[Result])] = '\' then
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

{ Then events: a letter, and for R a packet }
procedure Session;
var
  Flash: TFakeFlash;
  Manager: TFlashManager;
  Busy: TObject;
  I: Integer;
begin
  I := Files;
  ExeBuild := 95;
  FilesBuild := '2009-08-20_5.0';
  Flash := TFakeFlash.Create;
  Manager := TFlashManager.Create(Flash);
  Busy := TObject.Create;
  for I := I to High(Input) do
    case Input[I][1] of
      'R': Manager.Receive(Wide(Copy(Input[I], 2, MaxInt)));
      'T': if Manager.SendDelay.Enabled then Manager.SendDelay.OnTimer(nil);
      'A': if Manager.AnswerDelay.Enabled then Manager.AnswerDelay.OnTimer(nil);
      'Y': Manager.Ready;
      'N': Manager.NetThread := Busy;
    end;
  while Manager.SendDelay.Enabled or Manager.AnswerDelay.Enabled do
    if Manager.SendDelay.Enabled then
      Manager.SendDelay.OnTimer(nil)
    else
      Manager.AnswerDelay.OnTimer(nil);
  Manager.Free;
  Busy.Free;
  Flash.Free;
  PutWide(FlashLog.Text);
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
        PutWide(FlashLog.Text);
        PutFiles('');
      end;
    8:
      begin
        WriteFile('f', Input[0]);
        S := '';
        Put(BoolToStr(LoadBase64File(AppPath + Input[1], S), '1', '0'));
        Put(S);
        PutWide(FlashLog.Text);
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
        PutWide(FlashLog.Text);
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
    FlashLog := TLogger.Create;
    Run(Op);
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
