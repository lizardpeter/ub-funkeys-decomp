{ The start of the program and the installing of updates. That the unit has this name is likely, not certain
  (records/units.tsv); the function names are ours.

  An update cannot replace the exe while it runs. So the game copies itself (or the new exe) to UBFunkeys_Update.exe,
  starts that and ends; PrepareStart then runs in the copy, installs the files, and starts UBFunkeys.exe again. }
unit uRadicaManager;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, Classes, Variants, WinFiles, XmlNodes, Desktop, uConstances, uCrypt, uPlacesWindow, uUtils;

function HasNeededFiles: Boolean;
procedure InstallFolder(const Folder: AnsiString);
procedure InstallUpdate;
function DeleteFolder(Folder: AnsiString; Unused, StopOnError, Itself: Boolean): Boolean;
procedure MakeFolders(Base: AnsiString; const Path: AnsiString);
function IsOnlyInstance: Boolean;
function PrepareStart: Boolean;
function GetFilesBuild: AnsiString;
function GetExeBuild: Integer;

implementation

var
  Window: TPlacesWND;  // 004CE208

// 004C11CC
function HasNeededFiles: Boolean;
const
  Names: array[0..4] of AnsiString = ('Main.swf', 'data\system\guide.rdf', 'data\system\options.rdf',
    'data\system\config.rdf', 'misc\MainMenu.swf');
var
  I: Integer;
begin
  Result := True;
  for I := 0 to High(Names) do
    Result := Result and FileExists(AppPath + Names[I]);
end;

procedure ShowProgress;
begin
  if Window <> nil then
  begin
    Window.KeepOnTop;
    TheDesktop.Update;
  end;
end;

// 004C123C. Moves files that lie in update\ under their own names; only used when Loaded.enc is missing
procedure InstallFolder(const Folder: AnsiString);
var
  F: TSearchRec;
  Target, Source: AnsiString;
  Found: Integer;
