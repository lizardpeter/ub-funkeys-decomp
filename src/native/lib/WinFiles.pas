{ The file functions of Delphi's SysUtils and Windows that the game calls, with Windows paths on any system.
  Not a reconstruction: the originals are a part of Delphi and Windows. }
unit WinFiles;

{$MODE DELPHI}

interface

uses
  SysUtils, Classes;

type
  { FindFirst finds everything in a folder, sorted by name as on an NTFS disk, with '.' and '..' }
  TSearchRec = record
    Attr: Integer;
    Name: AnsiString;
    Names: TStringList;
    At: Integer;
  end;

function LocalPath(const Name: AnsiString): AnsiString;
function FileExists(const Name: AnsiString): Boolean;
function DirectoryExists(const Name: AnsiString): Boolean;
function CreateDir(const Name: AnsiString): Boolean;
function DeleteFile(const Name: AnsiString): Boolean;
function RenameFile(const OldName, NewName: AnsiString): Boolean;
function CopyFile(const Source, Target: AnsiString; FailIfExists: Boolean): Boolean;
procedure FileSetReadOnly(const Name: AnsiString; ReadOnly: Boolean);
function FileSizeOf(const Name: AnsiString): Integer;
function ExtractFilePath(const Name: AnsiString): AnsiString;
function ExtractFileName(const Name: AnsiString): AnsiString;
function RemoveDir(const Name: AnsiString): Boolean;
function FindFirst(const Pattern: AnsiString; Attr: Integer; var F: TSearchRec): Integer;
function FindNext(var F: TSearchRec): Integer;
procedure FindClose(var F: TSearchRec);

implementation

function LocalPath(const Name: AnsiString): AnsiString;
begin
{$IFDEF MSWINDOWS}
  Result := Name;
{$ELSE}
  Result := StringReplace(Name, '\', '/', [rfReplaceAll]);
{$ENDIF}
end;

function FileExists(const Name: AnsiString): Boolean;
begin
  Result := SysUtils.FileExists(LocalPath(Name)) and not SysUtils.DirectoryExists(LocalPath(Name));
end;

function DirectoryExists(const Name: AnsiString): Boolean;
begin
  Result := SysUtils.DirectoryExists(LocalPath(Name));
end;

function CreateDir(const Name: AnsiString): Boolean;
begin
  Result := not DirectoryExists(Name) and SysUtils.CreateDir(LocalPath(Name));
end;

function DeleteFile(const Name: AnsiString): Boolean;
begin
  Result := FileExists(Name) and SysUtils.DeleteFile(LocalPath(Name));
end;

function RenameFile(const OldName, NewName: AnsiString): Boolean;
begin
  Result := not FileExists(NewName) and not DirectoryExists(NewName) and
    SysUtils.RenameFile(LocalPath(OldName), LocalPath(NewName));
end;

function CopyFile(const Source, Target: AnsiString; FailIfExists: Boolean): Boolean;
var
  Data: TMemoryStream;
begin
  Result := False;
  if not FileExists(Source) or FailIfExists and FileExists(Target) then
    Exit;
  Data := TMemoryStream.Create;
  try
    try
      Data.LoadFromFile(LocalPath(Source));
      Data.SaveToFile(LocalPath(Target));
      Result := True;
    except
    end;
  finally
    Data.Free;
  end;
end;

procedure FileSetReadOnly(const Name: AnsiString; ReadOnly: Boolean);
begin
{$IFDEF MSWINDOWS}
  SysUtils.FileSetAttr(Name, SysUtils.FileGetAttr(Name) and not 1 or Ord(ReadOnly));
{$ENDIF}
end;

function FileSizeOf(const Name: AnsiString): Integer;
var
  Found: SysUtils.TSearchRec;
begin
  Result := -1;
  if SysUtils.FindFirst(LocalPath(Name), faAnyFile, Found) = 0 then
    Result := Found.Size;
  SysUtils.FindClose(Found);
end;

function ExtractFilePath(const Name: AnsiString): AnsiString;
var
  I: Integer;
begin
  I := Length(Name);
  while (I > 0) and not (Name[I] in ['\', ':']) do
    Dec(I);
  Result := Copy(Name, 1, I);
end;

function ExtractFileName(const Name: AnsiString): AnsiString;
begin
  Result := Copy(Name, Length(ExtractFilePath(Name)) + 1, MaxInt);
end;

function RemoveDir(const Name: AnsiString): Boolean;
begin
  Result := SysUtils.RemoveDir(LocalPath(Name));
end;

function FindFirst(const Pattern: AnsiString; Attr: Integer; var F: TSearchRec): Integer;
var
  Found: SysUtils.TSearchRec;
begin
  F.Names := TStringList.Create;
  F.Names.UseLocale := False;
  if SysUtils.FindFirst(LocalPath(ExtractFilePath(Pattern)) + '*', faAnyFile, Found) = 0 then
    repeat
      F.Names.AddObject(Found.Name, TObject(PtrInt(Found.Attr)));
    until SysUtils.FindNext(Found) <> 0;
  SysUtils.FindClose(Found);
  F.Names.Sort;
  F.At := -1;
  Result := FindNext(F);
end;

function FindNext(var F: TSearchRec): Integer;
begin
  Inc(F.At);
  Result := 18;  // no more files
  if F.At >= F.Names.Count then
    Exit;
  F.Name := F.Names[F.At];
  F.Attr := PtrInt(F.Names.Objects[F.At]);
  Result := 0;
end;

procedure FindClose(var F: TSearchRec);
begin
  FreeAndNil(F.Names);
end;

end.
