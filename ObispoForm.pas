unit ObispoForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, ObispoVector, Vcl.StdCtrls,
  Vcl.Grids;

type
  TObispo = class(TForm)
    MainMenu1: TMainMenu;
    Procedimientos1: TMenuItem;
    Procedimientos2: TMenuItem;
    CargarVector1: TMenuItem;
    DescargarVector1: TMenuItem;
    StringGrid1: TStringGrid;
    ScrollBar1: TScrollBar;
    OrdenamientoPorIntercambio1: TMenuItem;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label1: TLabel;
    BsquedaSecuencial1: TMenuItem;
    BsquedaBinaria1: TMenuItem;
    Promedio1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure ScrollBar1Change(Sender: TObject);
    procedure CargarVector1Click(Sender: TObject);
    procedure DescargarVector1Click(Sender: TObject);
    procedure OrdenamientoPorIntercambio1Click(Sender: TObject);
    procedure BsquedaSecuencial1Click(Sender: TObject);
    procedure BsquedaBinaria1Click(Sender: TObject);
    procedure Promedio1Click(Sender: TObject);

    Private
      X: Vector;
  end;

var
  Obispo: TObispo;

implementation

{$R *.dfm}

{Constructor}


procedure TObispo.FormCreate(Sender: TObject);
begin
  X:= Vector.Create;
end;

{Procedures Vector}



procedure TObispo.CargarVector1Click(Sender: TObject);
Var
  i: Word;
begin
  X.setDimension(StringGrid1.ColCount);
  i:= 0;
  while i < X.getDimension do
  begin
    X.modifyElement(i, StrToFloat(StringGrid1.Cells[i, 0]));
    i:= i + 1;
  end;
end;

procedure TObispo.OrdenamientoPorIntercambio1Click(Sender: TObject);
begin
  X.exchangeSort;
end;



{Functions Vector}

procedure TObispo.DescargarVector1Click(Sender: TObject);
Var
  i: Word;
  s: String;
begin
  i:= 0;
  s:= '';
  while i < X.getDimension do
  begin
    if i < X.getDimension - 1 then
      s:= s + FloatToStr(X.getElement(i)) + ' | ';
    if i = X.getDimension - 1 then
      s:= s + FloatToStr(X.getElement(i));
    i:= i + 1;
  end;
  Label4.Caption:= s;
end;

procedure TObispo.BsquedaSecuencial1Click(Sender: TObject);
begin
  if X.sequentialSearch(StrToFloat(Edit1.Text)) = 99 then
    Label4.Caption:= FloatToStr(-1)
  else
    Label4.Caption:= IntToStr(X.sequentialSearch(StrToFloat(Edit1.Text)) + 1);
end;

procedure TObispo.BsquedaBinaria1Click(Sender: TObject);
begin
  if X.binarySearch(StrToFloat(Edit1.Text)) = 99 then
    Label4.Caption:= FloatToStr(-1)
  else
    Label4.Caption:= IntToStr(X.binarySearch(StrToFloat(Edit1.Text)) + 1);
end;

procedure TObispo.Promedio1Click(Sender: TObject);
begin
  Label4.Caption:= FloatToStr(X.Average);
end;

{Formulario}

procedure TObispo.ScrollBar1Change(Sender: TObject);
begin
  StringGrid1.ColCount:= ScrollBar1.Position;
end;

end.
