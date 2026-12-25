{ Stands in for Delphi's TTimer (ExtCtrls) and the Flash Player control. Not a reconstruction: whoever runs the program
  calls OnTimer when the time is up, and implements TFlashPlayer. }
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

  TFlashPlayer = class(TObject)
  public
    procedure SetVariable(const Name, Value: WideString); virtual; abstract;
    procedure LoadMovie(const FileName: WideString); virtual; abstract;
  end;

implementation

end.
