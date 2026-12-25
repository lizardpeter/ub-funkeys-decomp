{ Stands in for the functions of Windows for downloads (WinInet). Not a reconstruction: whoever runs the program sets
  TheWeb to a class that does the real work. }
unit Web;

{$MODE DELPHI}

interface

uses
  Classes;

type
  { Indy's TIdHTTP, as far as the game uses it. The first four belong to its Request }
  TIdHTTP = class(TObject)
  public
    ContentType, Username, Password: AnsiString;
    BasicAuthentication: Boolean;
    { Method: 1 is GET, 2 is POST }
    procedure DoRequest(Method: Byte; const Url: AnsiString; Source, Response: TStream); virtual; abstract;
  end;

  TWeb = class(TObject)
  public
    function Online: Boolean; virtual; abstract;                                     // InternetGetConnectedState
    function Start(const Agent: AnsiString; Timeout: Integer): Boolean; virtual; abstract;  // InternetOpen
    function Open(const Url: AnsiString): Boolean; virtual; abstract;                // InternetOpenUrl
    function Status: AnsiString; virtual; abstract;                                  // HttpQueryInfo; '' is an error
    function Read(var Buffer; Size: Integer; var Done: Integer): Boolean; virtual; abstract;
    procedure Close; virtual; abstract;                                              // both handles
    function NewHttp: TIdHTTP; virtual; abstract;
  end;

var
  TheWeb: TWeb;

implementation

end.
