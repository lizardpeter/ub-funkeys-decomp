{ Stands in for Delphi 7's XMLDoc and XMLIntf units and Microsoft's XML parser below them, as far as the game uses them:
  same names, same meaning. Not a reconstruction: the original is a part of Delphi and Windows. The tests give the
  original program the same behaviour (tests/native/fakexml.py).

  As in the original, the <?xml?> line is a child node of the document, so the root element of a text that has one is
  ChildNodes[1]. Text that is only blank space is dropped. }
unit XmlNodes;

{$MODE DELPHI}

interface

uses
  SysUtils, Classes, Variants, WinFiles;

type
  EXmlError = class(Exception);
  TXmlKind = (xkDocument, xkElement, xkAttribute, xkText, xkCData, xkOther);

  IXMLNode = interface;

  IXMLNodeList = interface
    function GetCount: Integer;
    function GetNode(const IndexOrName: OleVariant): IXMLNode;
    function Get(Index: Integer): IXMLNode;
    function Add(const Node: IXMLNode): Integer;
    function FindNode(const Name: WideString): IXMLNode;
    function First: IXMLNode;
    property Count: Integer read GetCount;
    property Nodes[const IndexOrName: OleVariant]: IXMLNode read GetNode; default;
  end;

  IXMLNode = interface
    ['{395950C0-7E5D-11D4-83DA-00C04F60B2DD}']
    function GetAttribute(const Name: WideString): OleVariant;
    procedure SetAttribute(const Name: WideString; const Value: OleVariant);
    function GetAttributeNodes: IXMLNodeList;
    function GetChildNodes: IXMLNodeList;
    function GetHasChildNodes: Boolean;
    function GetIsTextElement: Boolean;
    function GetNodeName: WideString;
    function GetNodeValue: OleVariant;
    function GetText: WideString;
    function GetXML: WideString;
    function AddChild(const Name: WideString): IXMLNode;
    function HasAttribute(const Name: WideString): Boolean;
    function Implementor: TObject;
    function GetDocumentElement: IXMLNode;
    procedure LoadFromFile(const FileName: AnsiString);
    property DocumentElement: IXMLNode read GetDocumentElement;
    property Attributes[const Name: WideString]: OleVariant read GetAttribute write SetAttribute;
    property AttributeNodes: IXMLNodeList read GetAttributeNodes;
    property ChildNodes: IXMLNodeList read GetChildNodes;
    property HasChildNodes: Boolean read GetHasChildNodes;
    property IsTextElement: Boolean read GetIsTextElement;
    property NodeName: WideString read GetNodeName;
    property NodeValue: OleVariant read GetNodeValue;
    property Text: WideString read GetText;
    property XML: WideString read GetXML;
  end;

  { A document is its own root node here }
  IXMLDocument = IXMLNode;

function LoadXMLData(const Text: WideString): IXMLDocument;
function NewXMLDocument(const Version: WideString): IXMLDocument;
function FormatXMLData(const Text: WideString): WideString;

implementation

type
  TNode = class;

  TNodeArray = array of IXMLNode;

  TNodeList = class(TInterfacedObject, IXMLNodeList)
  private
    FOwner: IXMLNode;
    FAttributes: Boolean;
    function Items: TNodeArray;
  public
    constructor Create(Owner: TNode; Attributes: Boolean);
    function GetCount: Integer;
    function GetNode(const IndexOrName: OleVariant): IXMLNode;
    function Get(Index: Integer): IXMLNode;
    function Add(const Node: IXMLNode): Integer;
    function FindNode(const Name: WideString): IXMLNode;
    function First: IXMLNode;
  end;

  TNode = class(TInterfacedObject, IXMLNode)
  private
    FKind: TXmlKind;
    FName, FValue: WideString;
    FParent: TNode;  // not counted: a parent owns its children
    FAttributes, FChildren: TNodeArray;
    function Inner: WideString;
  public
    constructor Create(Kind: TXmlKind; const Name, Value: WideString);
    destructor Destroy; override;
    procedure Append(Node: TNode);
    function GetAttribute(const Name: WideString): OleVariant;
    procedure SetAttribute(const Name: WideString; const Value: OleVariant);
    function GetAttributeNodes: IXMLNodeList;
    function GetChildNodes: IXMLNodeList;
    function GetHasChildNodes: Boolean;
    function GetIsTextElement: Boolean;
    function GetNodeName: WideString;
    function GetNodeValue: OleVariant;
    function GetText: WideString;
    function GetXML: WideString;
    function AddChild(const Name: WideString): IXMLNode;
    function HasAttribute(const Name: WideString): Boolean;
    function Implementor: TObject;
    function GetDocumentElement: IXMLNode;
    procedure LoadFromFile(const FileName: AnsiString);
  end;

