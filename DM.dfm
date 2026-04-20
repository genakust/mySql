object DataModule2: TDataModule2
  Height = 634
  Width = 1440
  PixelsPerInch = 144
  object FDConnection1: TFDConnection
    Params.Strings = (
      'DriverID=MySQL')
    Left = 96
    Top = 48
  end
  object FDQueryKunden: TFDQuery
    Connection = FDConnection1
    Left = 256
    Top = 168
  end
  object FDQueryBestellungen: TFDQuery
    Connection = FDConnection1
    Left = 256
    Top = 280
  end
  object FDQueryNotizen: TFDQuery
    Connection = FDConnection1
    Left = 256
    Top = 376
  end
  object DataSourceKunden: TDataSource
    Left = 472
    Top = 168
  end
  object DataSourceBestellungen: TDataSource
    Left = 472
    Top = 280
  end
  object DataSourceNotizen: TDataSource
    Left = 472
    Top = 384
  end
  object FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink
    Left = 840
    Top = 360
  end
end
