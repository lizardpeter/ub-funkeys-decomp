{ Part of TurboPower LockBox as the game uses it: Blowfish with 128-bit keys.

  This version of the library is broken, and the game's files depend on that. EncryptBF copies the block once and calls
  it "the halves", then computes every round from that copy, although each round should see what the round before it
  produced. Each half is therefore mixed eight times with the same value, which cancels out, and all that remains is
      output = input xor (xor of every other subkey).
  The game's .rdf files are thus xored with a constant 8 bytes, 79 7F 95 44 32 6C E5 88 for its key. See B0005. }
unit LbCipher;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}
{$Q-}{$R-}

interface

type
  TKey128 = array[0..15] of Byte;
  TBFBlock = array[0..1] of LongWord;
  TBFContext = packed record
    PBox: array[0..17] of LongWord;
    SBox: array[0..3, 0..255] of LongWord;
  end;

procedure InitEncryptBF(Key: TKey128; var Context: TBFContext);
procedure EncryptBF(const Context: TBFContext; var Block: TBFBlock; Encrypt: Boolean);

implementation

const
{$I LbCipher.inc}

// 00483E08
procedure InitEncryptBF(Key: TKey128; var Context: TBFContext);
var
  Block: TBFBlock;
  Data: LongWord;
  I, J, K: Integer;
begin
  Move(BF_P, Context.PBox, SizeOf(Context.PBox));
  Move(BF_S, Context.SBox, SizeOf(Context.SBox));
  J := 0;
  for I := 0 to 17 do
  begin
    Data := 0;
    for K := 0 to 3 do
    begin
      Data := (Data shl 8) or Key[J];
      Inc(J);
      if J >= SizeOf(Key) then
        J := 0;
    end;
    Context.PBox[I] := Context.PBox[I] xor Data;
  end;
  Block[0] := 0;
  Block[1] := 0;
  I := 0;
  repeat
    EncryptBF(Context, Block, True);
    Context.PBox[I] := Block[0];
    Context.PBox[I + 1] := Block[1];
    Inc(I, 2);
  until I > 17;
  for J := 0 to 3 do
  begin
    I := 0;
    repeat
      EncryptBF(Context, Block, True);
      Context.SBox[J, I] := Block[0];
      Context.SBox[J, I + 1] := Block[1];
      Inc(I, 2);
    until I > 255;
  end;
end;

// 00483EE4
procedure EncryptBF(const Context: TBFContext; var Block: TBFBlock; Encrypt: Boolean);
var
  Bytes: array[0..7] of Byte;  // never refreshed: this is the bug described above
  I: Integer;

  function Mix(Half: Integer): LongWord;
  begin
    Result := (((Context.SBox[0, Bytes[Half + 3]] + Context.SBox[1, Bytes[Half + 2]])
      xor Context.SBox[2, Bytes[Half + 1]]) + Context.SBox[3, Bytes[Half]]);
  end;

begin
  Move(Block, Bytes, SizeOf(Bytes));
  if Encrypt then
  begin
    Block[0] := Block[0] xor Context.PBox[0];
    I := 1;
    repeat
      Block[1] := Block[1] xor Context.PBox[I] xor Mix(0);
      Block[0] := Block[0] xor Context.PBox[I + 1] xor Mix(4);
      Inc(I, 2);
    until I > 16;
    Block[1] := Block[1] xor Context.PBox[17];
  end
  else
  begin
    Block[1] := Block[1] xor Context.PBox[17];
    I := 16;
    repeat
      Block[0] := Block[0] xor Context.PBox[I] xor Mix(4);
      Block[1] := Block[1] xor Context.PBox[I - 1] xor Mix(0);
      Dec(I, 2);
    until I < 1;
    Block[0] := Block[0] xor Context.PBox[0];
  end;
end;

end.