function NodeOf(const N: IXMLNode): TNode;
begin
  Result := N.Implementor as TNode;
end;

{ TNodeList }

constructor TNodeList.Create(Owner: TNode; Attributes: Boolean);
begin
  inherited Create;
  FOwner := Owner;
  FAttributes := Attributes;
end;

function TNodeList.Items: TNodeArray;
begin
  if FAttributes then
    Result := NodeOf(FOwner).FAttributes
  else
    Result := NodeOf(FOwner).FChildren;
end;

function TNodeList.GetCount: Integer;
begin
  Result := Length(Items);
end;

function TNodeList.GetNode(const IndexOrName: OleVariant): IXMLNode;
begin
  if VarIsOrdinal(IndexOrName) then
    Result := Get(IndexOrName)
  else
  begin
    Result := FindNode(IndexOrName);
    if Result = nil then
      raise EXmlError.Create('Node not found');
  end;
end;

function TNodeList.Get(Index: Integer): IXMLNode;
begin
  if (Index < 0) or (Index >= Length(Items)) then
    raise EListError.CreateFmt('List index out of bounds (%d)', [Index]);
  Result := Items[Index];
end;

function TNodeList.Add(const Node: IXMLNode): Integer;
begin
  NodeOf(FOwner).Append(NodeOf(Node));
  Result := GetCount - 1;
end;

function TNodeList.FindNode(const Name: WideString): IXMLNode;
var
  I: Integer;
begin
  for I := 0 to GetCount - 1 do
    if Items[I].NodeName = Name then
      Exit(Items[I]);
  Result := nil;
end;

function TNodeList.First: IXMLNode;
begin
  if GetCount > 0 then
    Result := Items[0]
  else
    Result := nil;
end;

{ TNode }

constructor TNode.Create(Kind: TXmlKind; const Name, Value: WideString);
begin
  inherited Create;
  FKind := Kind;
  FName := Name;
  FValue := Value;
end;

destructor TNode.Destroy;
var
  I: Integer;
begin
  for I := 0 to High(FChildren) do
    NodeOf(FChildren[I]).FParent := nil;
  inherited Destroy;
end;

procedure TNode.Append(Node: TNode);
var
  Keep: IXMLNode;
  I, J: Integer;
begin
  Keep := Node;
  if Node.FParent <> nil then
    with Node.FParent do
      for I := 0 to High(FChildren) do
        if NodeOf(FChildren[I]) = Node then
        begin
          for J := I to High(FChildren) - 1 do
            FChildren[J] := FChildren[J + 1];
          SetLength(FChildren, High(FChildren));
          Break;
        end;
  Node.FParent := Self;
  SetLength(FChildren, Length(FChildren) + 1);
  FChildren[High(FChildren)] := Keep;
end;

function TNode.HasAttribute(const Name: WideString): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to High(FAttributes) do
    if FAttributes[I].NodeName = Name then
      Result := True;
end;

function TNode.GetAttribute(const Name: WideString): OleVariant;
var
  I: Integer;
begin
  for I := 0 to High(FAttributes) do
    if FAttributes[I].NodeName = Name then
      Exit(NodeOf(FAttributes[I]).FValue);
  Result := Null;
end;

procedure TNode.SetAttribute(const Name: WideString; const Value: OleVariant);
var
  I: Integer;
begin
  for I := 0 to High(FAttributes) do
    if FAttributes[I].NodeName = Name then
    begin
      NodeOf(FAttributes[I]).FValue := Value;
      Exit;
    end;
  SetLength(FAttributes, Length(FAttributes) + 1);
  FAttributes[High(FAttributes)] := TNode.Create(xkAttribute, Name, Value);
end;

function TNode.GetAttributeNodes: IXMLNodeList;
begin
  Result := TNodeList.Create(Self, True);
end;

function TNode.GetChildNodes: IXMLNodeList;
begin
  Result := TNodeList.Create(Self, False);
end;

function TNode.GetHasChildNodes: Boolean;
begin
  Result := FChildren <> nil;
end;

function TNode.GetIsTextElement: Boolean;
begin
  Result := (FKind = xkElement) and (Length(FChildren) = 1) and (NodeOf(FChildren[0]).FKind in [xkText, xkCData]);
end;

function TNode.GetNodeName: WideString;
begin
  Result := FName;
end;

function TNode.GetNodeValue: OleVariant;
begin
  if GetIsTextElement then
    Result := NodeOf(FChildren[0]).FValue
  else if FKind in [xkDocument, xkElement] then
    Result := Null
  else
    Result := FValue;
end;

function TNode.Inner: WideString;
var
  I: Integer;
