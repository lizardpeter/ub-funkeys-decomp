{ Stands in for the parts of Windows and Delphi's VCL around the game: windows, the screen, other programs and the Flash
  Player control. Not a reconstruction: whoever runs the program sets Desktop to a class that does the real work. }
unit Desktop;

{$MODE DELPHI}

interface

uses
  SysUtils, Classes;

type
  { A window or control: the properties of TForm and TControl that the game uses }
  TWindow = class(TObject)
  protected
    function GetPart(Part: Integer): Integer; virtual; abstract;
    procedure SetPart(Part, Value: Integer); virtual; abstract;
  public
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); virtual; abstract;
    property Visible: Integer index 0 read GetPart write SetPart;  // 0 or 1
    property Top: Integer index 1 read GetPart write SetPart;
    property Left: Integer index 2 read GetPart write SetPart;
    property Width: Integer index 3 read GetPart write SetPart;
    property Height: Integer index 4 read GetPart write SetPart;
    property ClientWidth: Integer index 5 read GetPart write SetPart;
    property ClientHeight: Integer index 6 read GetPart write SetPart;
    property OriginX: Integer index 7 read GetPart;  // where the client area starts on the screen
    property OriginY: Integer index 8 read GetPart;
  end;

  TFlashEvent = procedure(Sender: TObject; const Command, Args: WideString) of object;
  TFlashCallEvent = procedure(Sender: TObject; const Request: WideString) of object;

  { The Flash Player control (TShockwaveFlash) }
  TFlashPlayer = class(TWindow)
  public
    OnFSCommand: TFlashEvent;      // 0278
    OnFlashCall: TFlashCallEvent;  // 0280
    procedure SetVariable(const Name, Value: WideString); virtual; abstract;
    procedure LoadMovie(const FileName: WideString); virtual; abstract;  // the property Movie
    procedure Play; virtual; abstract;
    procedure BringToFront; virtual; abstract;
    function CallFunction(const Request: WideString): WideString; virtual; abstract;
  end;

  { The window for web pages. TIEWindow in unit uIEWindow, which is not reconstructed }
  TPageWindow = class(TObject)
  public
    procedure Open(const Id, Url: AnsiString); virtual; abstract;  // returns when the window is closed
    function Active: Boolean; virtual; abstract;
  end;

  TDesktop = class(TObject)
  public
    procedure ShowMessage(const Text: AnsiString); virtual; abstract;
    procedure Terminate; virtual; abstract;
    procedure Update; virtual; abstract;  // Application.ProcessMessages
    function ExeName: AnsiString; virtual; abstract;
    function Parameter: AnsiString; virtual; abstract;  // ParamStr(1)
    function Now: TDateTime; virtual; abstract;
    { As GetVersionEx gives them; Service is the text for the service pack }
    function OsVersion(out Family, Major, Minor: Integer; out Service: AnsiString): Boolean; virtual; abstract;
    function ExeVersion(out A, B, C, D: Integer): Boolean; virtual; abstract;
    function HasFlashPlayer: Boolean; virtual; abstract;
    function NewGuid: AnsiString; virtual; abstract;
    { Other programs and their windows }
    function StartProgram(const CommandLine: AnsiString): Boolean; virtual; abstract;
    procedure Open(const Name, Folder: AnsiString); virtual; abstract;
    function ShowWindow(const ClassName, WindowName: AnsiString): Boolean; virtual; abstract;  // to the front; False: none
    function QuitWindow(const ClassName, WindowName: AnsiString): Boolean; virtual; abstract;
    { The screen }
    function ScreenWidth: Integer; virtual; abstract;
    function ScreenHeight: Integer; virtual; abstract;
    function AllScreensWidth: Integer; virtual; abstract;
    function AllScreensHeight: Integer; virtual; abstract;
    function ColorBits: Integer; virtual; abstract;
    procedure SetDisplayMode(Width, Height, Bits: Integer); virtual; abstract;
    { New windows }
    function NewWindow: TWindow; virtual; abstract;
    function NewFlashPlayer(Parent: TWindow): TFlashPlayer; virtual; abstract;
    function NewPageWindow: TPageWindow; virtual; abstract;
    procedure KeepOnTop(Window: TWindow; Left, Top: Integer); virtual; abstract;
  end;

var
  { "The" in front, because a unit and a variable cannot have the same name }
  TheDesktop: TDesktop;

implementation

end.
