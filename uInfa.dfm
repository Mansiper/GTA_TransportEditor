object fInfa: TfInfa
  Left = 177
  Top = 735
  AlphaBlend = True
  AutoSize = True
  BorderStyle = bsNone
  Caption = #1048#1085#1092#1072' '#1086' '#1087#1086#1083#1077
  ClientHeight = 75
  ClientWidth = 307
  Color = 13160660
  Font.Charset = RUSSIAN_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Verdana'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object stInfa: TStaticText
    Left = 0
    Top = 0
    Width = 307
    Height = 75
    Hint = #1055#1086#1076#1089#1082#1072#1079#1082#1072#13#10#1053#1072#1078#1084#1080', '#1095#1090#1086#1073#1099' '#1079#1072#1082#1088#1099#1090#1100
    AutoSize = False
    BevelInner = bvLowered
    BevelKind = bkTile
    BevelOuter = bvRaised
    Caption = ' '#1047#1076#1077#1089#1100' '#1073#1091#1076#1077#1090' '#1084#1085#1086#1075#1086' '#1088#1072#1079#1085#1086#1081' '#1080#1085#1092#1099
    Color = 14152412
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Verdana'
    Font.Style = []
    ParentColor = False
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    OnClick = stInfaClick
  end
  object stVrem: TStaticText
    Left = 287
    Top = 0
    Width = 20
    Height = 20
    Hint = #1042#1088#1077#1084#1103' '#1076#1086' '#1079#1072#1082#1088#1099#1090#1080#1103' '#1086#1082#1085#1072' '#1087#1086#1076#1089#1082#1072#1079#1082#1080
    Alignment = taCenter
    AutoSize = False
    BevelInner = bvLowered
    BevelKind = bkTile
    BevelOuter = bvRaised
    Caption = '10'
    Color = 14151666
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    OnClick = stInfaClick
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = Timer1Timer
    Left = 246
    Top = 2
  end
end
