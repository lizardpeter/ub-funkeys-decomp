{ Stands in for the functions of Windows for downloads (WinInet). Not a reconstruction: whoever runs the program sets
  TheWeb to a class that does the real work. }
unit Web;

{$MODE DELPHI}

interface

type
  TWeb = class(TObject)
  public
    function Online: Boolean; virtual; abstract;                                     // InternetGetConnectedState
    function Start(const Agent: AnsiString; Timeout: Integer): Boolean; virtual; abstract;  // InternetOpen
    function Open(const Url: AnsiString): Boolean; virtual; abstract;                // InternetOpenUrl
    function Status: AnsiString; virtual; abstract;                                  // HttpQueryInfo; '' is an error
    function Read(var Buffer; Size: Integer; var Done: Integer): Boolean; virtual; abstract;
    procedure Close; virtual; abstract;                                              // both handles
  end;

var
  TheWeb: TWeb;

implementation

end.
