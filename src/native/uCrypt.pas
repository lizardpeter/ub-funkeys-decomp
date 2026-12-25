{ Reads and writes the game's .rdf files (docs/rdf.md). The method names are ours; the class and unit names are original. }
unit uCrypt;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, Classes, LbCipher, LbProc, DelphiText;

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
  Source := TFileStream.Create(FileName, fmOpenRead);
  Plain := TMemoryStream.Create;
  try
    try
      FillChar(Magic, SizeOf(Magic), 0);  // ours: the original compares whatever was on the stack for a short file
      Source.Read(Magic, SizeOf(Magic));
      if CompareMem(@Magic, @FMagic, SizeOf(Magic)) then
      begin
        BFEncryptStream(Source, Plain, FKey, False);
        Plain.Position := 0;
        Text := LoadLines(Plain);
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
  Target := TFileStream.Create(FileName, fmCreate);  // B0007: the old file is gone before the new one is ready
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

end.
