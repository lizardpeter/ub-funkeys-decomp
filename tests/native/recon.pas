{ Runs reconstructed functions for the differential tests. Usage: recon <cases> <results>.
  A case is an operation byte, a 32-bit length and that many bytes; a result is a status byte and the same. }
program recon;

{$MODE DELPHI}

uses
  SysUtils, Classes, LbCipher, uCrypt;

var
  Cases, Results: TFileStream;
  Op, Status: Byte;
  Input, Output: AnsiString;
  Crypt: TCrypt;
  Text: WideString;
  Temp: string;

procedure Block(Encrypt: Boolean);  // key, block
var
  Key: TKey128;
  Data: TBFBlock;
  Context: TBFContext;
begin
  Move(Input[1], Key, 16);
  Move(Input[17], Data, 8);
  InitEncryptBF(Key, Context);
  EncryptBF(Context, Data, Encrypt);
  SetLength(Output, SizeOf(Context) + 8);
  Move(Context, Output[1], SizeOf(Context));
  Move(Data, Output[SizeOf(Context) + 1], 8);
end;

procedure PutFile(const Data: AnsiString);
var
  F: TFileStream;
begin
  F := TFileStream.Create(Temp, fmCreate);
  if Data <> '' then
    F.Write(Data[1], Length(Data));
  F.Free;
end;

procedure GetFile;
var
  F: TFileStream;
begin
  F := TFileStream.Create(Temp, fmOpenRead);
  SetLength(Output, F.Size);
  if Output <> '' then
    F.Read(Output[1], Length(Output));
  F.Free;
end;

var
  Size: LongWord;
begin
  Cases := TFileStream.Create(ParamStr(1), fmOpenRead);
  Results := TFileStream.Create(ParamStr(2), fmCreate);
  Temp := ParamStr(2) + '.tmp';
  Crypt := TCrypt.Create;
  while Cases.Read(Op, 1) = 1 do
  begin
    Cases.Read(Size, 4);
    SetLength(Input, Size);
    if Size > 0 then
      Cases.Read(Input[1], Size);
    Output := '';
    Status := 1;
    case Op of
      0, 1: Block(Op = 0);
      2:
        begin
          PutFile(Input);
          Text := '';
          Status := Ord(Crypt.LoadFromFile(WideString(Temp), Text));
          SetLength(Output, Length(Text) * 2);
          if Output <> '' then
            Move(Text[1], Output[1], Length(Output));
        end;
      3:
        begin
          SetLength(Text, Size div 2);
          if Size > 0 then
            Move(Input[1], Text[1], Size);
          Status := Ord(Crypt.SaveToFile(WideString(Temp), Text));
          GetFile;
        end;
    end;
    Size := Length(Output);
    Results.Write(Status, 1);
    Results.Write(Size, 4);
    if Size > 0 then
      Results.Write(Output[1], Size);
  end;
  Crypt.Free;
  Cases.Free;
  Results.Free;
  DeleteFile(Temp);
end.