begin
  Result := '';
  if FChildren = nil then
    Result := FValue
  else
    for I := 0 to High(FChildren) do
      if NodeOf(FChildren[I]).FKind <> xkOther then
        Result := Result + NodeOf(FChildren[I]).Inner;
end;

function TNode.GetText: WideString;
begin
  if (FKind = xkElement) and (FChildren <> nil) and not GetIsTextElement then
    raise EXmlError.CreateFmt('Element "%s" does not contain a single text node', [AnsiString(FName)]);
  Result := Inner;
end;

function Escape(const S: WideString; Quotes: Boolean): WideString;
var
  I: Integer;
begin
  Result := '';
  for I := 1 to Length(S) do
    case S[I] of
      '&': Result := Result + '&amp;';
      '<': Result := Result + '&lt;';
      '>': Result := Result + '&gt;';
      '"': if Quotes then Result := Result + '&quot;' else Result := Result + '"';
    else
      Result := Result + S[I];
    end;
end;

function TNode.GetXML: WideString;
var
  I: Integer;
begin
  Result := '';
  case FKind of
    xkDocument:
      for I := 0 to High(FChildren) do
        Result := Result + FChildren[I].XML + #13#10;
    xkElement:
      begin
        Result := '<' + FName;
        for I := 0 to High(FAttributes) do
          Result := Result + ' ' + FAttributes[I].XML;
        if FChildren = nil then
          Exit(Result + '/>');
        Result := Result + '>';
        for I := 0 to High(FChildren) do
          Result := Result + FChildren[I].XML;
        Result := Result + '</' + FName + '>';
      end;
    xkAttribute: Result := FName + '="' + Escape(FValue, True) + '"';
    xkText: Result := Escape(FValue, False);
    xkCData: Result := '<![CDATA[' + FValue + ']]>';
    xkOther: Result := FValue;
  end;
end;

function TNode.AddChild(const Name: WideString): IXMLNode;
var
  Node: TNode;
begin
  Node := TNode.Create(xkElement, Name, '');
  Result := Node;
  Append(Node);
end;

function TNode.Implementor: TObject;
begin
  Result := Self;
end;

{ Reading }

function NewXMLDocument(const Version: WideString): IXMLDocument;
var
  Document: TNode;
begin
  Document := TNode.Create(xkDocument, '#document', '');
  Result := Document;
  if Version <> '' then
    Document.Append(TNode.Create(xkOther, 'xml', '<?xml version="' + Version + '"?>'));
end;

