{ Reads and writes the game's .rdf files (docs/rdf.md), and Loaded.enc, the list of downloaded update files. The method and
  function names are ours; the class and unit names are original. }
unit uCrypt;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}
{$Q-}{$R-}

interface

uses
  SysUtils, Classes, LbCipher, LbProc, DelphiText, WinFiles;

type
  TCrypt = class(TObject)
  private
    FKey: TKey128;
    FMagic: array[0..4] of Byte;
  public
    constructor Create;
    function LoadFromFile(FileName: WideString; var Text: WideString): Boolean;
    function SaveToFile(FileName, Text: WideString): Boolean;
  end;

function FileCrc32(const FileName: AnsiString; var Crc: LongWord): Boolean;
procedure SaveEncrypted(var Text: AnsiString; const FileName: AnsiString);
function LoadEncrypted(var Text: AnsiString; const FileName: AnsiString): Boolean;

implementation

const
  Key: TKey128 = ($2D, $20, $01, $04, $06, $02, $05, $16, $0F, $33, $70, $2B, $41, $01, $2D, $01);

// 004864EC. The original also creates a TLbBlowfish component in ECB mode, which only passes calls on to LbProc
constructor TCrypt.Create;
begin
  inherited Create;
  FKey := Key;
  FMagic[0] := $FF;
  FMagic[1] := $00;
  FMagic[2] := $FF;
  FMagic[3] := $AC;
  FMagic[4] := $EB;
end;

// 00486670
function TCrypt.LoadFromFile(FileName: WideString; var Text: WideString): Boolean;
var
  Source: TFileStream;
  Plain: TMemoryStream;
  Magic: array[0..4] of Byte;
  Encoded: AnsiString;
begin
  Result := False;
  if not FileExists(FileName) then
    Exit;
  Source := TFileStream.Create(LocalPath(FileName), fmOpenRead);
  Plain := TMemoryStream.Create;
  try
    try
      FillChar(Magic, SizeOf(Magic), 0);  // ours: the original compares whatever was on the stack for a short file
      Source.Read(Magic, SizeOf(Magic));
      if CompareMem(@Magic, @FMagic, SizeOf(Magic)) then
      begin
        BFEncryptStream(Source, Plain, FKey, False);
        Plain.Position := 0;
        Text := LoadLines(Plain, True);
      end
      else
      begin
        Source.Position := 0;  // version 1: Base64 and a line end
        SetLength(Encoded, Source.Size - 2);
        if Encoded <> '' then
          Source.Read(Encoded[1], Source.Size - 2);
        Text := Utf8Decode7(BFDecryptString(Encoded, FKey));
      end;
      Result := True;
    except
      on E: Exception do
        Result := False;
    end;
  finally
    Source.Free;
    Plain.Free;
  end;
end;

// 0048685C
function TCrypt.SaveToFile(FileName, Text: WideString): Boolean;
var
  Plain: TMemoryStream;
  Target: TFileStream;
begin
  Plain := TMemoryStream.Create;
  Target := TFileStream.Create(LocalPath(FileName), fmCreate);  // B0007: the old file is gone before the new one is ready
  try
    try
      SaveUtf8(Text, Plain);
      Plain.Position := 0;
      Target.Write(FMagic, SizeOf(FMagic));
      BFEncryptStream(Plain, Target, FKey, True);
      Result := True;
    except
      on E: Exception do
        Result := False;
    end;
  finally
    Plain.Free;
    Target.Free;
  end;
end;

// 004869A0. The original has the table as a constant at 004CAAE0
procedure UpdateCrc32(Data: PByte; Count: LongWord; var Crc: LongWord);
var
  I: Integer;
  Entry: LongWord;
begin
  repeat
    Entry := (Data^ xor Crc) and $FF;
    for I := 1 to 8 do
      if Odd(Entry) then
        Entry := Entry shr 1 xor $EDB88320
      else
        Entry := Entry shr 1;
    Crc := Entry xor Crc shr 8;
    Inc(Data);
    Dec(Count);
  until Count = 0;
end;

// 004869D4. A file that cannot be opened is another kind of error, which goes to the caller
function FileCrc32(const FileName: AnsiString; var Crc: LongWord): Boolean;
var
  Data: TMemoryStream;
  Failed: Boolean;
begin
  Result := False;
  if not FileExists(FileName) then
    Exit;
  Failed := False;
  Crc := $FFFFFFFF;
  Data := TMemoryStream.Create;
  try
    try
      Data.LoadFromFile(LocalPath(FileName));
      if Data.Size > 0 then
        UpdateCrc32(Data.Memory, Data.Size, Crc);
    except
      on E: EReadError do
        Failed := True;
    end;
    Crc := not Crc;
  finally
    Data.Free;
  end;
  Result := not Failed;
end;

{ Loaded.enc: one byte, then XXTEA over the text as little-endian 32-bit words }

