{ The window with messages that opens when the game is started with -debug. The unit name is original, the others ours.
  Not reconstructed yet: the window itself (00487A04 and the class around it). }
unit uDebugWindow;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

type
  { Kind chooses the color. Source is a bit number in a set of what to show }
  TDebugWindow = class(TObject)
  public
    procedure Add(const Text: WideString; Kind, Source: Byte); virtual; abstract;  // 00487A04
  end;

const
  dkNormal = 0;
  dkError = 1;
  dkSent = 2;
  dkFromServer = 3;

  dsProgram = 0;
  dsHub = 1;
  dsMain = 2;       // from the main movie, and calls from games
  dsToMain = 3;
  dsToGame = 4;
  dsGameError = 5;
  dsServer = 6;
  dsImages = 7;
  dsGameCommand = 21;

var
  DebugWindow: TDebugWindow;  // 004CE0D4: nil without -debug

procedure DebugLog(const Text: WideString; Kind, Source: Byte);

implementation

// 004879A0
procedure DebugLog(const Text: WideString; Kind, Source: Byte);
begin
  if DebugWindow <> nil then
    DebugWindow.Add(Text, Kind, Source);
end;

end.
