{ Helpers used by the other units. The unit name is original (it is in its error messages); the function names are ours. }
unit uUtils;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, Classes, Variants, WinFiles, XmlNodes, Desktop, Web, uConstances, uLogger, uDebugWindow;

function DownloadedBytes: LongWord;
procedure ResetDownloadedBytes;
function DownloadFile(const Url: AnsiString; const FileName: WideString; Timeout: Integer; const Log: TLogger;
  Count: Boolean): Boolean;
procedure SendUpdateAnswer(const Name: WideString; Result_: Integer; const Reason, More: WideString);
function IsOnline: Boolean;
function NewGuid: AnsiString;
function ReplaceFirst(var Text: WideString; const Old, New: WideString): Boolean;
procedure FormatPercent(Value, Total: LongWord; Digits: Byte; Separator: AnsiChar; var Text: AnsiString);
function DeleteFileForSure(const FileName: AnsiString): Boolean;
function GetOs: Byte;
function OsName(Os: Byte): AnsiString;
procedure UrlEncode(const S: AnsiString; var Result_: AnsiString);
function Base64Encode(const S: AnsiString): AnsiString;
function Base64Decode(const S: AnsiString): AnsiString;
function Base64ForUrl(const S: AnsiString): AnsiString;
function SaveBase64File(const Data, FileName: AnsiString): Boolean;
function LoadBase64File(const FileName: AnsiString; var Data: AnsiString): Boolean;
function OpenTag(const Node: IXMLNode; Open: Boolean; const Attribute: AnsiString; const Value: WideString): WideString;
function CloseTag(const Node: IXMLNode; Always: Boolean): WideString;
function CDataElement(const Node: IXMLNode): WideString;

implementation

uses
  uMainForm;

var
  Downloaded: LongWord;  // 004CE1FC

// 004BF300
function DownloadedBytes: LongWord;
begin
  Result := Downloaded;
end;

// 004BF308
procedure ResetDownloadedBytes;
begin
  Downloaded := 0;
end;

// 004BF310; 0 when the server's answer has no status
function HttpStatus: Integer;
var
  S: AnsiString;
begin
  Result := 0;
  S := TheWeb.Status;
  if S <> '' then
    Result := StrToInt(S);
end;

// 004BF3A8
function DownloadFile(const Url: AnsiString; const FileName: WideString; Timeout: Integer; const Log: TLogger;
  Count: Boolean): Boolean;
var
  Target: file;
  Buffer: array[0..1023] of Byte;
  Done, Total, Status: Integer;
begin
  Result := False;
  Total := 0;
  try
    if not TheWeb.Start(ExeName, Timeout) then
    begin
      Log.Write('ERROR InternetOpen() uUtils function: DownloadFile()');
      Exit;
    end;
    if not TheWeb.Open(Url) then
    begin
      Log.Write('ERROR InternetOpenURL() uUtils function: DownloadFile()');
      TheWeb.Close;
      Exit;
    end;
    Status := HttpStatus;
    if Status <> 200 then
    begin
      Log.Write(Format('ERROR: HTTP status code = %d', [Status]));
      TheWeb.Close;
      Exit;
    end;
    AssignFile(Target, LocalPath(FileName));
    Rewrite(Target, 1);
    repeat
      if not TheWeb.Read(Buffer, SizeOf(Buffer), Done) then
      begin
        Log.Write('ERROR InternetReadFile() uUtils function: DownLoadFile()');
        CloseFile(Target);
        TheWeb.Close;
        if Count then
          Dec(Downloaded, Total);
        Exit;
      end;
      BlockWrite(Target, Buffer, Done);
      if Count then
        Inc(Downloaded, Done);
      Inc(Total, Done);
    until Done = 0;
    CloseFile(Target);  // B0022: both handles stay open
    Result := True;
  except
    on E: Exception do
    begin
      Log.Write('EXCEPTION: ' + E.Message + ' uUtils function: DownloadFile()');
      if Count then
        Dec(Downloaded, Total);
      TheWeb.Close;
      try
        CloseFile(Target);
      except
      end;
    end;
  end;
end;

// 004BF928
procedure SendUpdateAnswer(const Name: WideString; Result_: Integer; const Reason, More: WideString);
begin
  MainForm.FlashManager.Send('<?xml version="1.0" encoding="UTF-8"?><commands><' + Name + ' result="' +
    WideString(IntToStr(Result_)) + '" reason="' + Reason + '" ' + More + ' /></commands>');
end;

