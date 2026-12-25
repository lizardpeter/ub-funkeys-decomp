{ Log files. The game writes them only when started with -debug. The class and unit names are original.
  Not reconstructed yet: the constructor (00483418), the timer and the file (004837D4), and the text the original puts in
  front of each entry. }
unit uLogger;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

type
  TLogger = class(TObject)
  private
    FText: WideString;
  public
    procedure Write(const Text: WideString);
    property Text: WideString read FText;
  end;

var
  FlashLog, UpdateLog, NetLog: TLogger;  // 004CE098, 004CE09C, 004CE0A0

implementation

// 004835E0, without date and time
procedure TLogger.Write(const Text: WideString);
begin
  FText := FText + Text + #13#10;
end;

end.
