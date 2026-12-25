{ Requests of the movie to the game servers: players, cribs and levels made by players. The class and unit names are
  original, the others ours. One request runs at a time, in its own thread; TFlashManager.NetThread points to it.

  A packet <netcommands> with h="1" goes to the server for levels (host1), which has an address for each command; any
  other packet is sent to the game server (host) as it is. }
unit uNetManagerThread;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, Classes, Variants, DelphiText, WinFiles, XmlNodes, Timers, Threads, Web, uConstances, uLogger, uDebugWindow,
  uUtils, uRadicaManager;

type
  TAnswerEvent = procedure(const Text: WideString) of object;

  TNetManagerThread = class(TThread)
  private
    FPacket: WideString;        // 0040
    FAnswer: WideString;        // 0044
    FLogKind, FLogSource: Byte; // 0048, 004C
    FLogText: WideString;       // 0050
    FHttp: TIdHTTP;             // 0054
    FTimedOut: Boolean;         // 005C
    FOnAnswer: TAnswerEvent;    // 0060
    procedure TimeOut(Sender: TObject);
    procedure SendAnswer;
    procedure Run;
    function Request(const Packet: WideString; var Answer: WideString): Boolean;
    procedure Finish;
    procedure Debug(const Text: WideString; Kind, Source: Byte);
    procedure DoDebug;
  public
    TimeLimit: TTimer;          // 0058
    constructor Create(const Packet: WideString; OnAnswer: TAnswerEvent);
    procedure Execute; override;
  end;

implementation

uses
  uMainForm;

const
  Prolog = '<?xml version="1.0" encoding="UTF-8"?>';
  hmGet = 1;  // TIdHTTPMethod
  hmPost = 2;

// 004B83A8. The thread starts at once
constructor TNetManagerThread.Create(const Packet: WideString; OnAnswer: TAnswerEvent);
begin
  Debug('NetMgr from flash: ' + Packet, dkNormal, dsServer);
  NetLog.Write('NetMgr from flash: ' + Packet);
  FPacket := Packet;
  FOnAnswer := OnAnswer;
  FHttp := nil;
  FTimedOut := False;
  TimeLimit := TTimer.Create;
  TimeLimit.Interval := 30000;
  TimeLimit.OnTimer := TimeOut;
  TimeLimit.Enabled := False;
  inherited Create;
  Resume;
end;

// 004B84EC. Runs in the main thread and frees the connection while the other thread uses it (B0028)
procedure TNetManagerThread.TimeOut(Sender: TObject);
begin
  TimeLimit.Enabled := False;
  FTimedOut := True;
  if FHttp <> nil then
  begin
    FHttp.Free;
    FHttp := nil;
  end;
end;

// 004B8510
procedure TNetManagerThread.SendAnswer;
begin
  DebugLog('NetMgr to Flash: ' + FAnswer, dkSent, dsServer);
  FOnAnswer(FAnswer);
end;

// 004B8594
procedure TNetManagerThread.Run;
begin
  if Request(FPacket, FAnswer) then
    Synchronize(SendAnswer);
end;

