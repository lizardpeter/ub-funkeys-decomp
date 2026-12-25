{ Part of TurboPower LockBox as the game uses it: Blowfish and Base64 over streams. }
unit LbProc;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}
{$Q-}{$R-}

interface

uses
  SysUtils, Classes, LbCipher;

type
  ECipherException = class(Exception);

procedure BFEncryptStream(InStream, OutStream: TStream; const Key: TKey128; Encrypt: Boolean);
procedure LbDecodeBase64(InStream, OutStream: TStream);
function BFDecryptString(const Text: AnsiString; const Key: TKey128): AnsiString;

implementation

// 0048508C, without its progress callback, which the game never sets
procedure BFEncryptStream(InStream, OutStream: TStream; const Key: TKey128; Encrypt: Boolean);
var
  Context: TBFContext;
  Block: TBFBlock;
  Bytes: array[0..7] of Byte absolute Block;
  I, Count: Integer;
begin
  InitEncryptBF(Key, Context);
  Count := InStream.Size div SizeOf(Block);
  if Encrypt then
    Inc(Count);
  for I := 1 to Count - 1 do
  begin
    if InStream.Read(Block, SizeOf(Block)) <> SizeOf(Block) then
      raise ECipherException.Create('Invalid file format');
    EncryptBF(Context, Block, Encrypt);
    OutStream.Write(Block, SizeOf(Block));
  end;
  if Encrypt then
  begin
    FillChar(Block, SizeOf(Block), 0);
    Count := InStream.Size mod SizeOf(Block);
    if InStream.Read(Block, Count) <> Count then
      raise ECipherException.Create('Invalid file format');
    Bytes[7] := Count;
    EncryptBF(Context, Block, Encrypt);
    OutStream.Write(Block, SizeOf(Block));
  end
  else
  begin
    if InStream.Read(Block, SizeOf(Block)) <> SizeOf(Block) then
      raise ECipherException.Create('Invalid file format');
    EncryptBF(Context, Block, Encrypt);
    OutStream.Write(Block, Bytes[7]);  // B0006: up to 255 bytes from an 8-byte block
  end;
end;

// 00485544
procedure LbDecodeBase64(InStream, OutStream: TStream);
const
  Alphabet: AnsiString = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/';

  function Value(C: Byte): Byte;  // 004CAA90, a table; characters outside the alphabet count as 0
  var
    P: Integer;
  begin
    P := Pos(AnsiChar(C), Alphabet);
    if P > 0 then
      Result := P - 1
    else
      Result := 0;
  end;

var
  InBuf: array[0..87] of Byte;
  OutBuf: array[0..65] of Byte;
  I, O, Count: Byte;
  K: Integer;
  B1, B2: Byte;
begin
  repeat
    O := 0;
    I := 0;
    Count := InStream.Read(InBuf, SizeOf(InBuf));
    if Count = 0 then
      Exit;
    while I < Count do
    begin
      for K := 0 to 3 do
        if (InBuf[I + K] < 43) or (InBuf[I + K] > 122) then
          raise Exception.Create('Invalid Base64 Character');
      B1 := Value(InBuf[I + 1]);
      B2 := Value(InBuf[I + 2]);
      OutBuf[O] := (Value(InBuf[I]) shl 2) or (B1 shr 4);
      Inc(O);
      if InBuf[I + 2] <> Ord('=') then
      begin
        OutBuf[O] := Byte(B1 shl 4) or (B2 shr 2);
        Inc(O);
        if InBuf[I + 3] <> Ord('=') then
        begin
          OutBuf[O] := Byte(B2 shl 6) or Value(InBuf[I + 3]);
          Inc(O);
        end;
      end;
      Inc(I, 4);
    end;
    OutStream.Write(OutBuf, O);
  until Count < SizeOf(InBuf);
end;

// 00485874, decrypting half
function BFDecryptString(const Text: AnsiString; const Key: TKey128): AnsiString;
var
  Source, Plain, Cipher: TMemoryStream;
begin
  Source := TMemoryStream.Create;
  Plain := TMemoryStream.Create;
  Cipher := TMemoryStream.Create;
  try
    if Text <> '' then
      Source.Write(Text[1], Length(Text));
    Source.Position := 0;
    LbDecodeBase64(Source, Cipher);
    Cipher.Position := 0;
    BFEncryptStream(Cipher, Plain, Key, False);
    Plain.Position := 0;
    SetLength(Result, Plain.Size);
    if Plain.Size > 0 then
      Plain.Read(Result[1], Plain.Size);
  finally
    Source.Free;
    Plain.Free;
    Cipher.Free;
  end;
end;

end.
