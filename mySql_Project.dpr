program mySql_Project;

uses
  Vcl.Forms,
  uMain in 'uMain.pas' {Form1},
  DM in 'DM.pas' {DataModule2: TDataModule},
  uDetails in 'uDetails.pas' {Form2};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TDataModul, DataModul);
  Application.CreateForm(TForm2, Form2);
  Application.Run;
end.
