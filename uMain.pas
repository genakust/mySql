unit uMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids,

  DM;

type
  TForm1 = class(TForm)
    DBGridKunden: TDBGrid;
    LblKunden: TLabel;
    DBGridBestellungen: TDBGrid;
    LblBestellungen: TLabel;
    DBGridNotizen: TDBGrid;
    LblNotizen: TLabel;
    PanelMain: TPanel;
    StatusBar1: TStatusBar;
    BtnCreateDb: TButton;
    procedure BtnCreateDbClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    procedure ConnectionInfo(const Msg: string);
  public
    { Public-Deklarationen }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.BtnCreateDbClick(Sender: TObject);
begin
  DataModul.ConnectDatabase;
end;

procedure TForm1.ConnectionInfo(const Msg: string);
begin
  ShowMessage(Msg);
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  DataModul.OnConnectionInfo := ConnectionInfo;
end;

end.
