{ Values shared by all units. The unit name is original, as is its spelling; the variable names are ours. }
unit uConstances;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

type
  { 0044 bytes each. The names lie at 0015 and 002A, the state at 0040 }
  TUpdateState = (usNone, usWaiting, usRunning, usStopping, usStopped, usNothing, usDone);

  TUpdateSlot = record
    Name: string[20];
    Kind: string[20];
    State: Integer;  // Ord(TUpdateState)
  end;

const
  urCheck = 1;       // look for a new version of the game
  urLoad = 2;        // download it
  urCheckTrunk = 3;  // the same two for the Funkey Trunk
  urLoadTrunk = 4;

var
  AppPath: AnsiString;                        // 004CDCD4, with a backslash at the end
  ExeName: AnsiString;                        // 004CDCD8
  ExeBuild: Integer;                          // 004CDCDC
  FilesBuild: AnsiString;                     // 004CDCE0
  NewExeFile: AnsiString;                     // 004CDCE4
  CurrentUpdate: Integer;                     // 004CDDFC: 0 or one of the ur constants

implementation

end.
