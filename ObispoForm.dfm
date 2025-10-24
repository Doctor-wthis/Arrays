object Obispo: TObispo
  Left = 0
  Top = 0
  AutoSize = True
  Caption = 'ObispoNex'
  ClientHeight = 211
  ClientWidth = 720
  Color = clActiveBorder
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -20
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  OnCreate = FormCreate
  TextHeight = 28
  object Label2: TLabel
    Left = 255
    Top = 143
    Width = 76
    Height = 28
    Caption = 'Posici'#243'n:'
  end
  object Label3: TLabel
    Left = 503
    Top = 143
    Width = 52
    Height = 28
    Caption = 'None:'
  end
  object Label4: TLabel
    Left = 0
    Top = 183
    Width = 720
    Height = 28
    Align = alBottom
    Alignment = taCenter
    AutoSize = False
    ExplicitTop = 216
    ExplicitWidth = 705
  end
  object Label1: TLabel
    Left = 0
    Top = 143
    Width = 86
    Height = 28
    Caption = 'Elemento:'
  end
  object StringGrid1: TStringGrid
    Left = 0
    Top = 0
    Width = 720
    Height = 120
    Align = alTop
    ColCount = 1
    DefaultColWidth = 24
    FixedCols = 0
    RowCount = 1
    FixedRows = 0
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goTabs, goFixedRowDefAlign]
    ParentFont = False
    TabOrder = 0
  end
  object ScrollBar1: TScrollBar
    Left = 0
    Top = 120
    Width = 720
    Height = 17
    Align = alTop
    PageSize = 0
    TabOrder = 1
    OnChange = ScrollBar1Change
  end
  object Edit1: TEdit
    Left = 96
    Top = 143
    Width = 153
    Height = 36
    TabOrder = 2
  end
  object Edit2: TEdit
    Left = 343
    Top = 143
    Width = 153
    Height = 36
    TabOrder = 3
  end
  object Edit3: TEdit
    Left = 567
    Top = 143
    Width = 153
    Height = 36
    TabOrder = 4
  end
  object MainMenu1: TMainMenu
    Left = 16
    Top = 360
    object Procedimientos1: TMenuItem
      Caption = 'Procedimientos'
      object CargarVector1: TMenuItem
        Caption = 'Cargar Vector'
        OnClick = CargarVector1Click
      end
      object OrdenamientoPorIntercambio1: TMenuItem
        Caption = 'Ordenamiento por Intercambio'
        OnClick = OrdenamientoPorIntercambio1Click
      end
    end
    object Procedimientos2: TMenuItem
      Caption = 'Funciones'
      object DescargarVector1: TMenuItem
        Caption = 'Descargar Vector'
        OnClick = DescargarVector1Click
      end
      object BsquedaSecuencial1: TMenuItem
        Caption = 'B'#250'squeda Secuencial'
        OnClick = BsquedaSecuencial1Click
      end
      object BsquedaBinaria1: TMenuItem
        Caption = 'B'#250'squeda Binaria'
        OnClick = BsquedaBinaria1Click
      end
      object Promedio1: TMenuItem
        Caption = 'Promedio'
        OnClick = Promedio1Click
      end
    end
  end
end
