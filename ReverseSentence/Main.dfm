object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 430
  ClientWidth = 781
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Label1: TLabel
    Left = 88
    Top = 123
    Width = 136
    Height = 15
    Caption = 'Input Sentence to reverse:'
  end
  object lblOutput: TLabel
    Left = 224
    Top = 243
    Width = 3
    Height = 15
  end
  object edtInput: TEdit
    Left = 272
    Top = 120
    Width = 313
    Height = 23
    TabOrder = 0
  end
  object btnReverse: TButton
    Left = 240
    Top = 184
    Width = 75
    Height = 25
    Caption = 'Reverse'
    TabOrder = 1
    OnClick = btnReverseClick
  end
end
