unit DM;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef;

type
  TConnectionEvent = procedure(const Msg: string) of object;

  TDataModule2 = class(TDataModule)
    FDConnection1: TFDConnection;
    FDQueryKunden: TFDQuery;
    FDQueryBestellungen: TFDQuery;
    FDQueryNotizen: TFDQuery;
    DataSourceKunden: TDataSource;
    DataSourceBestellungen: TDataSource;
    DataSourceNotizen: TDataSource;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
  private
    FOnConnectionInfo: TConnectionEvent;

    procedure SetupQueries;
    procedure CreateAndConnectDatabase;
  public
    procedure ConnectDatabase;

    property OnConnectionInfo: TConnectionEvent
      read FOnConnectionInfo write FOnConnectionInfo;
  end;

var
  DataModul: TDataModule2;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDataModule2.CreateAndConnectDatabase;
begin
  FDConnection1.Close;

  try
    FDConnection1.LoginPrompt := False;
    FDConnection1.Params.Clear;

    FDConnection1.Params.Add('DriverID=MySQL');
//    FDConnection1.Params.Add('User_Name=root');

    FDConnection1.Params.Add('CharacterSet=utf8mb4');
    FDConnection1.Params.Add('VendorLib=libmariadb.dll');

    FDConnection1.Connected := True;

    FDConnection1.ExecSQL(
      'CREATE DATABASE IF NOT EXISTS demo_db ' +
      'CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci');

    FDConnection1.Close;

    FDConnection1.Params.Add('Database=demo_db');
    FDConnection1.Connected := True;

    if Assigned(FOnConnectionInfo) then
      FOnConnectionInfo('Datenbank bereit.');

  except
    on E: Exception do
      if Assigned(FOnConnectionInfo) then
        FOnConnectionInfo('Fehler: ' + E.Message);
  end;
end;

procedure TDataModule2.SetupQueries;
begin
  FDQueryKunden.Connection := FDConnection1;
  FDQueryKunden.SQL.Text := 'SELECT * FROM Kunden';
  DataSourceKunden.DataSet := FDQueryKunden;

  //
  FDQueryBestellungen.Connection := FDConnection1;
  FDQueryBestellungen.SQL.Text :=
    'SELECT * FROM Bestellungen WHERE KundenID = :KundenID';
  FDQueryBestellungen.MasterSource := DataSourceKunden;
  FDQueryBestellungen.MasterFields := 'KundenID';
  FDQueryBestellungen.DetailFields := 'KundenID';
  DataSourceBestellungen.DataSet := FDQueryBestellungen;

  //
  FDQueryNotizen.Connection := FDConnection1;
  FDQueryNotizen.SQL.Text :=
    'SELECT * FROM BestellPositionen WHERE BestellungID = :BestellungID';
  FDQueryNotizen.MasterSource := DataSourceBestellungen;
  FDQueryNotizen.MasterFields := 'BestellungID';
  FDQueryNotizen.DetailFields := 'BestellungID';
  DataSourceNotizen.DataSet := FDQueryNotizen;

  //
  FDQueryKunden.Open;
  FDQueryBestellungen.Open;
  FDQueryNotizen.Open;
end;

procedure TDataModule2.ConnectDatabase;
begin
  CreateAndConnectDatabase;
end;

end.
