{ Runs the commands in a packet from the movie. The class and unit names are original, the others ours. }
unit uCommandParser;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, XmlNodes;

type
  { Each published method is a command of the same name }
  TCommandMethod = procedure(const Command, Answer: IXMLNode) of object;

  {$M+}
  TCommandParser = class(TObject)
  protected
    procedure Run(const Name: AnsiString; const Command, Answer: IXMLNode);
    procedure SetResult(const Result_, Reason: WideString; const Answer, Command: IXMLNode);
  public
    procedure Execute(const Commands, Answer: IXMLNode);
  end;
  {$M-}

implementation

// 004875A8. An error in one command does not stop the next; nobody hears of it (B0012)
procedure TCommandParser.Execute(const Commands, Answer: IXMLNode);
var
  I: Integer;
begin
  for I := 0 to Commands.ChildNodes.Count - 1 do
    try
      Run(Commands.ChildNodes[I].NodeName, Commands.ChildNodes[I], Answer);
    except
    end;
end;

// 0048772C. An unknown command is ignored
procedure TCommandParser.Run(const Name: AnsiString; const Command, Answer: IXMLNode);
var
  Method: TMethod;
begin
  Method.Code := MethodAddress(Name);
  if Method.Code <> nil then
  begin
    Method.Data := Self;
    TCommandMethod(Method)(Command, Answer);
  end;
end;

// 004877D0. The answer repeats the attributes of the command
procedure TCommandParser.SetResult(const Result_, Reason: WideString; const Answer, Command: IXMLNode);
var
  I: Integer;
  Name, Value: WideString;
begin
  for I := 0 to Command.AttributeNodes.Count - 1 do
  begin
    Name := Command.AttributeNodes[I].NodeName;
    Value := Command.Attributes[Name];
    Answer.Attributes[Name] := Value;
  end;
  Answer.Attributes['result'] := Result_;
  Answer.Attributes['reason'] := Reason;
end;

end.
