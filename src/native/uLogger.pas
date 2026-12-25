{ Log files. The game writes them only when started with -debug. The class and unit names are original, the others ours. }
unit uLogger;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, Classes, WinFiles, DelphiText, XmlNodes, Timers, Desktop, uConstances;

type
  TLogger = class(TObject)
  private
    FEnabled: Boolean;            // 0004
    FIndentXml: Boolean;          // 000C
    FFileName: AnsiString;        // 0010
    FSettings: TFormatSettings;   // 0014
    FText: WideString;            // 00D4: what is not in the file yet
    procedure TimerEvent(Sender: TObject);
    function TimeStamp: AnsiString;
  public
    SaveDelay: TTimer;            // 0008
    constructor Create(const FileName: AnsiString);
    destructor Destroy; override;
    procedure Write(const Text: WideString); virtual;
    procedure Flush;
  end;

{ 0048392C: what the unit does at the start of the program }
procedure CreateLogs;

var
  FlashLog, UpdateLog, NetLog: TLogger;  // 004CE098, 004CE09C, 004CE0A0

implementation

procedure CreateLogs;
begin
  FlashLog := TLogger.Create('UBFunkeys.log');
  UpdateLog := TLogger.Create('UBFunkeysUpdate.log');
  NetLog := TLogger.Create('UBFunkeysNet.log');
end;

// 00483418
constructor TLogger.Create(const FileName: AnsiString);
begin
  inherited Create;
  FEnabled := LowerCase(TheDesktop.Parameter) = '-debug';
  FSettings := DefaultFormatSettings;
  FSettings.ShortDateFormat := 'mm/dd/yyyy';
  FSettings.LongTimeFormat := 'hh:nn:ss.zzz';
  FSettings.DateSeparator := '/';
  FSettings.TimeSeparator := ':';
  SaveDelay := TTimer.Create;
  SaveDelay.OnTimer := TimerEvent;
  SaveDelay.Interval := 1000;
  SaveDelay.Enabled := True;
  FIndentXml := True;
  FFileName := AppPath + FileName;
end;

// 004835A0
destructor TLogger.Destroy;
begin
  SaveDelay.Enabled := False;
  SaveDelay.Free;
  Flush;
  inherited Destroy;
end;

function TLogger.TimeStamp: AnsiString;
begin
  Result := '[' + DateTimeToStr(TheDesktop.Now, FSettings) + '] ';
end;

// 004835E0. XML goes in without the time
procedure TLogger.Write(const Text: WideString);
var
  Entry: WideString;
begin
  if not FEnabled then
    Exit;
  if FIndentXml and (Copy(Text, 1, 1) = '<') then
    try
      Entry := FormatXMLData(Text);
    except
      on E: Exception do
        Entry := WideString(TimeStamp + E.Message + ':') + Text;
    end
  else
    Entry := WideString(TimeStamp) + Text;
  FText := FText + #13#10 + Entry;
end;

// 004837D4
procedure TLogger.Flush;
var
  Target: TFileStream;
  Data: AnsiString;
begin
  if FText = '' then
    Exit;
  if FileExists(FFileName) then
  begin
    Target := TFileStream.Create(LocalPath(FFileName), fmOpenReadWrite);
    Data := '';
  end
  else
  begin
    Target := TFileStream.Create(LocalPath(FFileName), fmCreate);
    Data := #$EF#$BB#$BF;
  end;
  try
    Target.Position := Target.Size;
    Data := Data + Utf8Encode7(FText);
    Target.Write(Data[1], Length(Data));
    FText := '';
  finally
    Target.Free;
  end;
end;

// 004838D8
procedure TLogger.TimerEvent(Sender: TObject);
begin
  Flush;
end;

end.
