program OptiLibre;

{$mode objfpc}{$H+}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  Interfaces, Forms, SysUtils, main;

{$IFDEF UNIX}
const
  {$IFDEF DARWIN}
  LC_NUMERIC = 4;
  {$ELSE}
  LC_NUMERIC = 1;
  {$ENDIF}

function c_setlocale(Category: LongInt; Locale: PChar): PChar; cdecl;
  external 'c' name 'setlocale';
{$ENDIF}

{$R *.res}

begin
  RequireDerivedFormResource := True;
  Application.Initialize;
  {$IFDEF DARWIN}
  // Use the app bundle's .icns (macOS style, white rounded background) for
  // the Dock and dialogs instead of the transparent .ico embedded in the
  // executable resources.
  Application.Icon.Clear;
  {$ENDIF}
  {$IFDEF UNIX}
  // lp_solve parses model numbers using the C decimal separator.
  if c_setlocale(LC_NUMERIC, 'C') = nil then
    raise Exception.Create('Could not set C numeric locale for lp_solve.');
  {$ENDIF}
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