begin
  Found := FindFirst(Folder + '*.*', faAnyFile, F);
  try
    while Found = 0 do
    begin
      if (F.Attr and faDirectory <> 0) and (F.Name <> '.') and (F.Name <> '..') then
        InstallFolder(Folder + F.Name + '\');
      if F.Attr and faDirectory = 0 then
      begin
        Target := Folder;
        Delete(Target, Pos('update\', Target), 6);
        Delete(Target, Length(Target), 1);
        if not DirectoryExists(Target) then
          CreateDir(Target);
        Source := Folder + F.Name;
        Target := Target + '\' + F.Name;
        F.Name := Trim(F.Name);
        if (Length(F.Name) > 0) and ((F.Name[1] <> '{') or (F.Name[Length(F.Name)] <> '}')) then
        begin
          DeleteFile(Target);
          CopyFile(Source, Target, True);
          ShowProgress;
        end;
      end;
      Found := FindNext(F);
    end;
  finally
    FindClose(F);
  end;
end;

// 004C1524
procedure InstallUpdate;
var
  Folder, Text, Name, Value, Path, Crc, Guid, Source, Target: AnsiString;
  List, Node: IXMLNode;
  I, J: Integer;
begin
  Folder := AppPath + 'update' + '\';
  try
    if not LoadEncrypted(Text, Folder + 'Loaded.enc') then
    begin
      InstallFolder(Folder);
      Exit;
    end;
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
          Crc := Value;  // B0003: not looked at
        if Name = 'guid' then
          Guid := Value;
      end;
      if AnsiCompareText(Path, 'UBFunkeys.exe') = 0 then
        Continue;
      Source := Folder + Guid;
      if FileExists(Source) then
      begin
        Target := StringReplace(Path, '/', '\', [rfReplaceAll]);
        MakeFolders(AppPath, Target);
        Target := AppPath + Target;
        DeleteFileForSure(Target);
        CopyFile(Source, Target, True);
        ShowProgress;
      end;
    end;
    CopyFile(AppPath + 'update' + '\' + 'Store.xml', AppPath + 'Store.xml', False);
  except
    on E: Exception do
      ;
  end;
end;

// 004C1A28. The second parameter only goes on to the folders inside
function DeleteFolder(Folder: AnsiString; Unused, StopOnError, Itself: Boolean): Boolean;
var
  F: TSearchRec;
  Name: AnsiString;
  Found: Integer;
begin
  if Folder[Length(Folder)] <> '\' then
    Folder := Folder + '\';
  Result := False;
  if not DirectoryExists(Folder) then
    Exit;
  Result := True;
  Found := FindFirst(Folder + '*', faAnyFile, F);
  try
    while Found = 0 do
    begin
      Name := Folder + F.Name;
      if F.Attr and faDirectory = 0 then
      begin
        Result := DeleteFileForSure(Name);
        if not Result and StopOnError then
          Exit;
      end
      else if (F.Name <> '') and (F.Name <> '.') and (F.Name <> '..') then
      begin
        Result := DeleteFolder(Name, Unused, StopOnError, True);
        if not Result and StopOnError then
          Exit;
      end;
      Found := FindNext(F);
    end;
  finally
    FindClose(F);
  end;
  if Result and Itself and not RemoveDir(Folder) then
    Result := False;
end;

// 004C1C30. Creates every folder of Path that ends with a backslash
procedure MakeFolders(Base: AnsiString; const Path: AnsiString);
var
  I: Integer;
  Folder: WideString;
begin
  if Base[Length(Base)] <> '\' then
    Base := Base + '\';
  for I := 1 to Length(Path) do
    if Path[I] = '\' then
    begin
      Folder := Base + Copy(Path, 1, I - 1);
      if not DirectoryExists(Folder) then
        CreateDir(Folder);
    end;
end;

// 004C1D50. Shows the window of a game that already runs
function IsOnlyInstance: Boolean;
begin
  Result := not TheDesktop.ShowWindow('TMainForm', 'U.B. Funkeys');
end;

// 004C1E4C. False when the program must end instead of showing the game
function PrepareStart: Boolean;
begin
  Result := True;
  if not TheDesktop.HasFlashPlayer then
  begin
    TheDesktop.ShowMessage('Please install Adobe Flash Player 10 or higher (http://get.adobe.com/flashplayer/).');
    TheDesktop.Open('http://get.adobe.com/flashplayer/', AppPath);
    Result := False;
    Exit;
  end;
  if LowerCase(ExeName) = LowerCase('UBFunkeys_Update.exe') then
  begin
    Result := False;
    try
      Window := nil;
      try
        if FileExists(AppPath + 'misc\update_screen.swf') then
          Window := TPlacesWND.Create;
      except
        on E: Exception do
        begin
          if Window <> nil then
            Window.Free;
          Window := nil;
        end;
      end;
      while FileExists(AppPath + 'UBFunkeys.exe') do  // B0015
      begin
        Sleep(0);
        DeleteFile(AppPath + 'UBFunkeys.exe');
        if Window <> nil then
          Window.KeepOnTop;
      end;
      CopyFile(AppPath + 'UBFunkeys_Update.exe', AppPath + 'UBFunkeys.exe', False);
      InstallUpdate;
      DeleteFolder(AppPath + 'update', True, True, True);
      if Window <> nil then
        Window.Free;
      TheDesktop.Open(AppPath + 'UBFunkeys.exe', AppPath);
      Sleep(0);
      TheDesktop.Terminate;
    except
    end;
  end
  else
    try
      while FileExists(AppPath + 'UBFunkeys_Update.exe') do
      begin
        Sleep(0);
        DeleteFile(AppPath + 'UBFunkeys_Update.exe');
      end;
    except
    end;
end;

// 004C2240: date and version from the list of files, such as 2009_07_16_544
function GetFilesBuild: AnsiString;
var
  Document, Root: IXMLNode;
begin
  if not FileExists(AppPath + 'Store.xml') then
  begin
    Result := 'unknown';
    Exit;
  end;
  Document := NewXMLDocument('1.0');
  Document.LoadFromFile(AppPath + 'Store.xml');
  Root := Document.ChildNodes[0];
  Result := Root.Attributes['date'] + '_' + Root.Attributes['version'];
end;

// 004C256C, with 004C2438: the last number of the exe's version
function GetExeBuild: Integer;
var
  A, B, C, D: Integer;
begin
  if TheDesktop.ExeVersion(A, B, C, D) then
    Result := D
  else
    Result := 0;
end;

end.
