{ The small window with an animation while an update is installed. The unit and class names are original. }
unit uPlacesWindow;

{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}

interface

uses
  Desktop, uConstances;

type
  TPlacesWND = class(TObject)
  private
    FForm: TWindow;        // 0004
    FFlash: TFlashPlayer;  // 0008
  public
    constructor Create;
    destructor Destroy; override;
    procedure KeepOnTop;
  end;

implementation

const
  Movie = 'misc\update_screen.swf';

// 004C0F40, without the border style and the white color
constructor TPlacesWND.Create;
begin
  inherited Create;
  FForm := nil;
  FForm := TheDesktop.NewWindow;
  FForm.ClientWidth := 544;
  FForm.ClientHeight := 349;
  FForm.Visible := 1;
  KeepOnTop;
  FFlash := nil;
  FFlash := TheDesktop.NewFlashPlayer(FForm);
  FFlash.Visible := 1;
  FFlash.Top := 0;
  FFlash.Left := 0;
  FFlash.Width := 544;
  FFlash.Height := 349;
  FFlash.LoadMovie(AppPath + Movie);
  FFlash.Play;
end;

// 004C10E8
destructor TPlacesWND.Destroy;
begin
  if FFlash <> nil then
    FFlash.Free;
  if FForm <> nil then
    FForm.Free;
  inherited Destroy;
end;

// 004C1128: in the middle of the screen, above all windows
procedure TPlacesWND.KeepOnTop;
begin
  TheDesktop.KeepOnTop(FForm, (TheDesktop.ScreenWidth - FForm.Width) div 2, (TheDesktop.ScreenHeight - FForm.Height) div 2);
  TheDesktop.Update;
end;

end.
