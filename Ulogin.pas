unit Ulogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, RzCmboBx;

type
  TFormLogin = class(TForm)
    Label1: TLabel;
    Image1: TImage;
    Label2: TLabel;
    EdtUsername: TEdit;
    Label3: TLabel;
    edtPassWord: TEdit;
    BtnLogin: TButton;
    btnExit: TButton;
    RzComboBox1: TRzComboBox;
    procedure btnExitClick(Sender: TObject);
    procedure BtnLoginClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormLogin: TFormLogin;
  IsLogin:boolean;
implementation

uses
  UMain, UComm, Udm;
{$R *.dfm}

procedure TFormLogin.BtnLoginClick(Sender: TObject);
var
  sql: string;
  login: Boolean;
begin
  login := False;
  if (RzComboBox1.Text = 'sys') and (edtPassWord.Text = 'system') then
  begin
    login := True;
    gUserId := '    ';
    gUserNmae := '系统管理员';
    gRight := 0;
  end
  else
  begin
    sql := 'select * from users where userName=''' + RzComboBox1.Text +
      ''' and PassWord=''' + edtPassWord.Text + '''';
    OpenSql(Dtm1.qry_moulds, sql);
    if Dtm1.qry_moulds.RecordCount > 0 then
    begin
      login := True;
      gUserId := Dtm1.qry_moulds.FieldByName('UserId').AsString;
      gUserNmae := Dtm1.qry_moulds.FieldByName('UserName').AsString;
      if Dtm1.qry_moulds.FieldByName('UserRight').AsString = '管理员' then
        gRight := 0
      else if Dtm1.qry_moulds.FieldByName('UserRight').AsString = '维护员' then
        gRight := 1
      else
        gRight := 2;
    end
    else
    begin
      ShowMessage('用户名或密码错误！');
    end;
  end;
  if login then
  begin
    IsLogin := True;
    FormLogin.Hide;
    FormMain.Show;
    //Application.Terminate;
  end

end;

procedure TFormLogin.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if not IsLogin then
    Application.Terminate;
end;

procedure TFormLogin.FormShow(Sender: TObject);
var
  i:integer;
begin
  IsLogin := False;
  OpenSql(Dtm1.qry_moulds,'select * from users');
  for I := 0 to dtm1.qry_moulds.RecordCount -1 do
  begin
    RzComboBox1.Add(dtm1.qry_moulds.FieldByName('UserName').AsString);
    Dtm1.qry_moulds.Next;
  end;

end;

procedure TFormLogin.btnExitClick(Sender: TObject);
begin
  Application.Terminate;
end;

end.
