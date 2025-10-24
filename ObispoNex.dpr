program ObispoNex;

uses
  Vcl.Forms,
  ObispoForm in 'ObispoForm.pas' {Obispo},
  ObispoVector in 'ObispoVector.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TObispo, Obispo);
  Application.Run;
end.
