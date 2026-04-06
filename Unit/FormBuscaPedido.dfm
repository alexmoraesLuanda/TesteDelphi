object FrmBuscaPedido: TFrmBuscaPedido
  Left = 0
  Top = 0
  Caption = 'Busca Pedido'
  ClientHeight = 138
  ClientWidth = 314
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poDesktopCenter
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object SBtOk: TSpeedButton
    Left = 48
    Top = 104
    Width = 93
    Height = 22
    OnClick = SBtOkClick
  end
  object SBtCancela: TSpeedButton
    Left = 152
    Top = 104
    Width = 97
    Height = 22
    OnClick = SBtCancelaClick
  end
  object GroupBox1: TGroupBox
    Left = 24
    Top = 24
    Width = 257
    Height = 73
    Caption = 'N'#186' do Pedido'
    TabOrder = 0
    object EditBuscaPedido: TEdit
      Left = 32
      Top = 24
      Width = 185
      Height = 27
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnKeyPress = EditBuscaPedidoKeyPress
    end
  end
end
