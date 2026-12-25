{ Stands in for Delphi's TThread (Classes). Not a reconstruction: whoever runs the program sets Started and decides there
  when Execute runs. }
unit Threads;

{$MODE DELPHI}

interface

type
  TThreadMethod = procedure of object;

  TThread = class(TObject)
  private
    FTerminated: Boolean;  // 000D
  protected
    procedure Synchronize(Method: TThreadMethod);
  public
    procedure Execute; virtual; abstract;
    procedure Resume;
    procedure Terminate;
    property Terminated: Boolean read FTerminated;
  end;

var
  Started: procedure(Thread: TThread);

implementation

{ Everything runs in one thread here }
procedure TThread.Synchronize(Method: TThreadMethod);
begin
  Method;
end;

procedure TThread.Resume;
begin
  Started(Self);
end;

procedure TThread.Terminate;
begin
  FTerminated := True;
end;

end.
