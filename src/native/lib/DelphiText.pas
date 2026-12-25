{ Text helpers the game takes from the Delphi 7 runtime and SynUnicode. Newer Delphi and Free Pascal versions of the
  UTF-8 functions behave differently for characters above FFFF and for damaged text, so the old ones are kept here. }
unit DelphiText;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}
{$Q-}{$R-}

interface

uses
  Classes;

function Utf8Encode7(const S: WideString): AnsiString;
function Utf8Decode7(const S: AnsiString): WideString;
procedure SaveUtf8(const S: WideString; Stream: TStream);
function IsUtf8(Stream: TStream): Boolean;
function LoadLines(Stream: TStream; Utf8: Boolean): WideString;

implementation

// 004069DC, 004067C8: every UTF-16 unit on its own, so surrogates become three bytes each
function Utf8Encode7(const S: WideString): AnsiString;
var
  I, N: Integer;
  C: Word;
begin
  SetLength(Result, Length(S) * 3);
  N := 0;
  for I := 1 to Length(S) do
  begin
    C := Word(S[I]);
    if C < $80 then
    begin
      Result[N + 1] := AnsiChar(C);
      Inc(N);
    end
    else if C < $800 then
    begin
      Result[N + 1] := AnsiChar($C0 or (C shr 6));
      Result[N + 2] := AnsiChar($80 or (C and $3F));
      Inc(N, 2);
    end
    else
    begin
      Result[N + 1] := AnsiChar($E0 or (C shr 12));
      Result[N + 2] := AnsiChar($80 or ((C shr 6) and $3F));
      Result[N + 3] := AnsiChar($80 or (C and $3F));
      Inc(N, 3);
    end;
  end;
  SetLength(Result, N);
end;

// 00406A88, 004068A4: any damage makes the whole text empty; four-byte sequences are not understood
function Utf8Decode7(const S: AnsiString): WideString;
var
  I, N: Integer;
  C: Byte;
  W: Word;
  Text: WideString;

  function Continuation(var Value: Word): Boolean;
  begin
    Result := (I <= Length(S)) and (Byte(S[I]) and $C0 = $80);
    if Result then
      Value := Word((Value shl 6) or (Byte(S[I]) and $3F));
    Inc(I);
  end;

begin
  Result := '';
  SetLength(Text, Length(S));
  I := 1;
  N := 0;
  while I <= Length(S) do
  begin
    C := Byte(S[I]);
    Inc(I);
    W := C;
    if C and $80 <> 0 then
    begin
      W := C and $3F;
      if C and $20 <> 0 then
        if not Continuation(W) then
          Exit;
      if not Continuation(W) then
        Exit;
    end;
    Inc(N);
    Text[N] := WideChar(W);
  end;
  SetLength(Text, N);
  Result := Text;
end;

// 0047C104 with UTF-8 and a byte order mark
procedure SaveUtf8(const S: WideString; Stream: TStream);
const
  Mark: array[0..2] of Byte = ($EF, $BB, $BF);
var
  Text: AnsiString;
begin
  Stream.Write(Mark, SizeOf(Mark));
  Text := Utf8Encode7(S);
  if Text <> '' then
    Stream.Write(Text[1], Length(Text));
end;

// 0047C090, 0047BDE0, 0047BDA8. A byte order mark, or the first character above ASCII in the first 16 KB is good UTF-8 and
// not among the last ones there. Plain ASCII counts as no
function IsUtf8(Stream: TStream): Boolean;
var
  Data: array of Byte;
  I, N: Integer;

  // how many bytes of the form 10xxxxxx follow; steps over them
  function Trailing: Integer;
  begin
    Result := 0;
    Inc(I);
    while (I < N) and (Result < 4) do
    begin
      if not (Data[I] in [$80..$BF]) then
        Break;
      Inc(Result);
      Inc(I);
    end;
  end;

  function Second(First, Last: Byte): Boolean;
  begin
    Inc(I);
    Result := (I < N) and (Data[I] >= First) and (Data[I] <= Last);
  end;

begin
  Result := False;
  N := Stream.Size - Stream.Position;
  if N > $4000 then
    N := $4000;
  if N <= 0 then
    Exit;
  SetLength(Data, N);
  Stream.ReadBuffer(Data[0], N);
  Stream.Position := Stream.Position - N;
  if (N >= 3) and (Data[0] = $EF) and (Data[1] = $BB) and (Data[2] = $BF) then
    Exit(True);
  I := 0;
  while (I < N) and (Data[I] < $80) do
    Inc(I);
  if I = N then
    Exit;
  case Data[I] of
    $C2..$DF: Result := Trailing = 1;
    $E0: Result := Second($A0, $BF) and (Trailing = 1);
    $E1..$EC, $EE, $EF: Result := Trailing = 2;
    $ED: Result := Second($80, $9F) and (Trailing = 1);
    $F0: Result := Second($90, $BF) and (Trailing = 2);
    $F1..$F3: Result := Trailing = 3;
    $F4: Result := Second($80, $8F) and (Trailing = 2);
  end;
  Result := Result and (I + 1 < N);
end;

// 0047C4C4, 0047C2C4, 0047AE3C, 0047A78C: a TWideStringList loaded from UTF-8, then read back as one text. This turns
// every kind of line end into CR LF, drops the last one, and ends the text at the first zero character. Text that is not
// UTF-8 is ANSI; the original also knows UTF-16 with a byte order mark.
function LoadLines(Stream: TStream; Utf8: Boolean): WideString;
var
  Raw: AnsiString;
  Text: WideString;
  I, First: Integer;
  Started: Boolean;

  function Unit_(Index: Integer): Word;
  begin
    if Index <= Length(Text) then
      Result := Word(Text[Index])
    else
      Result := 0;
  end;

begin
  Result := '';
  SetLength(Raw, Stream.Size - Stream.Position);
  if Raw <> '' then
    Stream.Read(Raw[1], Length(Raw));
  if Utf8 then
  begin
    if Copy(Raw, 1, 3) = #$EF#$BB#$BF then
      Delete(Raw, 1, 3);
    Text := Utf8Decode7(Raw);
  end
  else
    Text := Raw;
  I := 1;
  Started := False;
  while Unit_(I) <> 0 do
  begin
    First := I;
    while not (Unit_(I) in [0, 10..13]) and (Unit_(I) <> $2028) and (Unit_(I) <> $2029) do
      Inc(I);
    if Started then
      Result := Result + #13#10;
    Result := Result + Copy(Text, First, I - First);
    Started := True;
    if Unit_(I) <> 0 then
    begin
      Inc(I);
      if (Unit_(I - 1) = 13) and (Unit_(I) = 10) then
        Inc(I);
    end;
  end;
end;

end.
