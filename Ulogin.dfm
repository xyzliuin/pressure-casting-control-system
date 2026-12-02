object FormLogin: TFormLogin
  Left = 183
  Top = 206
  BorderIcons = [biMinimize, biMaximize]
  BorderStyle = bsDialog
  Caption = ' '#30331#24405#31383#21475
  ClientHeight = 643
  ClientWidth = 990
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 208
    Top = 8
    Width = 510
    Height = 58
    Caption = #21387#24046#38136#36896#35774#22791#25511#21046#31995#32479'  '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -48
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Image1: TImage
    Left = 8
    Top = 80
    Width = 974
    Height = 481
  end
  object Label2: TLabel
    Left = 32
    Top = 592
    Width = 79
    Height = 19
    Caption = ' '#30331#24405#21517#65306'  '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 288
    Top = 592
    Width = 58
    Height = 19
    Caption = #23494#30721#65306'  '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object EdtUsername: TEdit
    Left = 96
    Top = 592
    Width = 121
    Height = 27
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ImeName = #20013#25991'('#31616#20307') - '#30334#24230#36755#20837#27861
    ParentFont = False
    TabOrder = 0
    Text = 'sys'
  end
  object edtPassWord: TEdit
    Left = 352
    Top = 592
    Width = 121
    Height = 27
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ImeName = #20013#25991'('#31616#20307') - '#30334#24230#36755#20837#27861
    ParentFont = False
    PasswordChar = '*'
    TabOrder = 1
    Text = 'system'
  end
  object BtnLogin: TButton
    Left = 624
    Top = 583
    Width = 94
    Height = 43
    Caption = #30331#24405
    TabOrder = 2
    OnClick = BtnLoginClick
  end
  object btnExit: TButton
    Left = 768
    Top = 583
    Width = 97
    Height = 43
    Caption = #36864#20986
    TabOrder = 3
    OnClick = btnExitClick
  end
  object RzComboBox1: TRzComboBox
    Left = 96
    Top = 592
    Width = 145
    Height = 27
    DropDownCount = 20
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
  end
end
