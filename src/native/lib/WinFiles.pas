{ The file functions of Delphi's SysUtils and Windows that the game calls, with Windows paths on any system.
  Not a reconstruction: the originals are a part of Delphi and Windows. }
unit WinFiles;

{$MODE DELPHI}

interface

uses
  SysUtils, Classes;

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
  Found: TSearchRec;
begin
  Result := -1;
  if FindFirst(LocalPath(Name), faAnyFile, Found) = 0 then
    Result := Found.Size;
  FindClose(Found);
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

end.
