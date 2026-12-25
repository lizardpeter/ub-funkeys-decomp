{ List of files to update. The class and unit names are original, the others ours. }
unit uLists;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, Classes, uConstances;

type
  PUpdateItem = ^TUpdateItem;
  TUpdateItem = record  // 0020 bytes
    Path: AnsiString;
    Hash: AnsiString;   // MD5
    Crc: AnsiString;    // CRC-32, as a decimal number
    Size: Int64;        // 0010
    Guid: AnsiString;   // 0018: the name of the downloaded file
    Loaded: Boolean;
  end;

  TUpdateList = class(TObject)
  private
    FItems: TList;                  // 001C
    function GetCount: Integer;
    function GetItem(Index: Integer): PUpdateItem;
    procedure DisposeItem(Index: Integer);
  public
    Size: Int64;                    // 0008: bytes still to be downloaded
    Folder: AnsiString;             // 0010
    Url: AnsiString;                // 0014
    IndexFile: AnsiString;          // 0018: Store.xml or Trunk.xml
    CurVersion, ExtVersion, ExtName, Version: WideString;  // 0020, 0024, 0028, 002C
    constructor Create(AFolder, AUrl, AIndexFile: AnsiString);
    destructor Destroy; override;
    procedure Clear;
    procedure Add(Item: PUpdateItem);
    property Count: Integer read GetCount;
    property Items[Index: Integer]: PUpdateItem read GetItem; default;
  end;

implementation

// 004BC90C
constructor TUpdateList.Create(AFolder, AUrl, AIndexFile: AnsiString);
begin
  inherited Create;
  Size := 0;
  if (Length(AFolder) > 0) and (AFolder[Length(AFolder)] <> '\') then
    AFolder := AFolder + '\';
  Folder := AppPath + AFolder;
  if (Length(AUrl) > 0) and (AUrl[Length(AUrl)] <> '/') then
    AUrl := AUrl + '/';
  Url := AUrl;
  IndexFile := AIndexFile;
  FItems := TList.Create;
end;

// 004BCA68
destructor TUpdateList.Destroy;
begin
  Clear;
  FItems.Free;
  inherited Destroy;
end;

// 004BCAA4
function TUpdateList.GetCount: Integer;
begin
  Result := FItems.Count;
end;

// 004BCAAC
procedure TUpdateList.Add(Item: PUpdateItem);
begin
  FItems.Add(Item);
end;

// 004BCAB8
function TUpdateList.GetItem(Index: Integer): PUpdateItem;
begin
  Result := FItems[Index];
end;

// 004BCACC; 004BCA9C only calls it
procedure TUpdateList.Clear;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    DisposeItem(I);
  FItems.Clear;
end;

// 004BCAFC
procedure TUpdateList.DisposeItem(Index: Integer);
begin
  Dispose(PUpdateItem(FItems[Index]));
end;

end.
