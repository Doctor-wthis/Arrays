
unit ObispoVector;

interface

Uses SysUtils;

Type
  Vector = Class
    Private
      Dimension: Word;
      Elements: Array[0..1024] of Real;
    Public
      Constructor Create;

      Procedure addElement(e: Real);
      Procedure setDimension(n: Word);
      Procedure deleteElement(pos: Word);
      Procedure insertElement(pos: Word; e: Real);
      Procedure modifyElement(pos: Word; e: Real);
      Procedure exChange(i, j: Word);
      Procedure exchangeSort;

      Function getElement(pos: Word): Real;
      Function getDimension: Word;
      Function sequentialSearch(e: Real): Word;
      Function binarySearch(e: Real): Word;
      Function Average: Real;
      Function Frecuency(e: Real): Word;
      Function mostFrecuency: Real;
  End;

implementation

Constructor Vector.Create;
Begin
  Dimension:= 0;
End;

{Procedures}

Procedure Vector.addElement(e: Real);
Begin
  Dimension:= Dimension + 1;
  Elements[Dimension]:= e;
End;

Procedure Vector.setDimension(n: Word);
Begin
  Dimension:= n;
End;

Procedure Vector.deleteElement(pos: Word);
Var
  i: Word;
Begin
  i:= pos;
  while i < Dimension - 1 do
  begin
    Elements[i]:= Elements[i + 1];
    i:= i+ 1;
  end;
  Dimension:= Dimension - 1;
End;

Procedure Vector.insertElement(pos: Word; e: Real);
Var
  i: Word;
Begin
  Dimension:= Dimension + 1;
  i:= Dimension;
  while i > pos do
  begin
    Elements[i]:= Elements[i - 1];
    i:= i - 1;
  end;
End;

Procedure Vector.modifyElement(pos: Word; e: Real);
Begin
  Elements[pos]:= e;
End;

Procedure Vector.exChange(i: Word; j: Word);
Var
  aux: Real;
Begin
  aux:= Elements[i];
  Elements[i]:= Elements[j];
  Elements[j]:= aux;
End;

Procedure Vector.exchangeSort;
Var
  i, j: Word;
Begin
  i:= 0;
  j:= 1;
  while i < Dimension - 1 do
  begin
    while j < Dimension do
    begin
      if Elements[i] > Elements[j] then
        exChange(i,j);
      j:= j + 1;
    end;
    i:= i + 1;
    j:= i + 1;
  end;
End;

{Functions}

Function Vector.getElement(pos: Word): Real;
Begin
  getElement:= Elements[pos];
End;

Function Vector.getDimension: Word;
Begin
  getDimension:= Dimension;
End;

Function Vector.sequentialSearch(e: Real): Word;
Var
  i: Word;
Begin
  i:= 0;
  while (i < Dimension) and (Elements[i] <> e) do
    i:= i + 1;
  if i < Dimension then
    SequentialSearch:= i
  else
    SequentialSearch:= 99;
End;

Function Vector.binarySearch(e: Real): Word;
Var
  i, limSup, limInf: Word;
Begin
  exchangeSort;
  limInf:= 0;
  limSup:= Dimension - 1;
  while limInf <= limSup do
  begin
    i:= limInf + (limSup - limInf) div 2;
    if Elements[i] = e then
    begin
      binarySearch:= i;
      exit
    end
    else
      if Elements[i] > e then
        limSup:= i-1
      else
        limInf:= i+1;
  end;
  binarySearch:= 99;
End;

Function Vector.Average: Real;
Var
  i: Word;
  suma: Real;
begin
  i:= 0;
  suma:= 0;
  while i < Dimension do
  begin
    suma:= suma + Elements[i];
    i:= i+ 1;
  end;
  Average:= suma/Dimension;
end;

Function Vector.Frecuency(e: Real): Word;
Var
  i, cont: Word;
Begin
  i:= 0;
  cont:= 0;
  while i < Dimension do
  begin
    if Elements[i] = e then
      cont:= cont + 1;
    i:= i + 1;
  end;
  Frecuency:= cont;
End;

Function Vector.mostFrecuency: Real;
Var
  i: Word;
  mayor: Real;
Begin
  i:= 0;
  mayor:= Elements[i];
  while i < Dimension - 1 do
  begin
    if mayor < Elements[i + 1] then
      mayor:= Elements[i + 1];
    i:= i + 1;
  end;
  mostFrecuency:= mayor;
End;

end.
