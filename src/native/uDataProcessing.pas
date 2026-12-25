{ Commands from the movie. The class, unit and published method names are original: the name of a method is the name of the
  command. Not reconstructed yet: the commands for updates, windows and ActionScript 3 games. }
unit uDataProcessing;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  SysUtils, XmlNodes, WinFiles, uCommandParser, uConstances, uCrypt, uLogger, uUtils;

type
  TDataProcessing = class(TCommandParser)
  private
    FCrypt: TCrypt;  // 0008
    function DataFile(const Name, Section: WideString): WideString;
  public
    constructor Create;
    destructor Destroy; override;
  published
    procedure load(const Command, Answer: IXMLNode);
    procedure save(const Command, Answer: IXMLNode);
    procedure del_file(const Command, Answer: IXMLNode);
    procedure rename_file(const Command, Answer: IXMLNode);
    procedure createuser(const Command, Answer: IXMLNode);
  end;

procedure MakeFolders(Base: AnsiString; const Path: AnsiString);

implementation

// 004C1C30, in uRadicaManager. Creates every folder of Path that ends with a backslash
procedure MakeFolders(Base: AnsiString; const Path: AnsiString);
var
  I: Integer;
  Folder: WideString;
begin
  if Base[Length(Base)] <> '\' then
    Base := Base + '\';
  for I := 1 to Length(Path) do
    if Path[I] = '\' then
    begin
      Folder := Base + Copy(Path, 1, I - 1);
      if not DirectoryExists(Folder) then
        CreateDir(Folder);
    end;
end;

// 004C2794, without the timer for the queue of updates
constructor TDataProcessing.Create;
begin
  inherited Create;
  FCrypt := TCrypt.Create;
end;

// 004C2818
destructor TDataProcessing.Destroy;
begin
  FCrypt.Free;
  inherited Destroy;
end;

// 004C3FC4
function TDataProcessing.DataFile(const Name, Section: WideString): WideString;
begin
  Result := WideString(AppPath + 'data' + '\') + Name;
  if Section <> '' then
    Result := Result + '\' + Section;
end;

// 004C2E7C. The logged text no longer holds the data: Add has moved it to the answer
procedure TDataProcessing.load(const Command, Answer: IXMLNode);
var
  Reply, Document: IXMLNode;
  FileName, Text: WideString;
begin
  Reply := Answer.AddChild('load');
  FileName := DataFile(Command.Attributes['name'], Command.Attributes['section'] + '.rdf');
  if FCrypt.LoadFromFile(FileName, Text) then
    try
      Document := NewXMLDocument('1.0');
      Document := LoadXMLData(Text);
      Reply.ChildNodes.Add(Document.ChildNodes.First);
      SetResult('0', '', Reply, Command);
      FlashLog.Write('File loaded successfuly.(load)');
      FlashLog.Write(Document.XML);
    except
      on E: Exception do
      begin
        FlashLog.Write('Exception(loadfromfile): ' + E.Message);
        SetResult('1', 'Error occured on file loading.', Reply, Command);
      end;
    end
  else
  begin
    FlashLog.Write('Error occured on file loading.(loadfromfile)');
    SetResult('1', '', Reply, Command);
  end;
end;

// 004C3280. The original also works out the name of an .xml file and does nothing with it
procedure TDataProcessing.save(const Command, Answer: IXMLNode);
var
  Reply: IXMLNode;
  Folder: AnsiString;
begin
  Reply := Answer.AddChild('save');
  if Command.ChildNodes.First = nil then
  begin
    SetResult('1', '', Reply, Command);
    Exit;
  end;
  Folder := 'data\' + Command.Attributes['name'];
  if Folder[Length(Folder)] <> '\' then
    Folder := Folder + '\';
  Folder := StringReplace(Folder, '/', '\', [rfReplaceAll]);
  MakeFolders(AppPath, Folder);
  if FCrypt.SaveToFile(DataFile(Command.Attributes['name'], Command.Attributes['section'] + '.rdf'),
    Command.ChildNodes.First.XML) then
  begin
    SetResult('0', '', Reply, Command);
    FlashLog.Write('File saved successfuly. (savetofile)');
  end
  else
  begin
    SetResult('1', '', Reply, Command);
    FlashLog.Write('Error occured on file saving. (savetofile)');
  end;
end;

// 004C372C
procedure TDataProcessing.del_file(const Command, Answer: IXMLNode);
var
  Reply: IXMLNode;
  FileName: AnsiString;
  Error: WideString;
begin
  Reply := Answer.AddChild('del_file');
  FileName := AppPath + '\' + Command.Attributes['path'];
  FileName := StringReplace(FileName, '/', '\', [rfReplaceAll]);
  if DeleteFileForSure(FileName) then
    SetResult('0', '', Reply, Command)
  else
  begin
    Error := Format('Error occured deleting file (%s)', [FileName]);
    SetResult('1', Error, Reply, Command);
    FlashLog.Write(Error);
  end;
end;

// 004C394C. The error text is the one for deleting (B0013)
procedure TDataProcessing.rename_file(const Command, Answer: IXMLNode);
var
  Reply: IXMLNode;
  FileName, NewName: AnsiString;
  Error: WideString;
begin
  Reply := Answer.AddChild('rename_file');
  FileName := AppPath + '\' + Command.Attributes['url'];
  FileName := StringReplace(FileName, '/', '\', [rfReplaceAll]);
  NewName := Command.Attributes['name'];
  if RenameFile(FileName, ExtractFilePath(FileName) + NewName) then
    SetResult('0', '', Reply, Command)
  else
  begin
    Error := Format('Error occured deleting file (%s)', [FileName]);
    SetResult('1', Error, Reply, Command);
    FlashLog.Write(Error);
    FlashLog.Write(Format('RenameFile() error. OldPath=%s; NewName=%s', [FileName, NewName]));
  end;
end;

// 004C3C50
procedure TDataProcessing.createuser(const Command, Answer: IXMLNode);
var
  Reply: IXMLNode;
  Folder: WideString;
begin
  Reply := Answer.AddChild('createuser');
  Folder := DataFile(Command.Attributes['name'], '');
  if DirectoryExists(Folder) then
  begin
    SetResult('1', 'Sorry, someone has already taken that name', Reply, Command);
    FlashLog.Write('Sorry, someone has already taken that name(createuser)');
  end
  else if CreateDir(Folder) then
  begin
    SetResult('0', '', Reply, Command);
    FlashLog.Write('User folder created successfuly.(createuser)');
  end
  else
  begin
    SetResult('1', 'Error occured creating user', Reply, Command);
    FlashLog.Write('Error occured creating user(createuser)');
  end;
end;

end.