function LoadXMLData(const Text: WideString): IXMLDocument;
var
  P: Integer;
  Document, Node, Child: TNode;
  Name, S: WideString;

  procedure Fail;
  begin
    raise EXmlError.CreateFmt('XML error at character %d', [P]);
  end;

  function At(const S: WideString): Boolean;
  begin
    Result := Copy(Text, P, Length(S)) = S;
  end;

  function Until_(const Stop: WideString): WideString;
  var
    N: Integer;
  begin
    N := Pos(Stop, Copy(Text, P, MaxInt));
    if N = 0 then
      Fail;
    Result := Copy(Text, P, N - 1);
    P := P + N - 1 + Length(Stop);
  end;

  procedure Blank;
  begin
    while (P <= Length(Text)) and (Text[P] <= ' ') do
      Inc(P);
  end;

  function ReadName: WideString;
  var
    From: Integer;
  begin
    From := P;
    while (P <= Length(Text)) and ((Text[P] > #127) or (AnsiChar(Text[P]) in ['A'..'Z', 'a'..'z', '_', ':']) or
      (P > From) and (AnsiChar(Text[P]) in ['0'..'9', '-', '.'])) do
      Inc(P);
    if P = From then
      Fail;
    Result := Copy(Text, From, P - From);
  end;

  function Unescape(const S: WideString; Attribute: Boolean): WideString;
  var
    I, N, Code: Integer;
    Entity: WideString;
  begin
    Result := '';
    I := 1;
    while I <= Length(S) do
    begin
      if S[I] = '<' then
        Fail;
      if S[I] <> '&' then
      begin
        if (S[I] = #13) and (I < Length(S)) and (S[I + 1] = #10) then
          Inc(I);
        if S[I] = #13 then
          Entity := #10
        else
          Entity := S[I];
        if Attribute and (Entity[1] < ' ') then
          Entity := ' ';
        Result := Result + Entity;
        Inc(I);
        Continue;
      end;
      N := Pos(WideString(';'), Copy(S, I, MaxInt));
      if N = 0 then
        Fail;
      Entity := Copy(S, I + 1, N - 2);
      if Entity = 'amp' then Result := Result + '&'
      else if Entity = 'lt' then Result := Result + '<'
      else if Entity = 'gt' then Result := Result + '>'
      else if Entity = 'quot' then Result := Result + '"'
      else if Entity = 'apos' then Result := Result + ''''
      else if (Copy(Entity, 1, 1) = '#') then
      begin
        Entity := Copy(Entity, 2, MaxInt);
        if Copy(Entity, 1, 1) = 'x' then
          Entity[1] := '$';
        Code := StrToIntDef(Entity, -1);
        if Code <= 0 then
          Fail;
        if Code > $FFFF then
          Result := Result + WideChar($D800 + (Code - $10000) shr 10) + WideChar($DC00 + (Code - $10000) and $3FF)
        else
          Result := Result + WideChar(Code);
      end
      else
        Fail;
      Inc(I, N);
    end;
  end;

  procedure Attributes;
  var
    Name, Quote: WideString;
  begin
    while True do
    begin
      Blank;
      if At('>') or At('/>') then
        Exit;
      Name := ReadName;
      Blank;
      if not At('=') then
        Fail;
      Inc(P);
      Blank;
      Quote := Copy(Text, P, 1);
      if (Quote <> '"') and (Quote <> '''') or Node.HasAttribute(Name) then
        Fail;
      Inc(P);
      Node.SetAttribute(Name, Unescape(Until_(Quote), True));
      if not (At(' ') or At('>') or At('/>') or At(#9) or At(#10) or At(#13)) then
        Fail;
    end;
  end;

var
  Roots: Integer;
begin
  Document := TNode.Create(xkDocument, '#document', '');
  Result := Document;
  Node := Document;
  Roots := 0;
  P := 1;
  while P <= Length(Text) do
    if At('<!--') then
    begin
      P := P + 4;
      Node.Append(TNode.Create(xkOther, '#comment', '<!--' + Until_('-->') + '-->'));
    end
    else if At('<![CDATA[') then
    begin
      if Node = Document then
        Fail;
      P := P + 9;
      Node.Append(TNode.Create(xkCData, '#cdata-section', Until_(']]>')));
    end
    else if At('<?') then
    begin
      P := P + 2;
      S := Until_('?>');
      Node.Append(TNode.Create(xkOther, Copy(S, 1, Pos(WideString(' '), S + ' ') - 1), '<?' + S + '?>'));
    end
    else if At('</') then
    begin
      P := P + 2;
      Name := ReadName;
      Blank;
      if not At('>') or (Node = Document) or (Node.FName <> Name) then
        Fail;
      Inc(P);
      Node := Node.FParent;
    end
    else if At('<') then
    begin
      Inc(P);
      if Node = Document then
        Inc(Roots);
      if Roots > 1 then
        Fail;
      Child := TNode.Create(xkElement, ReadName, '');
      Node.Append(Child);
      Node := Child;
      Attributes;
      if At('/>') then
      begin
        Node := Node.FParent;
        Inc(P);
      end;
      Inc(P);
    end
    else
    begin
      if Pos(WideString('<'), Copy(Text, P, MaxInt)) > 0 then
      begin
        S := Until_('<');
        Dec(P);
      end
      else
      begin
        S := Copy(Text, P, MaxInt);
        P := Length(Text) + 1;
      end;
      if Trim(S) = '' then
        Continue;
      if Node = Document then
        Fail;
      Node.Append(TNode.Create(xkText, '#text', Unescape(S, False)));
    end;
  if (Node <> Document) or (Roots = 0) then
    Fail;
end;

function TNode.GetDocumentElement: IXMLNode;
var
  I: Integer;
begin
  for I := 0 to High(FChildren) do
    if NodeOf(FChildren[I]).FKind = xkElement then
      Exit(FChildren[I]);
  Result := nil;
end;

{ Replaces what the document holds. Files without a byte order mark or with the one of UTF-8 are UTF-8; others do not occur }
procedure TNode.LoadFromFile(const FileName: AnsiString);
var
  Data: TFileStream;
  Raw: AnsiString;
  New: IXMLDocument;
  Nodes: TNodeArray;
  I: Integer;
begin
  Data := TFileStream.Create(LocalPath(FileName), fmOpenRead);
  try
    SetLength(Raw, Data.Size);
    if Raw <> '' then
      Data.Read(Raw[1], Length(Raw));
  finally
    Data.Free;
  end;
  if Copy(Raw, 1, 3) = #$EF#$BB#$BF then
    Delete(Raw, 1, 3);
  New := LoadXMLData(UTF8Decode(Raw));
  FChildren := nil;
  Nodes := NodeOf(New).FChildren;
  for I := 0 to High(Nodes) do
    Append(NodeOf(Nodes[I]));
end;

{ The original also puts every element on a line of its own }
function FormatXMLData(const Text: WideString): WideString;
begin
  Result := LoadXMLData(Text).XML;
end;

end.
