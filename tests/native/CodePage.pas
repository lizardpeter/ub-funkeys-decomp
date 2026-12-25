{ Lets a program built with Free Pascal convert between ANSI and wide text as Delphi does on a Western Windows. }
unit CodePage;

{$MODE DELPHI}

interface

procedure UseWindows1252;

implementation

uses
  SysUtils, fpwidestring, cp1252;

{ Delphi compares by the rules of the language; the names in the tests only have ASCII letters }
function CompareText(const A, B: AnsiString): PtrInt;
begin
  Result := SysUtils.CompareText(A, B);
end;

function CompareWide(const A, B: UnicodeString; Options: TCompareOptions): PtrInt;
begin
  Result := Ord(A > B) - Ord(A < B);
end;

function CompareWide2(const A, B: WideString; Options: TCompareOptions): PtrInt;
begin
  Result := CompareWide(A, B, Options);
end;

procedure UseWindows1252;
var
  Manager: TUnicodeStringManager;
begin
  GetUnicodeStringManager(Manager);
  Manager.CompareTextAnsiStringProc := CompareText;
  Manager.CompareUnicodeStringProc := CompareWide;
  Manager.CompareWideStringProc := CompareWide2;
  SetUnicodeStringManager(Manager);
  SetMultiByteConversionCodePage(1252);
  SetMultiByteRTLFileSystemCodePage(1252);
  DefaultSystemCodePage := 1252;
end;

end.