// 004BFB04
function IsOnline: Boolean;
begin
  Result := TheWeb.Online;
end;

// 004BFB1C
function NewGuid: AnsiString;
begin
  Result := TheDesktop.NewGuid;
end;

// 004BFB44. Goes through ANSI text, so characters outside the Windows code page are lost
function ReplaceFirst(var Text: WideString; const Old, New: WideString): Boolean;
var
  At, Next: Integer;
  S: AnsiString;
begin
  Result := False;
  if (Length(Text) = 0) or (Length(Old) = 0) then
    Exit;
  At := Pos(Old, Text);
  if At = 0 then
    Exit;
  S := '';
  if At > 1 then
    S := WideString(S) + Copy(Text, 1, At - 1);
  S := WideString(S) + New;
  Next := At + Length(Old);
  if Next <= Length(Text) then
    S := WideString(S) + Copy(Text, Next, Length(Text) - Next + 1);
  Text := S;
  Result := True;
end;

// 004BFCB0
procedure FormatPercent(Value, Total: LongWord; Digits: Byte; Separator: AnsiChar; var Text: AnsiString);
var
  Scale, Number: Int64;
  I: Integer;
  Whole: Extended;
begin
  Text := '';
  if Total = 0 then
    Exit;
  Scale := 1;
  for I := 1 to Digits do
    Scale := Scale * 10;
  Whole := Int64(Value) * Scale * 100;
  Number := Round(Whole / Total);
  Text := IntToStr(Number);
  if Length(Text) <= Digits then
  begin
    while Length(Text) < Digits do
      Text := '0' + Text;
    Text := '0' + Separator + Text;
  end
  else if Digits > 0 then
    Text := Copy(Text, 1, Length(Text) - Digits) + Separator + Copy(Text, Length(Text) - Digits + 1, Digits);
end;

// 004BFE64. Tries for about a second, for files that are still in use
function DeleteFileForSure(const FileName: AnsiString): Boolean;
var
  I: Integer;
begin
  Result := True;
  if not FileExists(FileName) then
    Exit;
  FileSetReadOnly(FileName, False);
  DeleteFile(FileName);
  I := 0;
  while FileExists(FileName) and (I < 30) do
  begin
    Sleep(30);
    DeleteFile(FileName);
    Inc(I);
  end;
  Result := not FileExists(FileName);
end;

// 004C0020. Knows nothing after Windows Vista and 7; Windows XP for 64 bits and Server 2003 are unknown too
function GetOs: Byte;
var
  Family, Major, Minor: Integer;
  Service: AnsiString;
begin
  Result := 0;
  if not TheDesktop.OsVersion(Family, Major, Minor, Service) then
    Exit;
  if Family = 1 then
  begin
    if (Major = 4) and (Minor = 0) then
      Result := 1
    else if (Major = 4) and (Minor = 10) then
    begin
      if Copy(Service, 2, 1) = 'A' then
        Result := 3
      else
        Result := 2;
    end
    else if (Major = 4) and (Minor = 90) then
      Result := 5;
  end
  else if Family = 2 then
    if Major <= 4 then
      Result := 4
    else if (Major = 5) and (Minor = 0) then
      Result := 6
    else if (Major = 5) and (Minor = 1) then
      Result := 7
    else if Major = 6 then
      Result := 8;
end;

// 004C00B8
function OsName(Os: Byte): AnsiString;
begin
  case Os of
    0: Result := 'Unknown';
    1: Result := 'Win95';
    2: Result := 'Win98';
    3: Result := 'Win98SE';
    4: Result := 'WinNT';
    5: Result := 'WinME';
    6: Result := 'Win2000';
    7: Result := 'WinXP';
    8: Result := 'WinVista';
  end;
end;

// 004C0300. Leaves control characters and everything above ASCII as it is (B0011)
procedure UrlEncode(const S: AnsiString; var Result_: AnsiString);
const
  Digits: array[0..15] of AnsiChar = '0123456789abcdef';
var
  I: Integer;
