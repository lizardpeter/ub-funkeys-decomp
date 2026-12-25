{ Lets a program built with Free Pascal convert between ANSI and wide text as Delphi does on a Western Windows. }
unit CodePage;

{$MODE DELPHI}

interface

procedure UseWindows1252;

implementation

uses
  fpwidestring, cp1252;

procedure UseWindows1252;
begin
  SetMultiByteConversionCodePage(1252);
  SetMultiByteRTLFileSystemCodePage(1252);
  DefaultSystemCodePage := 1252;
end;

end.
