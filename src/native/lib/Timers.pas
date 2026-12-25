{ Stands in for Delphi's TTimer (ExtCtrls). Not a reconstruction: whoever runs the program calls OnTimer when the time is
  up. }
unit Timers;

{$MODE DELPHI}

interface

uses
  Classes;

type
  TTimer = class(TObject)
  public
    Enabled: Boolean;
    Interval: Integer;  // milliseconds
    OnTimer: TNotifyEvent;
  end;

implementation

end.
