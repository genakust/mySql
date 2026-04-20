object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 652
  ClientWidth = 1078
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 21
  object PanelMain: TPanel
    Left = 0
    Top = 0
    Width = 1078
    Height = 592
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 456
    ExplicitTop = 424
    ExplicitWidth = 185
    ExplicitHeight = 41
    object LblBestellungen: TLabel
      Left = 24
      Top = 200
      Width = 109
      Height = 25
      Caption = 'Bestellungen'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object LblKunden: TLabel
      Left = 24
      Top = 24
      Width = 65
      Height = 25
      Caption = 'Kunden'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object LblNotizen: TLabel
      Left = 584
      Top = 200
      Width = 66
      Height = 25
      Caption = 'Notizen'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object DBGridBestellungen: TDBGrid
      Left = 24
      Top = 243
      Width = 537
      Height = 318
      DataSource = DataModule2.DataSourceBestellungen
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -16
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
    end
    object DBGridKunden: TDBGrid
      Left = 24
      Top = 51
      Width = 537
      Height = 120
      DataSource = DataModule2.DataSourceKunden
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -16
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
    end
    object DBGridNotizen: TDBGrid
      Left = 584
      Top = 243
      Width = 465
      Height = 318
      DataSource = DataModule2.DataSourceNotizen
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -16
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
    end
    object BtnCreateDb: TButton
      Left = 600
      Top = 51
      Width = 121
      Height = 38
      Caption = 'DB Verbinden'
      TabOrder = 3
      OnClick = BtnCreateDbClick
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 592
    Width = 1078
    Height = 60
    Panels = <>
  end
end