begin
  for I := 1 to Length(S) do
    if S[I] in [' ', '"', '#', '%', '<', '>', '[', '\', ']', '^', '`', '{', '|', '}', '~'] then
      Result_ := Result_ + '%' + Digits[Ord(S[I]) shr 4] + Digits[Ord(S[I]) and 15]
    else
      Result_ := Result_ + S[I];
end;

const
  Alphabet: AnsiString = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/';

// 004C081C. The original uses Indy's TIdEncoderMIME and would log an error, which cannot happen
function Base64Encode(const S: AnsiString): AnsiString;
var
  I, J, N: Integer;
  Group: LongWord;
begin
  Result := '';
  I := 1;
  while I <= Length(S) do
  begin
    Group := 0;
    N := 0;
    for J := 0 to 2 do
    begin
      Group := Group shl 8;
      if I + J <= Length(S) then
      begin
        Group := Group or Ord(S[I + J]);
        Inc(N);
      end;
    end;
    for J := 0 to 3 do
      if J <= N then
        Result := Result + Alphabet[Group shr (18 - 6 * J) and 63 + 1]
      else
        Result := Result + '=';
    Inc(I, 3);
  end;
end;

// Indy's TIdDecoderMIME, for text that is well formed
function Base64Decode(const S: AnsiString): AnsiString;
var
  I, J, N: Integer;
  Group: LongWord;
begin
  Result := '';
  I := 1;
  while I + 3 <= Length(S) do
  begin
    Group := 0;
    N := 3;
    for J := 0 to 3 do
    begin
      Group := Group shl 6;
      if S[I + J] = '=' then
        Dec(N)
      else
        Group := Group or LongWord(Pos(S[I + J], Alphabet) - 1);
    end;
    for J := 1 to N do
      Result := Result + AnsiChar(Group shr (24 - 8 * J) and $FF);
    Inc(I, 4);
  end;
end;

// 004C0960
function Base64ForUrl(const S: AnsiString): AnsiString;
begin
  Result := StringReplace(Base64Encode(S), '/', '@', [rfReplaceAll]);
end;

// 004C04FC
function SaveBase64File(const Data, FileName: AnsiString): Boolean;
var
  F: TFileStream;
  S: AnsiString;
begin
  Result := False;
  if Data = '' then
    Exit;
  try
    F := TFileStream.Create(LocalPath(FileName), fmCreate);
    try
      S := Base64Decode(Data);
      if S <> '' then
        F.Write(S[1], Length(S));
      Result := True;
    finally
      F.Free;
    end;
  except
    on E: Exception do
    begin
      FlashLog.Write('Base64ToJpeg EXCEPTION: ' + E.Message);
      DebugLog('Base64ToJpeg EXCEPTION: ' + E.Message, dkError, dsImages);
    end;
  end;
end;

// 004C0688
function LoadBase64File(const FileName: AnsiString; var Data: AnsiString): Boolean;
var
  F: TFileStream;
  S: AnsiString;
begin
  Result := False;
  try
    F := TFileStream.Create(LocalPath(FileName), fmOpenRead);
    try
      SetLength(S, F.Size);
      if S <> '' then
        F.Read(S[1], Length(S));
      Data := Base64Encode(S);
      Result := True;
    finally
      F.Free;
    end;
  except
    on E: Exception do
    begin
      FlashLog.Write('JpegToBase64 EXCEPTION: ' + E.Message);
      DebugLog('JpegToBase64 EXCEPTION: ' + E.Message, dkError, dsImages);
    end;
  end;
end;

// 004C09DC. Puts Value in place of the attribute with the given name (in lower case)
function OpenTag(const Node: IXMLNode; Open: Boolean; const Attribute: AnsiString; const Value: WideString): WideString;
var
  I: Integer;
  Name: AnsiString;
begin
  Result := '<' + Node.NodeName + ' ';
  Name := LowerCase(Attribute);
  for I := 0 to Node.AttributeNodes.Count - 1 do
    if LowerCase(AnsiString(Node.AttributeNodes[I].NodeName)) = Name then
      Result := Result + WideString(Name) + '="' + Value + '" '
    else
      Result := Result + Node.AttributeNodes[I].XML + ' ';
  if Node.HasChildNodes or Open then
    Result := Result + '>'
  else
    Result := Result + ' />';
end;

// 004C0C5C
function CloseTag(const Node: IXMLNode; Always: Boolean): WideString;
begin
  Result := '';
  if Node.HasChildNodes or Always then
    Result := '</' + Node.NodeName + '>';
end;

// 004C0CFC
function CDataElement(const Node: IXMLNode): WideString;
var
  I: Integer;
begin
  Result := OpenTag(Node, True, '', '') + '<![CDATA[';
  if Node.HasChildNodes then
    for I := 0 to Node.ChildNodes.Count - 1 do
      Result := Result + Node.ChildNodes[I].XML
  else if Node.IsTextElement then
    Result := Result + Node.NodeValue;
  Result := Result + ']]>' + CloseTag(Node, True);
end;

end.
