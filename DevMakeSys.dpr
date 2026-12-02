program DevMakeSys;

uses
  Vcl.Forms,
  Ulogin in 'Ulogin.pas' {FormLogin},
  UMain in 'UMain.pas' {FormMain},
  Udm in 'Udm.pas' {Dtm1: TDataModule},
  UMoulds in 'UMoulds.pas' {FormMoulds},
  UComm in 'UComm.pas',
  snap7 in 'snap7.pas',
  plc in 'plc.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormMain, FormMain);
  Application.CreateForm(TFormLogin, FormLogin);
  Application.CreateForm(TDtm1, Dtm1);
  Application.CreateForm(TFormMoulds, FormMoulds);
  FormLogin.ShowModal;
  FormLogin.Free;
  Application.Run;
end.