type
  TWords = array of LongWord;
  TTeaKey = array[0..3] of LongWord;

const
  Delta = $9E3779B9;
  TeaKey: TTeaKey = ($048FE1A7, $01936C46, $02D9BA88, $00000D80);

// 00486B50, with 00486AF0 for the mixing
procedure XxteaEncrypt(var V: TWords; const K: TTeaKey);
var
  Y, Z, Sum, E: LongWord;
  N, P, Q: Integer;

  function Mx: LongWord;
  begin
    Result := ((Z shr 5 xor Y shl 2) + (Y shr 3 xor Z shl 4)) xor ((Sum xor Y) + (K[P and 3 xor E] xor Z));
  end;

begin
  N := Length(V);
  Q := 6 + 52 div N;
  Z := V[N - 1];
  Sum := 0;
  repeat
    Sum := Sum + Delta;
    E := Sum shr 2 and 3;
    for P := 0 to N - 2 do
    begin
      Y := V[P + 1];
      Inc(V[P], Mx);
      Z := V[P];
    end;
    P := N - 1;
    Y := V[0];
    Inc(V[P], Mx);
    Z := V[P];
    Dec(Q);
  until Q = 0;
end;

// 00486CB4, with 00486C54 for the mixing
procedure XxteaDecrypt(var V: TWords; const K: TTeaKey);
var
  Y, Z, Sum, E: LongWord;
  N, P: Integer;

  function Mx: LongWord;
  begin
    Result := ((Z shr 5 xor Y shl 2) + (Y shr 3 xor Z shl 4)) xor ((Sum xor Y) + (K[P and 3 xor E] xor Z));
  end;

begin
  N := Length(V);
  Y := V[0];
  Sum := LongWord(6 + 52 div N) * Delta;
  while Sum <> 0 do
  begin
    E := Sum shr 2 and 3;
    for P := N - 1 downto 1 do
    begin
      Z := V[P - 1];
      Dec(V[P], Mx);
      Y := V[P];
    end;
    P := 0;
    Z := V[N - 1];
    Dec(V[0], Mx);
    Y := V[0];
    Dec(Sum, Delta);
  end;
end;

// 00486DB0. For a length that is no multiple of 4 it adds the remainder in spaces, not what is missing; SaveEncrypted
// always gives it multiples of 8
procedure TextToWords(const Text: AnsiString; var Words: TWords);
var
  S: AnsiString;
  N, Rest: Integer;
begin
  S := Text;
  N := Length(S) div 4;
  Rest := Length(S) mod 4;
  if Rest <> 0 then
  begin
    Inc(N);
    S := S + StringOfChar(' ', Rest);
  end;
  if N < 2 then
  begin
    N := 2;
    S := S + StringOfChar(' ', 4);
  end;
  SetLength(Words, N);
  Move(S[1], Words[0], N * 4);
end;

// 00486EC4
function WordsToText(const Words: TWords): AnsiString;
begin
  SetLength(Result, Length(Words) * 4);
  Move(Words[0], Result[1], Length(Result));
  Result := Trim(Result);
end;

// 0048716C. The original copies through a buffer of 48 KB
procedure WriteWords(const FileName: AnsiString; const Words: TWords; First: Byte);
var
  F: TFileStream;
begin
  F := TFileStream.Create(LocalPath(FileName), fmCreate);
  try
    F.Write(First, 1);
    F.Write(Words[0], Length(Words) * 4);
  finally
    F.Free;
  end;
end;

// 00486F80
function ReadWords(const FileName: AnsiString; var Words: TWords; var First: Byte): Boolean;
var
  F: TFileStream;
  Size: Integer;
begin
  Result := False;
  Size := FileSizeOf(FileName);
  if (Size < 9) or (Size mod 8 <> 1) then
    Exit;
  F := TFileStream.Create(LocalPath(FileName), fmOpenRead);
  try
    SetLength(Words, Size div 8 * 2);
    Result := (F.Read(First, 1) = 1) and (F.Read(Words[0], Size - 1) = Size - 1);
  finally
    F.Free;
  end;
end;

// 0048734C. The spaces it adds stay on the caller's text
procedure SaveEncrypted(var Text: AnsiString; const FileName: AnsiString);
var
  Words: TWords;
begin
  while Length(Text) mod 8 > 0 do
    Text := Text + ' ';
  TextToWords(Text, Words);
  XxteaEncrypt(Words, TeaKey);
  WriteWords(FileName, Words, 0);
end;

// 00487444
function LoadEncrypted(var Text: AnsiString; const FileName: AnsiString): Boolean;
var
  Words: TWords;
  First: Byte;
begin
  Result := FileExists(FileName) and ReadWords(FileName, Words, First);
  if Result then
  begin
    XxteaDecrypt(Words, TeaKey);
    Text := WordsToText(Words);
  end;
end;

end.
