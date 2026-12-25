{ Values shared by all units. The unit name is original, as is its spelling; the variable names are ours. }
unit uConstances;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

type
  { 0044 bytes each. Name lies at 0015, Kind at 002A and State at 0040; nothing uses the text at 0000 }
  TUpdateSlot = record
    Name: string[20];
    Kind: string[20];
    State: Integer;  // one of the uss constants
  end;

const
  urCheck = 1;       // look for a new version of the game
  urLoad = 2;        // download it
  urCheckTrunk = 3;  // the same two for the Funkey Trunk
  urLoadTrunk = 4;

  ussNone = 0;      // the values of TUpdateSlot.State
  ussWaiting = 1;
  ussRunning = 2;
  ussStopping = 3;
  ussStopped = 4;
  ussNothing = 5;   // finished, there is nothing more to do
  ussDone = 6;      // finished, the next step can start

var
  AppPath: AnsiString;                        // 004CDCD4, with a backslash at the end
  ExeName: AnsiString;                        // 004CDCD8
  ExeBuild: Integer;                          // 004CDCDC
  FilesBuild: AnsiString;                     // 004CDCE0
  NewExeFile: AnsiString;                     // 004CDCE4: the name of a downloaded UBFunkeys.exe
  Os: Byte;                                   // 004CDCE8: for OsName
  Administrator: Boolean;                     // 004C92A0
  IdleKeys, PageWait: Integer;                // 004CDCC8, 004CDCD0: counters that input sets to 0
  Updates: array[urCheck..urLoadTrunk] of TUpdateSlot;  // 004CDCEC. Nothing ever sets the names (B0021)
  CurrentUpdate: Integer;                     // 004CDDFC: 0 or one of the ur constants

implementation

end.
