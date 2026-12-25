{ Server addresses from data\system\config.rdf. The class and unit names are original, the others ours. }
unit uSettings;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, XmlNodes, uConstances, uCrypt, uLogger;

type
  TSettings = class(TObject)
  private
    FCrypt: TCrypt;            // 0004
    procedure Load;
  public
    Host: AnsiString;          // 0008: game server
    Host1: AnsiString;         // 000C: server for levels made by players
    Store: AnsiString;         // 0010: updates
    TrunkStore: AnsiString;    // 0014: Funkey Trunk
    constructor Create;
    destructor Destroy; override;
  end;

implementation

// 0049944C
constructor TSettings.Create;
begin
  inherited Create;
  FCrypt := TCrypt.Create;
  Load;
end;

// 004994B8
destructor TSettings.Destroy;
begin
  FCrypt.Free;
  inherited Destroy;
end;

// 0049959C, with 004994E8 for reading the value
procedure TSettings.Load;
var
  Text: WideString;
  Document, Root: IXMLNode;
  Name: AnsiString;
  I: Integer;

  function Value: AnsiString;
  begin
    Result := Root.ChildNodes[I].Attributes['value'];
  end;

begin
  if not FCrypt.LoadFromFile(AppPath + 'data\system\config.rdf', Text) then
    Exit;
  try
    Document := LoadXMLData(Text);
    Root := Document.ChildNodes.First;
    for I := 0 to Root.ChildNodes.Count - 1 do
    begin
      Name := Root.ChildNodes[I].NodeName;
      if Name = 'host' then
        Host := Value;
      if Name = 'host1' then
        Host1 := Value;
      if Name = 'store' then
        Store := Value;
      if Name = 'trunkstore' then
        TrunkStore := Value;
    end;
  except
    on E: Exception do
      FlashLog.Write('Exception: ' + E.Message);
  end;
end;

end.