// 004B8E9C
function TNetManagerThread.Request(const Packet: WideString; var Answer: WideString): Boolean;
var
  Document, Root, Command, Reply: IXMLNode;  // -10, -14, -4, -28
  Failed, Handled, SaveLevels: Boolean;      // -5, -41, -89
  Confirm, UserName, ServerNumber: AnsiString;
  Login, Password, Encoded, ErrorText: AnsiString;
  Url, Path, Name, Value, CommandName, LevelId, FileName, Picture, Folder: AnsiString;
  Head, Tail, Body, Entry: WideString;
  Source, Response: TMemoryStream;
  Method: Byte;
  I: Integer;

  // 004B863C. Repeats the commands of the packet inside <error>. Raises an access violation, which it catches itself, when
  // the packet has not been read yet; then the movie gets no answer (B0029)
  procedure Error(Code: Integer; const Text: AnsiString);
  var
    Commands: WideString;
    I: Integer;
  begin
    Failed := True;
    Commands := WideFormat('<error result="%d">', [Code]);
    NetLog.Write(Text);
    Debug(Text, dkError, dsServer);
    try
      if Document = nil then
        raise EAccessViolation.Create('Access violation');
      Root := Document.ChildNodes[1];
      if Root.HasChildNodes then
        for I := 0 to Root.ChildNodes.Count - 1 do
          Commands := Commands + Root.ChildNodes[I].XML;
      Answer := Prolog + '<netcommands>' + Commands + '</error></netcommands>';
    except
      on E: Exception do
      begin
        Result := False;
        NetLog.Write('NetMgr Exception: ' + E.Message);
        Debug('NetMgr Exception: ' + E.Message, dkError, dsServer);
      end;
    end;
    if Confirm = '0' then
      Result := False;
  end;

  // 004B85B8
  function Attribute(const Name: AnsiString): AnsiString;
  begin
    Result := Command.Attributes[Name];
  end;

  // 004B89CC
  function FolderAttribute(const Name: AnsiString): AnsiString;
  begin
    Result := StringReplace(Attribute(Name), '/', '\', [rfReplaceAll]);
    if Result[Length(Result)] <> '\' then
      Result := Result + '\';
    if not DirectoryExists(AppPath + Result) then
      MakeFolders(AppPath, Result);
    if not DirectoryExists(AppPath + Result) then
      Error(6, Format('NetMgr ERROR: can''t create directory (%s="%s")', [Name, Attribute(Name)]));
  end;

  // 004B8B64. Up to six tries; under another name first, so that a file in use is not damaged
  function Download(const Url, Folder, FileName: AnsiString): Boolean;
  var
    Guid: AnsiString;
    Tries: Integer;
    Good: Boolean;
  begin
    Result := False;
    Tries := 0;
    Guid := NewGuid;
    NetLog.Write('NetMgr: Start download file: ' + Url);
    Debug('NetMgr: Start download file: ' + Url, dkNormal, dsServer);
    repeat
      Inc(Tries);
      Good := DownloadFile(Url, AppPath + Folder + Guid, 30000, NetLog, False);
    until Good or (Tries > 5);
    if not Good then
      Error(7, Format('NetMgr ERROR: Can''t download file (tnurl="%s")', [Url]))
    else if CopyFile(AppPath + Folder + Guid, AppPath + Folder + FileName, False) then
    begin
      Result := True;
      NetLog.Write('NetMgr: Downloaded success.');
      Debug('NetMgr: Downloaded success.', dkNormal, dsServer);
    end
    else
      Error(8, Format('NetMgr ERROR: File locked (Local path = "%s")', [Folder + FileName]));
    DeleteFileForSure(AppPath + Folder + Guid);
  end;

begin
  Result := True;
  Failed := False;
  Handled := False;
  SaveLevels := False;
  Source := nil;
  Response := nil;
  if not IsOnline then
  begin
    Error(1, 'NetMgr Error: Internet connection is not established.');
    Exit;
  end;
  try
    FHttp := TheWeb.NewHttp;
    Source := TMemoryStream.Create;
    Response := TMemoryStream.Create;
    Url := MainForm.Settings.Host;
    Method := hmPost;
    Body := Packet;
    Document := NewXMLDocument('1.0');
    Document := LoadXMLData(Packet);
    Root := Document.ChildNodes[1];
    Head := Prolog + OpenTag(Root, True, '', '');
    Tail := CloseTag(Root, True);
    for I := 0 to Root.AttributeNodes.Count - 1 do
    begin
      Name := Root.AttributeNodes[I].NodeName;
      Value := LowerCase(Trim(AnsiString(VarToStr(Root.Attributes[Name]))));
      Name := LowerCase(Name);
      if Name = 'h' then
        ServerNumber := Value
      else if Name = 'name' then  // the original also keeps installationid, userid and pass, and does not use them
        UserName := Value
      else if Name = 'confirm' then
        Confirm := Value;
    end;
    if ServerNumber = '1' then
      Url := MainForm.Settings.Host1;
    if (ServerNumber = '1') and Root.HasChildNodes then
    begin
      Command := Root.ChildNodes[0];  // the others are ignored
      CommandName := LowerCase(AnsiString(Command.NodeName));
      if CommandName = 'add_level' then
      begin
        Path := Format('/usergames/%s/%s', [Base64ForUrl(Attribute('gn')), Base64ForUrl(Attribute('n'))]);
        Method := hmGet;
        Body := '';
      end
      else if CommandName = 'save_level' then
      begin
        LevelId := Attribute('id');
        if LevelId = '' then
          LevelId := '0';
        Path := Format('/usergames/save?levelid=%s&userid=%s', [LevelId, Attribute('uid')]);
        Picture := '';
        FileName := AppPath + StringReplace(Attribute('tnurl'), '/', '\', [rfReplaceAll]);
        if not LoadBase64File(FileName, Picture) then
          Error(3, Format('Can''t convert file to Base64 (FilePath=%s)', [FileName]))
        else
        begin
          Method := hmPost;
          FHttp.ContentType := 'text/xml';
          Body := Prolog + OpenTag(Command, True, '', '');
          for I := 0 to Command.ChildNodes.Count - 1 do
            if Command.ChildNodes[I].NodeName = 'level_data' then
              Body := Body + CDataElement(Command.ChildNodes[I])
            else
              Body := Body + Command.ChildNodes[I].XML;
          Body := Body + '<tn>' + Picture + '</tn>' + CloseTag(Command, True);
        end;
      end
      else if CommandName = 'get_sh_levels' then
      begin
        Path := Format('/usergames/%s?userid=%s', [Base64ForUrl(Attribute('gn')), Attribute('uid')]);
        Folder := FolderAttribute('tnpath');
        if Attribute('save') <> '0' then
          SaveLevels := True;
        Method := hmGet;
        Body := '';
      end
      else if CommandName = 'get_top' then
      begin
        Path := Format('/usergames/%s/%s/%s', [Base64ForUrl(Attribute('gn')), Attribute('t'), Attribute('c')]);
        Method := hmGet;
        Body := '';
      end
      else if CommandName = 'search' then
      begin
        Path := Format('/usergames/%s/search/%s?word=%s&size=%s&page=%s', [Base64ForUrl(Attribute('gn')), Attribute('t'),
          Base64ForUrl(Attribute('w')), Attribute('ps'), Attribute('pn')]);
        Method := hmGet;
        Body := '';
      end
      else if CommandName = 'get_level' then
      begin
        Path := Format('/usergames/%s', [Attribute('id')]);
        Method := hmGet;
        Body := '';
      end
      else if CommandName = 'get_level_info' then
      begin
        Path := Format('/usergames/info?levelid=%s', [Attribute('id')]);
        Folder := FolderAttribute('tnpath');
        if Attribute('save') <> '0' then
          SaveLevels := True;
        Method := hmGet;
        Body := '';
      end
      else if CommandName = 'del_level' then
      begin
        Path := Format('/usergames/delete?levelid=%s', [Attribute('id')]);
        Method := hmGet;
        Body := '';
      end
      else if CommandName = 'end_level' then
      begin
        Path := Format('/usergames/%s/endlevel?userid=%s&rating=%s&endlevel=%s', [Attribute('id'), Attribute('uid'),
          Attribute('rat'), Attribute('end')]);
        Method := hmGet;
        Body := '';
      end
      else if CommandName = 'get_coins' then
      begin
        Path := Format('/usergames/getcoins?userid=%s', [Attribute('uid')]);
        Method := hmGet;
        Body := '';
      end
      else if CommandName = 'load_tn' then
      begin
        Folder := FolderAttribute('tnpath');
        if Download(Attribute('tnurl'), Folder, Attribute('n')) then
        begin
          Handled := True;
          Answer := StringReplace(Packet, '<load_tn ', '<load_tn r="0" ', [rfReplaceAll]);
        end;
      end
      else
        Error(4, 'NetMgr ERROR: Unrecognized netcommand: ' + CommandName);
      if Url = '' then
        Error(11, 'NetMgr ERROR: Invalid "config.rdf" file (not defined "host1" node)');
      if not Failed and not Handled then
      begin
        Login := UserName;
        Password := Path;  // not the player's
        UrlEncode(Path, Encoded);
        Url := Url + Encoded;
        FHttp.BasicAuthentication := True;
        FHttp.Username := Login;
        FHttp.Password := Password;
      end;
    end;
    if not Failed and not Handled then
    begin
      Encoded := Utf8Encode7(Body);
      if Encoded <> '' then
        Source.Write(Encoded[1], Length(Encoded));
      Source.Position := 0;
      Entry := WideString('Sending to HTTP server: URL="' + Url + '"; Login="' + Login + '"; Pass="' + Password +
        '"; Packet="') + Body + '"';
      NetLog.Write(Entry);
      Debug(Entry, dkSent, dsServer);
      TimeLimit.Enabled := True;
      ErrorText := '';
      try
        FHttp.DoRequest(Method, Url, Source, Response);
      except
        on E: Exception do
          ErrorText := E.Message;
      end;
      TimeLimit.Enabled := False;
      if FTimedOut then
        Error(9, 'NetMgr: HTTP request time out!')
      else if ErrorText <> '' then
        Error(2, 'NetMgr Exception: ' + ErrorText);
      if not Failed then
      begin
        Response.Position := 0;
        Answer := LoadLines(Response, IsUtf8(Response));
        NetLog.Write('Response packet from HTTP server''s: ' + Answer);
        Debug('NetMgr from HTTP: ' + Answer, dkFromServer, dsServer);
      end;
      if (ServerNumber = '1') and not Failed then
      begin
        if CommandName = 'get_level' then
        begin
          ReplaceFirst(Answer, '<level_data><![CDATA[', '<level_data>');
          ReplaceFirst(Answer, ']]></level_data>', '</level_data>');
        end;
        Reply := NewXMLDocument('1.0');
        Reply := LoadXMLData(Answer);
        Root := Reply.ChildNodes[1];
        if (CommandName = 'get_sh_levels') or (CommandName = 'get_level_info') then
        begin
          Answer := Head + OpenTag(Root, True, '', '');
          if LowerCase(AnsiString(Root.NodeName)) <> CommandName then
            Error(5, 'NetMgr ERROR: Incorrect response from HTTP server.')
          else if Root.Attributes['r'] = '0' then
            for I := 0 to Root.ChildNodes.Count - 1 do
              if SaveLevels and (LowerCase(AnsiString(Root.ChildNodes[I].NodeName)) = 'level') then
              begin
                FileName := Root.ChildNodes[I].Attributes['n'] + '.jpg';
                if not Download(Root.ChildNodes[I].Attributes['tnurl'], Folder, FileName) then
                  Break;
                Answer := Answer + OpenTag(Root.ChildNodes[I], False, 'tnurl',
                  StringReplace(Folder, '\', '/', [rfReplaceAll]) + FileName);
              end
              else
                Answer := Answer + Root.ChildNodes[I].XML;
          if not Failed then
            Answer := Answer + CloseTag(Root, True);
        end
        else
          Answer := Head + Root.XML;
        if not Failed then
          Answer := Answer + Tail;
      end;
    end;
  except
    on E: Exception do
      Error(2, 'NetMgr Exception: ' + E.Message);
  end;
  if Response <> nil then
    Response.Free;
  if Source <> nil then
    Source.Free;
  if FHttp <> nil then
    FHttp.Free;
  FHttp := nil;
end;

// 004BAFD0. As with the updates, nothing frees the thread (B0023)
procedure TNetManagerThread.Execute;
begin
  Run;
  Synchronize(Finish);
end;

// 004BB06C
procedure TNetManagerThread.Finish;
begin
  MainForm.FlashManager.NetThread := nil;
end;

// 004BAFEC
procedure TNetManagerThread.Debug(const Text: WideString; Kind, Source: Byte);
begin
  FLogText := Text;
  FLogKind := Kind;
  FLogSource := Source;
  Synchronize(DoDebug);
  FLogText := '';
end;

// 004BB05C
procedure TNetManagerThread.DoDebug;
begin
  DebugLog(FLogText, FLogKind, FLogSource);
end;

end.
